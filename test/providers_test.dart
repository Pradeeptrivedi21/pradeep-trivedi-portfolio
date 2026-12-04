import 'dart:async';
import 'dart:typed_data';
import 'package:flutter_test/flutter_test.dart';
import 'package:pradeep_portfolio/core/constants/firebase_config.dart';
import 'package:pradeep_portfolio/core/constants/portfolio_data.dart';
import 'package:pradeep_portfolio/models/resume_metadata_model.dart';
import 'package:pradeep_portfolio/providers/admin_auth_provider.dart';
import 'package:pradeep_portfolio/providers/navigation_provider.dart';
import 'package:pradeep_portfolio/providers/project_filter_provider.dart';
import 'package:pradeep_portfolio/providers/resume_provider.dart';
import 'package:pradeep_portfolio/services/auth_service.dart';
import 'package:pradeep_portfolio/services/resume_service.dart';

class _FakeResumeService implements ResumeService {
  _FakeResumeService({this.remoteMetadata, this.shouldThrowOnFetch = false});

  ResumeMetadataModel? remoteMetadata;
  bool shouldThrowOnFetch;
  int uploadCalls = 0;

  @override
  Future<ResumeMetadataModel> fetchActiveResume() async {
    if (shouldThrowOnFetch) {
      throw Exception('Network unavailable');
    }
    return remoteMetadata ?? ResumeMetadataModel.bundledFallback();
  }

  @override
  Future<ResumeMetadataModel> uploadResume({
    required Uint8List bytes,
    required String fileName,
    required String updatedBy,
  }) async {
    uploadCalls++;
    final updated = ResumeMetadataModel(
      downloadUrl: 'https://example.com/$fileName',
      fileName: fileName,
      updatedAt: DateTime.utc(2026, 12, 2),
      isBundledFallback: false,
      updatedBy: updatedBy,
    );
    remoteMetadata = updated;
    return updated;
  }
}

class _FakeAuthService implements AuthService {
  _FakeAuthService({this.shouldFailSignIn = false});

  final _controller = StreamController<AuthAdminUser?>.broadcast();
  AuthAdminUser? _user;
  bool shouldFailSignIn;

  @override
  Stream<AuthAdminUser?> authStateChanges() => _controller.stream;

  @override
  AuthAdminUser? get currentUser => _user;

  @override
  Future<AuthAdminUser> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    if (shouldFailSignIn) {
      throw Exception('Invalid credentials');
    }
    _user = AuthAdminUser(uid: 'admin-1', email: email);
    _controller.add(_user);
    return _user!;
  }

  @override
  Future<void> signOut() async {
    _user = null;
    _controller.add(null);
  }

  void dispose() {
    _controller.close();
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('ProjectFilterProvider', () {
    test('defaults to All Projects and returns all 10 projects', () {
      final provider = ProjectFilterProvider();
      expect(provider.selectedCategory, 'All Projects');
      expect(provider.filteredProjects.length, 10);
    });

    test('filters multi-category projects across multiple categories', () {
      final provider = ProjectFilterProvider();

      provider.selectCategory('FinTech');
      expect(
        provider.filteredProjects.map((p) => p.title),
        ['FinERP Mechanic Performance'],
      );

      provider.selectCategory('Web Applications');
      expect(
        provider.filteredProjects.map((p) => p.title),
        ['Unipharma'],
      );

      provider.selectCategory('Enterprise');
      expect(
        provider.filteredProjects.map((p) => p.title),
        ['Wonderful Group', 'Unipharma'],
      );
    });

    test('selectProject and clearSelectedProject update selection', () {
      final provider = ProjectFilterProvider();
      final project = PortfolioData.projects.first;
      provider.selectProject(project);
      expect(provider.selectedProject, project);
      provider.clearSelectedProject();
      expect(provider.selectedProject, isNull);
    });
  });

  group('NavigationProvider', () {
    test('manages active section and drawer state', () async {
      final provider = NavigationProvider();
      addTearDown(provider.dispose);

      expect(provider.activeSection, 'Home');
      expect(provider.isDrawerOpen, isFalse);

      provider.toggleDrawer();
      expect(provider.isDrawerOpen, isTrue);

      provider.closeDrawer();
      expect(provider.isDrawerOpen, isFalse);

      provider.openDrawer();
      expect(provider.isDrawerOpen, isTrue);

      await provider.scrollTo('Projects');
      expect(provider.activeSection, 'Projects');
      expect(provider.isDrawerOpen, isFalse);
    });
  });

  group('ResumeProvider & ResumeMetadataModel', () {
    test('falls back to bundled PDF when service returns fallback or throws',
        () async {
      final emptyService = _FakeResumeService();
      final provider = ResumeProvider(resumeService: emptyService);

      await provider.loadActiveResume();
      expect(provider.isUsingBundledFallback, isTrue);
      expect(
        provider.activeResume.downloadUrl,
        ResumeMetadataModel.bundledAssetPath,
      );

      final failingService = _FakeResumeService(shouldThrowOnFetch: true);
      final failingProvider = ResumeProvider(resumeService: failingService);
      await failingProvider.loadActiveResume();
      expect(failingProvider.isUsingBundledFallback, isTrue);
    });

    test('loads remote metadata when available', () async {
      final remote = ResumeMetadataModel(
        downloadUrl: 'https://storage.example.com/resume.pdf',
        fileName: 'Pradeep_2026.pdf',
        updatedAt: DateTime.utc(2026, 12, 2),
      );
      final service = _FakeResumeService(remoteMetadata: remote);
      final provider = ResumeProvider(resumeService: service);

      await provider.loadActiveResume();
      expect(provider.isUsingBundledFallback, isFalse);
      expect(provider.activeResume.fileName, 'Pradeep_2026.pdf');
    });

    test('validates PDF extension, non-empty, and max 10 MB', () {
      final service = _FakeResumeService();
      final provider = ResumeProvider(resumeService: service);

      expect(
        provider.validatePdfUpload(
          bytes: Uint8List(64),
          fileName: 'resume.docx',
        ),
        isNotNull,
      );
      expect(
        provider.validatePdfUpload(
          bytes: Uint8List(0),
          fileName: 'resume.pdf',
        ),
        isNotNull,
      );
      expect(
        provider.validatePdfUpload(
          bytes: Uint8List(FirebaseConfig.maxResumeBytes + 1),
          fileName: 'resume.pdf',
        ),
        isNotNull,
      );
      expect(
        provider.validatePdfUpload(
          bytes: Uint8List(64),
          fileName: 'resume.pdf',
        ),
        isNull,
      );
    });

    test('uploads valid PDF and updates activeResume', () async {
      final service = _FakeResumeService();
      final provider = ResumeProvider(resumeService: service);

      final rejected = await provider.uploadResume(
        bytes: Uint8List(16),
        fileName: 'not_pdf.txt',
        updatedBy: 'admin@example.com',
      );
      expect(rejected, isFalse);
      expect(service.uploadCalls, 0);

      final accepted = await provider.uploadResume(
        bytes: Uint8List(128),
        fileName: 'Pradeep_Updated.pdf',
        updatedBy: 'admin@example.com',
      );
      expect(accepted, isTrue);
      expect(service.uploadCalls, 1);
      expect(provider.isUsingBundledFallback, isFalse);
      expect(provider.activeResume.fileName, 'Pradeep_Updated.pdf');
    });

    test('ResumeMetadataModel.tryParse handles invalid and valid payloads safely',
        () {
      expect(ResumeMetadataModel.tryParse(null), isNull);
      expect(ResumeMetadataModel.tryParse({'downloadUrl': ''}), isNull);

      final parsed = ResumeMetadataModel.tryParse({
        'downloadUrl': 'https://example.com/r.pdf',
        'fileName': 'Resume.pdf',
        'updatedAt': '2026-12-02T10:00:00.000Z',
        'updatedBy': 'admin@example.com',
      });
      expect(parsed, isNotNull);
      expect(parsed!.fileName, 'Resume.pdf');
      expect(parsed.updatedAt.year, 2026);
      expect(parsed.updatedBy, 'admin@example.com');
    });
  });

  group('AdminAuthProvider', () {
    test('rejects empty credentials, signs in with fake, and signs out',
        () async {
      final fakeAuth = _FakeAuthService();
      final provider = AdminAuthProvider(authService: fakeAuth);
      addTearDown(() {
        provider.dispose();
        fakeAuth.dispose();
      });

      expect(provider.isAuthenticated, isFalse);

      final emptyResult = await provider.signIn(email: '', password: '');
      expect(emptyResult, isFalse);
      expect(provider.errorMessage, isNotNull);

      final okResult = await provider.signIn(
        email: 'admin@example.com',
        password: 'test-password',
      );
      expect(okResult, isTrue);
      expect(provider.isAuthenticated, isTrue);
      expect(provider.currentUser?.email, 'admin@example.com');

      await provider.signOut();
      expect(provider.isAuthenticated, isFalse);
      expect(provider.currentUser, isNull);
    });

    test('captures sign-in errors cleanly', () async {
      final fakeAuth = _FakeAuthService(shouldFailSignIn: true);
      final provider = AdminAuthProvider(authService: fakeAuth);
      addTearDown(() {
        provider.dispose();
        fakeAuth.dispose();
      });

      final result = await provider.signIn(
        email: 'admin@example.com',
        password: 'wrong',
      );
      expect(result, isFalse);
      expect(provider.isAuthenticated, isFalse);
      expect(provider.errorMessage, isNotNull);
    });
  });
}

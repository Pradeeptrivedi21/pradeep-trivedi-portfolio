import 'dart:async';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pradeep_portfolio/core/theme/app_theme.dart';
import 'package:pradeep_portfolio/features/admin/admin_dialog.dart';
import 'package:pradeep_portfolio/main.dart';
import 'package:pradeep_portfolio/models/resume_metadata_model.dart';
import 'package:pradeep_portfolio/providers/admin_auth_provider.dart';
import 'package:pradeep_portfolio/providers/resume_provider.dart';
import 'package:pradeep_portfolio/services/auth_service.dart';
import 'package:pradeep_portfolio/services/resume_service.dart';
import 'package:provider/provider.dart';

class _FakeAuthService implements AuthService {
  _FakeAuthService({
    AuthAdminUser? initialUser,
    this.shouldFailSignIn = false,
  }) : _user = initialUser;

  final _controller = StreamController<AuthAdminUser?>.broadcast();
  AuthAdminUser? _user;
  bool shouldFailSignIn;

  @override
  AuthAdminUser? get currentUser => _user;

  @override
  Stream<AuthAdminUser?> authStateChanges() => _controller.stream;

  @override
  Future<AuthAdminUser> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    if (shouldFailSignIn) {
      throw Exception('Wrong password');
    }
    _user = AuthAdminUser(uid: 'u1', email: email, isAdmin: true);
    _controller.add(_user);
    return _user!;
  }

  @override
  Future<void> signOut() async {
    _user = null;
    _controller.add(null);
  }

  void dispose() => _controller.close();
}

class _FakeResumeService implements ResumeService {
  _FakeResumeService({
    this.remoteMetadata,
    this.shouldThrowOnFetch = false,
  });

  ResumeMetadataModel? remoteMetadata;
  bool shouldThrowOnFetch;

  @override
  Future<ResumeMetadataModel> fetchActiveResume() async {
    if (shouldThrowOnFetch) {
      throw Exception('Firestore unavailable');
    }
    return remoteMetadata ?? ResumeMetadataModel.bundledFallback();
  }

  @override
  Future<ResumeMetadataModel> uploadResume({
    required Uint8List bytes,
    required String fileName,
    required String updatedBy,
  }) async {
    final updated = ResumeMetadataModel(
      fileName: fileName,
      downloadUrl: 'https://storage.example.com/$fileName',
      updatedAt: DateTime.utc(2026, 12, 2, 12, 0),
      isBundledFallback: false,
      updatedBy: updatedBy,
    );
    remoteMetadata = updated;
    return updated;
  }
}

Widget _wrapDialog({
  required AuthService authService,
  required ResumeService resumeService,
  PdfPickerFn? pickPdfOverride,
}) {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider<AdminAuthProvider>(
        create: (_) => AdminAuthProvider(authService: authService),
      ),
      ChangeNotifierProvider<ResumeProvider>(
        create: (_) =>
            ResumeProvider(resumeService: resumeService)..loadActiveResume(),
      ),
    ],
    child: MaterialApp(
      theme: AppTheme.darkTheme,
      home: Scaffold(
        body: AdminDialog(pickPdfOverride: pickPdfOverride),
      ),
    ),
  );
}

void main() {
  group('AdminDialog & Phase 4 resume flow', () {
    testWidgets('shows signed-out state and displays error on wrong password',
        (tester) async {
      tester.view.physicalSize = const Size(1200, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final auth = _FakeAuthService(shouldFailSignIn: true);
      final resume = _FakeResumeService();
      addTearDown(auth.dispose);

      await tester.pumpWidget(_wrapDialog(authService: auth, resumeService: resume));
      await tester.pumpAndSettle();

      expect(find.text('Resume Admin Portal'), findsOneWidget);
      expect(find.text('Sign In'), findsOneWidget);

      await tester.enterText(find.byType(TextField).at(0), 'admin@example.com');
      await tester.enterText(find.byType(TextField).at(1), 'bad-password');
      await tester.tap(find.text('Sign In'));
      await tester.pumpAndSettle();

      expect(find.textContaining('Wrong password'), findsOneWidget);
    });

    testWidgets('shows unauthorized state when signed in without admin claim',
        (tester) async {
      tester.view.physicalSize = const Size(1200, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final auth = _FakeAuthService(
        initialUser: const AuthAdminUser(
          uid: 'u2',
          email: 'visitor@example.com',
          isAdmin: false,
        ),
      );
      final resume = _FakeResumeService();
      addTearDown(auth.dispose);

      await tester.pumpWidget(_wrapDialog(authService: auth, resumeService: resume));
      await tester.pumpAndSettle();

      expect(
        find.text('This account is not authorized to update the resume.'),
        findsOneWidget,
      );
      expect(find.text('Choose PDF'), findsNothing);
      expect(find.text('Sign Out'), findsOneWidget);
    });

    testWidgets(
        'admin state validates invalid file and updates resume on valid PDF',
        (tester) async {
      tester.view.physicalSize = const Size(1200, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final auth = _FakeAuthService(
        initialUser: const AuthAdminUser(
          uid: 'u1',
          email: 'admin@example.com',
          isAdmin: true,
        ),
      );
      final resume = _FakeResumeService();
      addTearDown(auth.dispose);

      PdfPickResult? nextPick = (
        bytes: Uint8List.fromList([1, 2, 3]),
        fileName: 'not_a_pdf.docx',
      );

      await tester.pumpWidget(
        _wrapDialog(
          authService: auth,
          resumeService: resume,
          pickPdfOverride: () async => nextPick,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Choose PDF'), findsOneWidget);
      expect(find.text('Pradeep_Trivedi_Resume.pdf'), findsOneWidget);

      // Invalid extension
      await tester.tap(find.text('Choose PDF'));
      await tester.pumpAndSettle();
      expect(find.text('Only PDF files (.pdf) are allowed.'), findsOneWidget);

      // Valid PDF upload
      nextPick = (
        bytes: Uint8List.fromList([37, 80, 68, 70]),
        fileName: 'Pradeep_Trivedi_2026_Q4.pdf',
      );
      await tester.tap(find.text('Choose PDF'));
      await tester.pumpAndSettle();

      expect(
        find.text('Updated active resume to Pradeep_Trivedi_2026_Q4.pdf.'),
        findsOneWidget,
      );
      expect(find.text('Pradeep_Trivedi_2026_Q4.pdf'), findsOneWidget);
    });

    testWidgets('uses remote URL when present and bundled PDF when service throws',
        (tester) async {
      final remoteProvider = ResumeProvider(
        resumeService: _FakeResumeService(
          remoteMetadata: ResumeMetadataModel(
            fileName: 'Remote_Resume.pdf',
            downloadUrl: 'https://storage.example.com/Remote_Resume.pdf',
            updatedAt: DateTime.utc(2026, 12, 2),
          ),
        ),
      );
      await remoteProvider.loadActiveResume();
      expect(remoteProvider.isUsingBundledFallback, isFalse);
      expect(
        remoteProvider.activeResume.downloadUrl,
        'https://storage.example.com/Remote_Resume.pdf',
      );

      final fallbackProvider = ResumeProvider(
        resumeService: _FakeResumeService(shouldThrowOnFetch: true),
      );
      await fallbackProvider.loadActiveResume();
      expect(fallbackProvider.isUsingBundledFallback, isTrue);
      expect(
        fallbackProvider.activeResume.downloadUrl,
        ResumeMetadataModel.bundledAssetPath,
      );
    });

    testWidgets('/admin route opens AdminDialog over HomePage (full-screen on mobile)',
        (tester) async {
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final auth = _FakeAuthService();
      final resume = _FakeResumeService();
      addTearDown(auth.dispose);

      await tester.pumpWidget(
        Builder(
          builder: (context) => MediaQuery(
            data: MediaQuery.of(context).copyWith(disableAnimations: true),
            child: PradeepPortfolioApp(
              resumeService: resume,
              authService: auth,
              initialRoute: '/admin',
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(AdminDialog), findsOneWidget);
      final dialogSize = tester.getSize(find.byType(AdminDialog));
      expect(dialogSize.width, 360);
      expect(dialogSize.height, 800);
    });
  });
}

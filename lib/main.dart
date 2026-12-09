import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/constants/firebase_config.dart';
import 'core/constants/portfolio_data.dart';
import 'core/theme/app_theme.dart';
import 'features/home/home_page.dart';
import 'providers/admin_auth_provider.dart';
import 'providers/navigation_provider.dart';
import 'providers/project_filter_provider.dart';
import 'providers/resume_provider.dart';
import 'services/auth_service.dart';
import 'services/resume_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  PaintingBinding.instance.imageCache.maximumSizeBytes = 150 << 20;

  var firebaseReady = false;
  if (kFirebaseConfigured) {
    try {
      await Firebase.initializeApp();
      firebaseReady = true;
    } catch (_) {
      firebaseReady = false;
    }
  }

  final ResumeService resumeService =
      firebaseReady ? FirebaseResumeService() : FallbackResumeService();
  final AuthService authService =
      firebaseReady ? FirebaseAuthService() : NoOpAuthService();

  runApp(
    PradeepPortfolioApp(
      resumeService: resumeService,
      authService: authService,
    ),
  );
}

class PradeepPortfolioApp extends StatelessWidget {
  const PradeepPortfolioApp({
    required this.resumeService,
    required this.authService,
    this.initialRoute,
    super.key,
  });

  final ResumeService resumeService;
  final AuthService authService;
  final String? initialRoute;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<NavigationProvider>(
          create: (_) => NavigationProvider(),
        ),
        ChangeNotifierProvider<ProjectFilterProvider>(
          create: (_) => ProjectFilterProvider(),
        ),
        ChangeNotifierProvider<ResumeProvider>(
          create: (_) => ResumeProvider(resumeService: resumeService)
            ..loadActiveResume(),
        ),
        ChangeNotifierProvider<AdminAuthProvider>(
          create: (_) => AdminAuthProvider(authService: authService),
        ),
      ],
      child: MaterialApp(
        title: '${PortfolioData.name} | ${PortfolioData.title}',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        initialRoute: initialRoute,
        onGenerateRoute: (settings) {
          final isAdminRoute = settings.name == '/admin';
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => HomePage(openAdminOnLoad: isAdminRoute),
          );
        },
      ),
    );
  }
}

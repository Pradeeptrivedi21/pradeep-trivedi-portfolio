import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/constants/portfolio_data.dart';
import 'core/theme/app_theme.dart';
import 'features/home/home_page.dart';
import 'providers/navigation_provider.dart';
import 'providers/project_filter_provider.dart';
import 'providers/resume_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  PaintingBinding.instance.imageCache.maximumSizeBytes = 150 << 20;

  runApp(const PradeepPortfolioApp());
}

class PradeepPortfolioApp extends StatelessWidget {
  const PradeepPortfolioApp({super.key});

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
          create: (_) => ResumeProvider(),
        ),
      ],
      child: MaterialApp(
        title: '${PortfolioData.name} | ${PortfolioData.title}',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        home: const HomePage(),
      ),
    );
  }
}

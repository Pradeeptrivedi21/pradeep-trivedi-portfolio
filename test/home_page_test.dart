import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pradeep_portfolio/core/constants/portfolio_data.dart';
import 'package:pradeep_portfolio/main.dart';
import 'package:pradeep_portfolio/providers/navigation_provider.dart';
import 'package:pradeep_portfolio/services/auth_service.dart';
import 'package:pradeep_portfolio/services/resume_service.dart';
import 'package:provider/provider.dart';

Widget _buildTestApp({bool disableAnimations = true}) {
  return Builder(
    builder: (context) => MediaQuery(
      data: MediaQuery.of(context).copyWith(
        disableAnimations: disableAnimations,
      ),
      child: PradeepPortfolioApp(
        resumeService: FallbackResumeService(),
        authService: NoOpAuthService(),
      ),
    ),
  );
}

void main() {
  group('HomePage responsive & navigation verification', () {
    for (final width in [360.0, 600.0, 768.0, 1024.0, 1440.0]) {
      testWidgets('renders without overflow at ${width.toInt()}px width',
          (tester) async {
        tester.view.physicalSize = Size(width, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(_buildTestApp());
        await tester.pumpAndSettle();

        expect(find.text(PortfolioData.name), findsWidgets);
        expect(find.text(PortfolioData.monogram), findsOneWidget);
        expect(find.text(PortfolioData.education.degree), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('desktop shows full nav and hides hamburger; <1024 shows hamburger',
        (tester) async {
      tester.view.physicalSize = const Size(1440, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(_buildTestApp());
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.menu_rounded), findsNothing);
      expect(find.text('Resume'), findsOneWidget);
      for (final section in PortfolioData.navSections) {
        expect(find.text(section), findsWidgets);
      }

      // Verify at 1024px (minimum desktop width) Contact does not overlap Resume
      tester.view.physicalSize = const Size(1024, 900);
      await tester.pumpAndSettle();
      final contactRect = tester.getRect(find.text('Contact').first);
      final resumeRect = tester.getRect(find.text('Resume'));
      expect(contactRect.right, lessThan(resumeRect.left));

      tester.view.physicalSize = const Size(768, 900);
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.menu_rounded), findsOneWidget);
    });

    testWidgets('mobile drawer opens on hamburger tap and closes on item tap',
        (tester) async {
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(_buildTestApp());
      await tester.pumpAndSettle();

      final navContext = tester.element(find.byType(Scaffold));
      final navProvider = navContext.read<NavigationProvider>();
      expect(navProvider.isDrawerOpen, isFalse);

      await tester.tap(find.byIcon(Icons.menu_rounded));
      await tester.pumpAndSettle();
      expect(navProvider.isDrawerOpen, isTrue);

      await tester.tap(find.text('Experience').first);
      await tester.pumpAndSettle();
      expect(navProvider.isDrawerOpen, isFalse);
      expect(navProvider.activeSection, 'Experience');
    });

    testWidgets('renders hero metrics, 8 skill groups, 3 employers, and contacts',
        (tester) async {
      tester.view.physicalSize = const Size(1440, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(_buildTestApp());
      await tester.pumpAndSettle();

      // Hero metrics & Download Resume button
      expect(find.text('7+'), findsOneWidget);
      expect(find.text('6+'), findsOneWidget);
      expect(find.text('12+'), findsOneWidget);
      expect(find.text('Download Resume'), findsOneWidget);

      // All 8 skill groups
      for (final group in PortfolioData.skillGroups) {
        expect(find.text(group.title), findsOneWidget);
      }

      // All 3 employers with dates and Current badge
      expect(find.text('Current'), findsOneWidget);
      for (final exp in PortfolioData.experiences) {
        expect(find.text(exp.period), findsOneWidget);
      }

      // Contact cards
      expect(find.text(PortfolioData.email), findsWidgets);
      expect(find.text(PortfolioData.phone), findsWidgets);
      expect(find.text('linkedin.com/in/pradeep-trivedi'), findsOneWidget);
    });
  });
}

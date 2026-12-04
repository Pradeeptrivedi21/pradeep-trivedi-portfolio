import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pradeep_portfolio/core/constants/portfolio_data.dart';
import 'package:pradeep_portfolio/core/theme/app_theme.dart';
import 'package:pradeep_portfolio/features/projects/project_card.dart';
import 'package:pradeep_portfolio/features/projects/project_detail_dialog.dart';
import 'package:pradeep_portfolio/features/projects/project_mockup_visual.dart';
import 'package:pradeep_portfolio/features/projects/projects_section.dart';
import 'package:pradeep_portfolio/providers/project_filter_provider.dart';
import 'package:provider/provider.dart';

Widget _buildProjectsTestApp({
  required double width,
  ProjectFilterProvider? filterProvider,
}) {
  return Builder(
    builder: (context) => MediaQuery(
      data: MediaQuery.of(context).copyWith(disableAnimations: true),
      child: ChangeNotifierProvider<ProjectFilterProvider>(
        create: (_) => filterProvider ?? ProjectFilterProvider(),
        child: MaterialApp(
          theme: AppTheme.darkTheme,
          home: const Scaffold(
            body: SingleChildScrollView(
              child: ProjectsSection(),
            ),
          ),
        ),
      ),
    ),
  );
}

void main() {
  group('ProjectsSection & ProjectDetailDialog', () {
    testWidgets('filter pills update card count for FinTech (1), Enterprise (2), All (10)',
        (tester) async {
      tester.view.physicalSize = const Size(1440, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(_buildProjectsTestApp(width: 1440));
      await tester.pumpAndSettle();

      expect(find.byType(ProjectCard), findsNWidgets(10));

      await tester.tap(find.text('FinTech'));
      await tester.pumpAndSettle();
      expect(find.byType(ProjectCard), findsNWidgets(1));
      expect(find.text('FinERP Mechanic Performance'), findsOneWidget);

      await tester.tap(find.text('Enterprise'));
      await tester.pumpAndSettle();
      expect(find.byType(ProjectCard), findsNWidgets(2));
      expect(find.text('Wonderful Group'), findsOneWidget);
      expect(find.text('Unipharma'), findsOneWidget);

      await tester.tap(find.text('Web Applications'));
      await tester.pumpAndSettle();
      expect(find.byType(ProjectCard), findsNWidgets(1));
      expect(find.text('Unipharma'), findsOneWidget);

      for (final category in PortfolioData.projectCategories) {
        await tester.tap(find.text(category));
        await tester.pumpAndSettle();
        expect(find.byType(ProjectCard), findsWidgets);
      }

      await tester.tap(find.text('All Projects'));
      await tester.pumpAndSettle();
      expect(find.byType(ProjectCard), findsNWidgets(10));
    });

    testWidgets('card opens dialog; Escape, X button, and scrim close it',
        (tester) async {
      tester.view.physicalSize = const Size(1440, 1000);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final filterProvider = ProjectFilterProvider();
      await tester.pumpWidget(
        _buildProjectsTestApp(width: 1440, filterProvider: filterProvider),
      );
      await tester.pumpAndSettle();

      // Close via Escape
      await tester.ensureVisible(find.text('FinERP Mechanic Performance'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('FinERP Mechanic Performance'));
      await tester.pumpAndSettle();
      expect(find.byType(ProjectDetailDialog), findsOneWidget);
      expect(filterProvider.selectedProject?.id, 'finerp-mechanic-performance');

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(find.byType(ProjectDetailDialog), findsNothing);
      expect(filterProvider.selectedProject, isNull);

      // Close via X button
      await tester.tap(find.text('FinERP Mechanic Performance'));
      await tester.pumpAndSettle();
      expect(find.byType(ProjectDetailDialog), findsOneWidget);

      await tester.tap(find.byIcon(Icons.close_rounded));
      await tester.pumpAndSettle();
      expect(find.byType(ProjectDetailDialog), findsNothing);
      expect(filterProvider.selectedProject, isNull);

      // Close via scrim tap
      await tester.tap(find.text('FinERP Mechanic Performance'));
      await tester.pumpAndSettle();
      expect(find.byType(ProjectDetailDialog), findsOneWidget);

      await tester.tapAt(const Offset(10, 10));
      await tester.pumpAndSettle();
      expect(find.byType(ProjectDetailDialog), findsNothing);
      expect(filterProvider.selectedProject, isNull);
    });

    testWidgets('dialog renders full-screen at 360px width', (tester) async {
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(_buildProjectsTestApp(width: 360));
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.text('Valezo Ecosystem'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Valezo Ecosystem'));
      await tester.pumpAndSettle();

      final dialogBox = tester.getSize(find.byType(ProjectDetailDialog));
      expect(dialogBox.width, 360);
      expect(dialogBox.height, 800);
    });

    for (final width in [360.0, 1440.0]) {
      testWidgets('renders without overflow at ${width.toInt()}px width',
          (tester) async {
        tester.view.physicalSize = Size(width, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(_buildProjectsTestApp(width: width));
        await tester.pumpAndSettle();

        expect(find.text('Our Projects Speak for Us'), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('every ProjectVisual renders without exceptions', (tester) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      for (final visual in ProjectVisual.values) {
        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.darkTheme,
            home: Scaffold(
              body: ProjectMockupVisual(
                visual: visual,
                projectTitle: visual.name,
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('Illustrative preview'), findsOneWidget);
        expect(tester.takeException(), isNull);
      }
      expect(
        PortfolioData.projects.map((p) => projectVisualForId(p.id)).toSet().length,
        ProjectVisual.values.length,
      );
    });

    testWidgets('Unipharma shows Web and Mobile tabs with all screenshots in one project',
        (tester) async {
      tester.view.physicalSize = const Size(1440, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(_buildProjectsTestApp(width: 1440));
      await tester.pumpAndSettle();

      final unipharmaCard = find.ancestor(
        of: find.text('Unipharma'),
        matching: find.byType(ProjectCard),
      );
      expect(unipharmaCard, findsOneWidget);
      expect(
        find.descendant(of: unipharmaCard, matching: find.byType(Image)),
        findsNWidgets(3),
      );
      expect(
        find.descendant(of: unipharmaCard, matching: find.text('+9 screens')),
        findsOneWidget,
      );

      await tester.ensureVisible(find.text('Unipharma'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Unipharma'));
      await tester.pumpAndSettle();

      final dialog = find.byType(ProjectDetailDialog);
      expect(dialog, findsOneWidget);
      expect(find.text('Web Application'), findsOneWidget);
      expect(find.text('Mobile App'), findsOneWidget);

      for (var i = 1; i <= 6; i++) {
        expect(
          find.bySemanticsLabel('Web Application screenshot $i, tap to enlarge'),
          findsOneWidget,
        );
      }

      await tester.tap(find.text('Mobile App'));
      await tester.pumpAndSettle();
      for (var i = 1; i <= 7; i++) {
        expect(
          find.bySemanticsLabel('Mobile App screenshot $i, tap to enlarge'),
          findsOneWidget,
        );
      }
      expect(tester.takeException(), isNull);
    });

    testWidgets(
        'Valezo Ecosystem shows all 3 apps in one section with tab switcher and store links',
        (tester) async {
      tester.view.physicalSize = const Size(1440, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final valezo = PortfolioData.projects.firstWhere(
        (p) => p.id == 'valezo-ecosystem',
      );
      expect(valezo.subApps.length, 3);
      expect(
        valezo.subApps[0].appStoreUrl,
        'https://apps.apple.com/in/app/valezo/id6803908530',
      );
      expect(
        valezo.subApps[1].appStoreUrl,
        'https://apps.apple.com/in/app/valezo-partner/id6803909319',
      );
      expect(
        valezo.subApps[2].appStoreUrl,
        'https://apps.apple.com/in/iphone/search?term=valezo%20driver',
      );

      await tester.pumpWidget(_buildProjectsTestApp(width: 1440));
      await tester.pumpAndSettle();

      expect(find.text('Valezo Ecosystem'), findsOneWidget);
      expect(find.text('+3 screens'), findsNWidgets(2));

      await tester.tap(find.text('Valezo Ecosystem'));
      await tester.pumpAndSettle();

      final dialog = find.byType(ProjectDetailDialog);
      expect(dialog, findsOneWidget);
      expect(find.text('Valezo'), findsOneWidget);
      expect(find.text('Valezo Partner'), findsOneWidget);
      expect(find.text('Valezo Driver'), findsOneWidget);
      expect(
        find.descendant(
          of: dialog,
          matching: find.text('Download on the App Store'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: dialog,
          matching: find.text('Get it on Google Play'),
        ),
        findsOneWidget,
      );

      // Customer tab (8 screenshots)
      for (var i = 1; i <= 8; i++) {
        expect(
          find.bySemanticsLabel('Valezo screenshot $i, tap to enlarge'),
          findsOneWidget,
        );
      }

      // Partner tab (8 screenshots)
      await tester.tap(find.text('Valezo Partner'));
      await tester.pumpAndSettle();
      for (var i = 1; i <= 8; i++) {
        expect(
          find.bySemanticsLabel('Valezo Partner screenshot $i, tap to enlarge'),
          findsOneWidget,
        );
      }

      // Driver tab (5 screenshots)
      await tester.tap(find.text('Valezo Driver'));
      await tester.pumpAndSettle();
      for (var i = 1; i <= 5; i++) {
        expect(
          find.bySemanticsLabel('Valezo Driver screenshot $i, tap to enlarge'),
          findsOneWidget,
        );
      }
      expect(tester.takeException(), isNull);
    });

    testWidgets('Souqkit shows screenshots and official store download buttons',
        (tester) async {
      tester.view.physicalSize = const Size(1440, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final souqkit = PortfolioData.projects.firstWhere(
        (p) => p.id == 'souqkit',
      );
      expect(
        souqkit.appStoreUrl,
        'https://apps.apple.com/in/iphone/search?term=souqkit',
      );
      expect(
        souqkit.playStoreUrl,
        'https://play.google.com/store/apps/details?id=com.souqkit.app&pcampaignid=web_share',
      );
      expect(souqkit.previewImages.length, 6);

      await tester.pumpWidget(_buildProjectsTestApp(width: 1440));
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.text('Souqkit'));
      await tester.pumpAndSettle();
      final souqkitCard = find.ancestor(
        of: find.text('Souqkit'),
        matching: find.byType(ProjectCard),
      );
      expect(souqkitCard, findsOneWidget);
      expect(
        find.descendant(
          of: souqkitCard,
          matching: find.text('Download on the App Store'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: souqkitCard,
          matching: find.text('Get it on Google Play'),
        ),
        findsOneWidget,
      );

      await tester.tap(find.text('Souqkit'));
      await tester.pumpAndSettle();

      final dialog = find.byType(ProjectDetailDialog);
      expect(dialog, findsOneWidget);
      expect(
        find.descendant(
          of: dialog,
          matching: find.text('Download on the App Store'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: dialog,
          matching: find.text('Get it on Google Play'),
        ),
        findsOneWidget,
      );
      for (var i = 1; i <= 6; i++) {
        expect(
          find.bySemanticsLabel('Souqkit screenshot $i, tap to enlarge'),
          findsOneWidget,
        );
      }
      expect(tester.takeException(), isNull);
    });

    testWidgets(
        'TourPothy sits right of Valezo Ecosystem in top row with screenshots and store links',
        (tester) async {
      tester.view.physicalSize = const Size(1440, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final tourpothy = PortfolioData.projects.firstWhere(
        (p) => p.id == 'tourpothy',
      );
      expect(
        tourpothy.appStoreUrl,
        'https://apps.apple.com/in/iphone/search?term=tourpothy',
      );
      expect(
        tourpothy.playStoreUrl,
        'https://play.google.com/store/apps/details?id=com.tourpothy&pcampaignid=web_share',
      );
      expect(tourpothy.previewImages.length, 4);

      await tester.pumpWidget(_buildProjectsTestApp(width: 1440));
      await tester.pumpAndSettle();

      final valezoTopLeft = tester.getTopLeft(find.text('Valezo Ecosystem'));
      final tourpothyTopLeft = tester.getTopLeft(find.text('TourPothy'));
      expect(tourpothyTopLeft.dx, greaterThan(valezoTopLeft.dx));
      expect((tourpothyTopLeft.dy - valezoTopLeft.dy).abs(), lessThan(4.0));

      await tester.tap(find.text('TourPothy'));
      await tester.pumpAndSettle();

      final dialog = find.byType(ProjectDetailDialog);
      expect(dialog, findsOneWidget);
      for (var i = 1; i <= 4; i++) {
        expect(
          find.bySemanticsLabel('TourPothy screenshot $i, tap to enlarge'),
          findsOneWidget,
        );
      }
      expect(tester.takeException(), isNull);
    });

    testWidgets('Inching Toward Success shows only Google Play button and link',
        (tester) async {
      tester.view.physicalSize = const Size(1440, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final inching = PortfolioData.projects.firstWhere(
        (p) => p.id == 'inching-toward-success',
      );
      expect(inching.appStoreUrl, isNull);
      expect(
        inching.playStoreUrl,
        'https://play.google.com/store/apps/details?id=com.inching.kogiarts&pcampaignid=web_share',
      );
      expect(inching.previewImages.length, 5);

      await tester.pumpWidget(_buildProjectsTestApp(width: 1440));
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.text('Inching Toward Success'));
      await tester.pumpAndSettle();

      final inchingCard = find.ancestor(
        of: find.text('Inching Toward Success'),
        matching: find.byType(ProjectCard),
      );
      expect(inchingCard, findsOneWidget);
      expect(
        find.descendant(
          of: inchingCard,
          matching: find.text('Get it on Google Play'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: inchingCard,
          matching: find.text('Download on the App Store'),
        ),
        findsNothing,
      );

      await tester.tap(find.text('Inching Toward Success'));
      await tester.pumpAndSettle();

      final dialog = find.byType(ProjectDetailDialog);
      expect(dialog, findsOneWidget);
      expect(
        find.descendant(
          of: dialog,
          matching: find.text('Get it on Google Play'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: dialog,
          matching: find.text('Download on the App Store'),
        ),
        findsNothing,
      );
      for (var i = 1; i <= 5; i++) {
        expect(
          find.bySemanticsLabel(
            'Inching Toward Success screenshot $i, tap to enlarge',
          ),
          findsOneWidget,
        );
      }
      expect(tester.takeException(), isNull);
    });
  });
}

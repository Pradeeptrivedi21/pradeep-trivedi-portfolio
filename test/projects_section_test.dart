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
    testWidgets('filter pills update card count for FinTech (1), Enterprise (2), All (9)',
        (tester) async {
      tester.view.physicalSize = const Size(1440, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(_buildProjectsTestApp(width: 1440));
      await tester.pumpAndSettle();

      expect(find.byType(ProjectCard), findsNWidgets(9));

      await tester.tap(find.text('FinTech'));
      await tester.pumpAndSettle();
      expect(find.byType(ProjectCard), findsNWidgets(1));
      expect(find.text('ZibaaPay'), findsOneWidget);

      await tester.tap(find.text('Enterprise'));
      await tester.pumpAndSettle();
      expect(find.byType(ProjectCard), findsNWidgets(2));
      expect(find.text('Wonderful Group'), findsOneWidget);
      expect(find.text('Unipharma'), findsOneWidget);

      await tester.tap(find.text('Web Applications'));
      await tester.pumpAndSettle();
      expect(find.byType(ProjectCard).evaluate().length, greaterThanOrEqualTo(2));

      for (final category in PortfolioData.projectCategories) {
        await tester.tap(find.text(category));
        await tester.pumpAndSettle();
        expect(find.byType(ProjectCard), findsWidgets);
      }

      await tester.tap(find.text('All Projects'));
      await tester.pumpAndSettle();
      expect(find.byType(ProjectCard), findsNWidgets(9));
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
      await tester.tap(find.text('ZibaaPay'));
      await tester.pumpAndSettle();
      expect(find.byType(ProjectDetailDialog), findsOneWidget);
      expect(filterProvider.selectedProject?.id, 'zibaapay');

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(find.byType(ProjectDetailDialog), findsNothing);
      expect(filterProvider.selectedProject, isNull);

      // Close via X button
      await tester.tap(find.text('ZibaaPay'));
      await tester.pumpAndSettle();
      expect(find.byType(ProjectDetailDialog), findsOneWidget);

      await tester.tap(find.byIcon(Icons.close_rounded));
      await tester.pumpAndSettle();
      expect(find.byType(ProjectDetailDialog), findsNothing);
      expect(filterProvider.selectedProject, isNull);

      // Close via scrim tap
      await tester.tap(find.text('ZibaaPay'));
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
  });
}

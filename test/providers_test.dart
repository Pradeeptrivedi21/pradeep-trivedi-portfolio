import 'package:flutter_test/flutter_test.dart';
import 'package:pradeep_portfolio/core/constants/portfolio_asset_urls.dart';
import 'package:pradeep_portfolio/core/constants/portfolio_data.dart';
import 'package:pradeep_portfolio/models/resume_metadata_model.dart';
import 'package:pradeep_portfolio/providers/navigation_provider.dart';
import 'package:pradeep_portfolio/providers/project_filter_provider.dart';
import 'package:pradeep_portfolio/providers/resume_provider.dart';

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
    test('exposes Google Drive resume PDF URL and filename', () {
      final provider = ResumeProvider();
      expect(
        provider.activeResume.fileName,
        ResumeMetadataModel.defaultFileName,
      );
      expect(
        provider.activeResume.downloadUrl,
        PortfolioAssetUrls.resumePdfViewUrl,
      );
      expect(provider.isLoading, isFalse);
    });
  });
}

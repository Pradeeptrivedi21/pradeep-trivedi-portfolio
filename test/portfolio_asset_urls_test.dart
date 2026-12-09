import 'package:flutter_test/flutter_test.dart';
import 'package:pradeep_portfolio/core/constants/portfolio_asset_urls.dart';
import 'package:pradeep_portfolio/core/constants/portfolio_projects_data.dart';

void main() {
  test('every portfolio image resolves to a valid Google Drive lh3 URL', () {
    final paths = <String>{
      'assets/images/profile_photo.jpg',
      for (final project in PortfolioProjectsData.projects) ...[
        ...project.previewImages,
        for (final sub in project.subApps) ...sub.screenshots,
      ],
    };

    expect(paths, isNotEmpty);
    for (final path in paths) {
      final resolved = PortfolioAssetUrls.resolve(path);
      expect(resolved, isNotNull, reason: 'Missing Drive URL for $path');
      expect(
        resolved,
        startsWith('https://lh3.googleusercontent.com/d/'),
        reason: 'Unexpected URL format for $path',
      );
    }
  });
}

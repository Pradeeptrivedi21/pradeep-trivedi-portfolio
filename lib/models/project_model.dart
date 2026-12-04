/// Represents a single app within a multi-app ecosystem project (e.g. Valezo).
class ProjectSubApp {
  const ProjectSubApp({
    required this.name,
    required this.subtitle,
    required this.screenshots,
    this.appStoreUrl,
    this.playStoreUrl,
    this.isLandscape = false,
  });

  final String name;
  final String subtitle;
  final List<String> screenshots;
  final String? appStoreUrl;
  final String? playStoreUrl;
  final bool isLandscape;
}

/// Represents a portfolio project with multi-category filtering support.
class ProjectModel {
  const ProjectModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.categories,
    required this.techStack,
    required this.highlights,
    required this.platforms,
    this.role,
    this.previewImages = const [],
    this.appStoreUrl,
    this.playStoreUrl,
    this.webUrl,
    this.subApps = const [],
  });

  final String id;
  final String title;
  final String subtitle;
  final String description;

  /// List of filter categories this project belongs to (e.g. Mobile Applications, FinTech).
  final List<String> categories;
  final List<String> techStack;
  final List<String> highlights;
  final List<String> platforms;
  final String? role;

  /// Optional asset paths for real project screenshots shown on cards and in detail dialogs.
  final List<String> previewImages;

  /// Optional official store download links and live website URL.
  final String? appStoreUrl;
  final String? playStoreUrl;
  final String? webUrl;

  /// Optional sub-apps for multi-app ecosystem projects (e.g. Customer, Partner, Driver).
  final List<ProjectSubApp> subApps;

  bool matchesCategory(String category) {
    if (category == 'All Projects') return true;
    return categories.contains(category);
  }
}

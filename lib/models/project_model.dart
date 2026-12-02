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

  bool matchesCategory(String category) {
    if (category == 'All Projects') return true;
    return categories.contains(category);
  }
}

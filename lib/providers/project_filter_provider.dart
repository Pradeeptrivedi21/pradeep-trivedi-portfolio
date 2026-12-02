import 'package:flutter/foundation.dart';
import '../core/constants/portfolio_data.dart';
import '../models/project_model.dart';

/// Manages project category filtering and case-study selection.
class ProjectFilterProvider extends ChangeNotifier {
  ProjectFilterProvider({List<ProjectModel>? projects})
      : _allProjects = projects ?? PortfolioData.projects;

  final List<ProjectModel> _allProjects;
  String _selectedCategory = PortfolioData.projectCategories.first;
  ProjectModel? _selectedProject;

  List<String> get categories => PortfolioData.projectCategories;
  String get selectedCategory => _selectedCategory;
  ProjectModel? get selectedProject => _selectedProject;

  List<ProjectModel> get filteredProjects => _allProjects
      .where((project) => project.matchesCategory(_selectedCategory))
      .toList(growable: false);

  void selectCategory(String category) {
    if (!categories.contains(category) || _selectedCategory == category) {
      return;
    }
    _selectedCategory = category;
    notifyListeners();
  }

  void selectProject(ProjectModel project) {
    _selectedProject = project;
    notifyListeners();
  }

  void clearSelectedProject() {
    if (_selectedProject == null) return;
    _selectedProject = null;
    notifyListeners();
  }
}

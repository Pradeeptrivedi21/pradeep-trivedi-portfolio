import 'package:flutter/material.dart';
import '../core/constants/portfolio_data.dart';

/// Manages active section tracking, smooth section scrolling, and mobile drawer state.
class NavigationProvider extends ChangeNotifier {
  NavigationProvider({ScrollController? scrollController})
      : scrollController = scrollController ?? ScrollController();

  final ScrollController scrollController;

  final Map<String, GlobalKey> _sectionKeys = {
    for (final section in PortfolioData.navSections) section: GlobalKey(),
  };

  String _activeSection = PortfolioData.navSections.first;
  bool _isDrawerOpen = false;

  String get activeSection => _activeSection;
  bool get isDrawerOpen => _isDrawerOpen;
  List<String> get sections => PortfolioData.navSections;

  GlobalKey keyFor(String section) =>
      _sectionKeys.putIfAbsent(section, GlobalKey.new);

  void setActiveSection(String section) {
    if (!sections.contains(section) || _activeSection == section) return;
    _activeSection = section;
    notifyListeners();
  }

  void openDrawer() {
    if (_isDrawerOpen) return;
    _isDrawerOpen = true;
    notifyListeners();
  }

  void closeDrawer() {
    if (!_isDrawerOpen) return;
    _isDrawerOpen = false;
    notifyListeners();
  }

  void toggleDrawer() {
    _isDrawerOpen = !_isDrawerOpen;
    notifyListeners();
  }

  Future<void> scrollTo(String section) async {
    setActiveSection(section);
    closeDrawer();

    final targetContext = _sectionKeys[section]?.currentContext;
    if (targetContext != null) {
      await Scrollable.ensureVisible(
        targetContext,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }
}

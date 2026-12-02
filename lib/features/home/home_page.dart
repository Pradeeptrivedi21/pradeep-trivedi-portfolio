import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_breakpoints.dart';
import '../../core/widgets/circuit_background.dart';
import '../../providers/navigation_provider.dart';
import '../about/about_section.dart';
import '../admin/admin_dialog.dart';
import '../contact/contact_section.dart';
import '../education/education_section.dart';
import '../experience/experience_section.dart';
import '../hero/hero_section.dart';
import '../navbar/mobile_drawer.dart';
import '../navbar/navbar_widget.dart';
import '../projects/projects_section.dart';
import '../skills/skills_section.dart';

/// Main scrollable portfolio page wiring all Phase 2+ sections and NavigationProvider.
class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    this.openAdminOnLoad = false,
  });

  final bool openAdminOnLoad;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  NavigationProvider? _navProvider;
  bool _openedAdminOnLoad = false;

  @override
  void initState() {
    super.initState();
    if (widget.openAdminOnLoad) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || _openedAdminOnLoad) return;
        _openedAdminOnLoad = true;
        AdminDialog.show(context);
      });
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final provider = context.read<NavigationProvider>();
    if (_navProvider != provider) {
      _navProvider?.scrollController.removeListener(_onScroll);
      _navProvider = provider;
      _navProvider!.scrollController.addListener(_onScroll);
    }
  }

  void _onScroll() {
    final nav = _navProvider;
    if (nav == null || !mounted) return;

    const triggerOffset = NavbarWidget.height + 120.0;
    String currentSection = nav.sections.first;

    for (final section in nav.sections) {
      final ctx = nav.keyFor(section).currentContext;
      if (ctx == null) continue;
      final renderObject = ctx.findRenderObject();
      if (renderObject is! RenderBox || !renderObject.hasSize) continue;

      final top = renderObject.localToGlobal(Offset.zero).dy;
      if (top <= triggerOffset) {
        currentSection = section;
      }
    }

    nav.setActiveSection(currentSection);
  }

  @override
  void dispose() {
    _navProvider?.scrollController.removeListener(_onScroll);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final navProvider = context.read<NavigationProvider>();
    final showDrawer = !context.isDesktop;
    final attachSectionKeys = ModalRoute.of(context)?.isCurrent ?? true;

    Key? sectionKey(String section) =>
        attachSectionKeys ? navProvider.keyFor(section) : null;

    return Scaffold(
      body: CircuitBackground(
        child: Stack(
          children: [
            SingleChildScrollView(
              controller: navProvider.scrollController,
              padding: const EdgeInsets.only(top: NavbarWidget.height),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  KeyedSubtree(
                    key: sectionKey('Home'),
                    child: const HeroSection(),
                  ),
                  KeyedSubtree(
                    key: sectionKey('About'),
                    child: const AboutSection(),
                  ),
                  KeyedSubtree(
                    key: sectionKey('Skills'),
                    child: const SkillsSection(),
                  ),
                  KeyedSubtree(
                    key: sectionKey('Experience'),
                    child: const ExperienceSection(),
                  ),
                  KeyedSubtree(
                    key: sectionKey('Projects'),
                    child: const ProjectsSection(),
                  ),
                  KeyedSubtree(
                    key: sectionKey('Education'),
                    child: const EducationSection(),
                  ),
                  KeyedSubtree(
                    key: sectionKey('Contact'),
                    child: const ContactSection(),
                  ),
                ],
              ),
            ),
            const Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: NavbarWidget(),
            ),
            if (showDrawer) const MobileDrawer(),
          ],
        ),
      ),
    );
  }
}

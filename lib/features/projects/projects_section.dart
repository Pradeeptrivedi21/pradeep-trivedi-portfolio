import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_breakpoints.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/responsive_layout.dart';
import '../../core/widgets/scroll_reveal.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/tech_chip.dart';
import '../../models/project_model.dart';
import '../../providers/project_filter_provider.dart';
import 'project_card.dart';
import 'project_detail_dialog.dart';

/// Interactive project showcase with category filter pills, responsive grid,
/// and case-study modal dialog.
class ProjectsSection extends StatefulWidget {
  const ProjectsSection({super.key});

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection> {
  final Map<String, FocusNode> _cardFocusNodes = {};

  FocusNode _focusNodeFor(String projectId) =>
      _cardFocusNodes.putIfAbsent(projectId, FocusNode.new);

  @override
  void dispose() {
    for (final node in _cardFocusNodes.values) {
      node.dispose();
    }
    super.dispose();
  }

  Future<void> _openCaseStudy(
    BuildContext context,
    ProjectFilterProvider filterProvider,
    ProjectModel project,
  ) async {
    final cardFocus = _focusNodeFor(project.id);
    filterProvider.selectProject(project);

    await showDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.black.withValues(alpha: 0.75),
      builder: (dialogContext) => ProjectDetailDialog(
        project: project,
        onClose: () => Navigator.of(dialogContext).pop(),
      ),
    );

    filterProvider.clearSelectedProject();
    if (mounted) {
      cardFocus.requestFocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    final filterProvider = context.watch<ProjectFilterProvider>();
    final projects = filterProvider.filteredProjects;
    final isDesktop = context.isDesktop;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: isDesktop ? 72 : 52),
      child: ContentContainer(
        child: ScrollReveal(
          child: Column(
            children: [
              const SectionHeader(
                eyebrow: 'Projects',
                title: 'Our Projects Speak for Us',
                subtitle:
                    'Building scalable digital experiences through design, engineering and innovation.',
              ),
              const SizedBox(height: 32),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                alignment: WrapAlignment.center,
                children: [
                  for (final category in filterProvider.categories)
                    Semantics(
                      button: true,
                      selected: filterProvider.selectedCategory == category,
                      label: 'Filter projects by $category',
                      child: FilterPill(
                        label: category,
                        isSelected: filterProvider.selectedCategory == category,
                        onTap: () => filterProvider.selectCategory(category),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 32),
              AnimatedSwitcher(
                duration: disableAnimations
                    ? Duration.zero
                    : const Duration(milliseconds: 220),
                switchInCurve: Curves.easeOut,
                switchOutCurve: Curves.easeIn,
                child: projects.isEmpty
                    ? const _EmptyProjectsState(key: ValueKey('empty-projects'))
                    : LayoutBuilder(
                        key: ValueKey<String>(filterProvider.selectedCategory),
                        builder: (context, constraints) {
                          final columns = context.isMobile ? 1 : 2;
                          const spacing = 22.0;
                          final cardWidth =
                              (constraints.maxWidth - spacing * (columns - 1)) /
                                  columns;

                          return Wrap(
                            spacing: spacing,
                            runSpacing: spacing,
                            children: [
                              for (var i = 0; i < projects.length; i++)
                                SizedBox(
                                  width: cardWidth,
                                  child: ProjectCard(
                                    project: projects[i],
                                    index: i,
                                    focusNode: _focusNodeFor(projects[i].id),
                                    onTap: () => _openCaseStudy(
                                      context,
                                      filterProvider,
                                      projects[i],
                                    ),
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyProjectsState extends StatelessWidget {
  const _EmptyProjectsState({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.apps_outage_rounded,
            size: 36,
            color: AppColors.primaryAccentHover,
          ),
          const SizedBox(height: 12),
          Text(
            'No projects found in this category',
            style: AppTypography.titleMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Text(
            'Try selecting All Projects to view the full portfolio.',
            style: AppTypography.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

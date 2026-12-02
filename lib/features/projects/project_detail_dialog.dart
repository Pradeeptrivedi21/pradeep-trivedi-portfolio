import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/constants/app_breakpoints.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/tech_chip.dart';
import '../../models/project_model.dart';
import 'project_mockup_visual.dart';

/// Case-study modal dialog (max 900px centered on desktop/tablet, full-screen on mobile).
class ProjectDetailDialog extends StatelessWidget {
  const ProjectDetailDialog({
    super.key,
    required this.project,
    required this.onClose,
  });

  final ProjectModel project;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;

    return CallbackShortcuts(
      bindings: <ShortcutActivator, VoidCallback>{
        const SingleActivator(LogicalKeyboardKey.escape): onClose,
      },
      child: Dialog(
        backgroundColor: AppColors.cardBackground,
        insetPadding: isMobile
            ? EdgeInsets.zero
            : const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(isMobile ? 0 : 20),
          side: isMobile
              ? BorderSide.none
              : const BorderSide(color: AppColors.borderHover),
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: isMobile ? double.infinity : 900,
            maxHeight: isMobile ? double.infinity : 820,
          ),
          child: Column(
            mainAxisSize: isMobile ? MainAxisSize.max : MainAxisSize.min,
            children: [
              _DialogHeader(project: project, onClose: onClose),
              const Divider(color: AppColors.border, height: 1),
              Flexible(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(isMobile ? 20 : 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ProjectMockupVisual(
                        visual: projectVisualForId(project.id),
                        projectTitle: project.title,
                        height: isMobile ? 190 : 240,
                      ),
                      const SizedBox(height: 22),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final platform in project.platforms)
                            TechChip(label: platform, highlighted: true),
                          if (project.role != null)
                            TechChip(label: project.role!),
                        ],
                      ),
                      const SizedBox(height: 18),
                      Text(
                        project.description,
                        style: AppTypography.bodyLarge.copyWith(
                          color: AppColors.primaryText.withValues(alpha: 0.92),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text('Key Highlights', style: AppTypography.titleMedium),
                      const SizedBox(height: 12),
                      for (final highlight in project.highlights)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 8),
                                child: Container(
                                  width: 6,
                                  height: 6,
                                  decoration: const BoxDecoration(
                                    color: AppColors.primaryAccentHover,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  highlight,
                                  style: AppTypography.bodyMedium.copyWith(
                                    color: AppColors.secondaryText,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      const SizedBox(height: 20),
                      Text('Tech Stack', style: AppTypography.titleMedium),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final tech in project.techStack)
                            TechChip(label: tech),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DialogHeader extends StatelessWidget {
  const _DialogHeader({required this.project, required this.onClose});

  final ProjectModel project;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 18, 16, 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(project.title, style: AppTypography.headlineMedium),
                const SizedBox(height: 4),
                Text(
                  project.subtitle,
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.primaryAccentHover,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Semantics(
            button: true,
            label: 'Close case study dialog',
            child: IconButton(
              onPressed: onClose,
              tooltip: 'Close (Esc)',
              icon: const Icon(Icons.close_rounded),
              color: AppColors.primaryText,
              style: IconButton.styleFrom(
                backgroundColor: AppColors.surfaceElevated,
                side: const BorderSide(color: AppColors.border),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

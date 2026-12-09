import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/constants/app_breakpoints.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/utils/launch_helpers.dart';
import '../../core/widgets/portfolio_image.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/tech_chip.dart';
import '../../models/project_model.dart';
import 'project_mockup_visual.dart';

/// Case-study modal dialog (max 900px centered on desktop/tablet, full-screen on mobile).
class ProjectDetailDialog extends StatefulWidget {
  const ProjectDetailDialog({
    super.key,
    required this.project,
    required this.onClose,
  });

  final ProjectModel project;
  final VoidCallback onClose;

  @override
  State<ProjectDetailDialog> createState() => _ProjectDetailDialogState();
}

class _ProjectDetailDialogState extends State<ProjectDetailDialog> {
  int _selectedSubAppIndex = 0;

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    final project = widget.project;
    final hasSubApps = project.subApps.isNotEmpty;
    final activeSubApp = hasSubApps
        ? project.subApps[_selectedSubAppIndex.clamp(0, project.subApps.length - 1)]
        : null;

    return CallbackShortcuts(
      bindings: <ShortcutActivator, VoidCallback>{
        const SingleActivator(LogicalKeyboardKey.escape): widget.onClose,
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
              _DialogHeader(project: project, onClose: widget.onClose),
              const Divider(color: AppColors.border, height: 1),
              Flexible(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(isMobile ? 20 : 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (hasSubApps) ...[
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: [
                            for (var i = 0; i < project.subApps.length; i++)
                              FilterPill(
                                label: project.subApps[i].name,
                                isSelected: i == _selectedSubAppIndex,
                                onTap: () =>
                                    setState(() => _selectedSubAppIndex = i),
                              ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          activeSubApp!.subtitle,
                          style: AppTypography.titleMedium.copyWith(
                            color: AppColors.primaryAccentHover,
                          ),
                        ),
                        const SizedBox(height: 14),
                        _ProjectScreenshotsGallery(
                          images: activeSubApp.screenshots,
                          projectTitle: activeSubApp.name,
                          isMobile: isMobile,
                          isLandscape: activeSubApp.isLandscape,
                        ),
                        if (activeSubApp.appStoreUrl != null ||
                            activeSubApp.playStoreUrl != null) ...[
                          const SizedBox(height: 18),
                          _StoreButtonsRow(
                            title: activeSubApp.name,
                            appStoreUrl: activeSubApp.appStoreUrl,
                            playStoreUrl: activeSubApp.playStoreUrl,
                          ),
                        ],
                      ] else if (project.previewImages.isNotEmpty)
                        _ProjectScreenshotsGallery(
                          images: project.previewImages,
                          projectTitle: project.title,
                          isMobile: isMobile,
                        )
                      else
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
                      if (!hasSubApps &&
                          (project.appStoreUrl != null ||
                              project.playStoreUrl != null ||
                              project.webUrl != null)) ...[
                        const SizedBox(height: 20),
                        _StoreButtonsRow(
                          title: project.title,
                          appStoreUrl: project.appStoreUrl,
                          playStoreUrl: project.playStoreUrl,
                          webUrl: project.webUrl,
                        ),
                      ],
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

class _StoreButtonsRow extends StatelessWidget {
  const _StoreButtonsRow({
    required this.title,
    this.appStoreUrl,
    this.playStoreUrl,
    this.webUrl,
  });

  final String title;
  final String? appStoreUrl;
  final String? playStoreUrl;
  final String? webUrl;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        if (appStoreUrl != null)
          Semantics(
            button: true,
            label: 'Download $title on the App Store',
            child: PrimaryButton(
              label: 'Download on the App Store',
              icon: Icons.apple_rounded,
              onPressed: () => LaunchHelpers.openExternalUrl(appStoreUrl!),
            ),
          ),
        if (playStoreUrl != null)
          Semantics(
            button: true,
            label: 'Get $title on Google Play',
            child: PrimaryButton(
              label: 'Get it on Google Play',
              variant: PrimaryButtonVariant.outlined,
              icon: Icons.shop_rounded,
              onPressed: () => LaunchHelpers.openExternalUrl(playStoreUrl!),
            ),
          ),
        if (webUrl != null)
          Semantics(
            button: true,
            label: 'Visit $title website',
            child: PrimaryButton(
              label: 'Visit Website',
              variant: PrimaryButtonVariant.outlined,
              icon: Icons.language_rounded,
              onPressed: () => LaunchHelpers.openExternalUrl(webUrl!),
            ),
          ),
      ],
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

class _ProjectScreenshotsGallery extends StatelessWidget {
  const _ProjectScreenshotsGallery({
    required this.images,
    required this.projectTitle,
    required this.isMobile,
    this.isLandscape = false,
  });

  final List<String> images;
  final String projectTitle;
  final bool isMobile;
  final bool isLandscape;

  void _openLightbox(BuildContext context, int initialIndex) {
    showDialog<void>(
      context: context,
      barrierColor: Colors.black87,
      builder: (dialogContext) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(24),
        child: Stack(
          alignment: Alignment.center,
          children: [
            InteractiveViewer(
              minScale: 0.8,
              maxScale: 3.0,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: PortfolioImage(
                  path: images[initialIndex],
                  fit: BoxFit.contain,
                ),
              ),
            ),
            Positioned(
              top: 8,
              right: 8,
              child: IconButton(
                onPressed: () => Navigator.of(dialogContext).pop(),
                tooltip: 'Close preview',
                icon: const Icon(Icons.close_rounded),
                color: AppColors.primaryText,
                style: IconButton.styleFrom(
                  backgroundColor: AppColors.cardBackground,
                  side: const BorderSide(color: AppColors.border),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (images.length <= 2 && !isMobile) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < images.length; i++) ...[
            if (i > 0) const SizedBox(width: 14),
            Expanded(
              child: _ScreenshotTile(
                imagePath: images[i],
                semanticLabel: '$projectTitle screenshot ${i + 1}',
                onTap: () => _openLightbox(context, i),
              ),
            ),
          ],
        ],
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = isLandscape
            ? (isMobile ? 1 : 2)
            : (isMobile ? 2 : (constraints.maxWidth >= 680 ? 4 : 3));
        const spacing = 12.0;
        final tileWidth =
            (constraints.maxWidth - spacing * (columns - 1)) / columns;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: [
            for (var i = 0; i < images.length; i++)
              SizedBox(
                width: tileWidth,
                child: _ScreenshotTile(
                  imagePath: images[i],
                  semanticLabel: '$projectTitle screenshot ${i + 1}',
                  onTap: () => _openLightbox(context, i),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _ScreenshotTile extends StatelessWidget {
  const _ScreenshotTile({
    required this.imagePath,
    required this.semanticLabel,
    required this.onTap,
  });

  final String imagePath;
  final String semanticLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      image: true,
      label: '$semanticLabel, tap to enlarge',
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.border),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(9),
              child: PortfolioImage(
                path: imagePath,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

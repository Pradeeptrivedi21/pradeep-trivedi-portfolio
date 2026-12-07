import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/utils/launch_helpers.dart';
import '../../core/widgets/tech_chip.dart';
import '../../models/project_model.dart';
import 'project_mockup_visual.dart';

/// Interactive portfolio project card with illustrative mockup, hover lift,
/// focus ring, staggered entry animation, and case-study trigger.
class ProjectCard extends StatefulWidget {
  const ProjectCard({
    super.key,
    required this.project,
    required this.index,
    required this.onTap,
    this.focusNode,
  });

  final ProjectModel project;
  final int index;
  final VoidCallback onTap;
  final FocusNode? focusNode;

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _entryController;
  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;
  bool _hovered = false;
  bool _focused = false;
  bool _animatedOnce = false;

  @override
  void initState() {
    super.initState();
    _entryController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 420),
    );
    _opacity = CurvedAnimation(
      parent: _entryController,
      curve: Curves.easeOutCubic,
    );
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _entryController, curve: Curves.easeOutCubic),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) => _startEntry());
  }

  void _startEntry() {
    if (!mounted || _animatedOnce) return;
    _animatedOnce = true;
    if (MediaQuery.disableAnimationsOf(context)) {
      _entryController.value = 1.0;
      return;
    }
    final delayMs = (widget.index * 55).clamp(0, 330);
    Future<void>.delayed(Duration(milliseconds: delayMs), () {
      if (mounted) _entryController.forward();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _entryController.value = 1.0;
    }
  }

  @override
  void dispose() {
    _entryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final project = widget.project;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final active = _hovered || _focused;
    final visibleChips = project.techStack.take(4).toList(growable: false);
    final overflowCount = project.techStack.length - visibleChips.length;

    final cardAppStoreUrl = project.appStoreUrl ??
        (project.subApps.isNotEmpty ? project.subApps.first.appStoreUrl : null);
    final cardPlayStoreUrl = project.playStoreUrl ??
        (project.subApps.isNotEmpty
            ? project.subApps.first.playStoreUrl
            : null);

    final card = Semantics(
      button: true,
      label: 'View case study for ${project.title}: ${project.subtitle}',
      child: FocusableActionDetector(
        focusNode: widget.focusNode,
        mouseCursor: SystemMouseCursors.click,
        onShowHoverHighlight: (value) => setState(() => _hovered = value),
        onShowFocusHighlight: (value) => setState(() => _focused = value),
        shortcuts: const <ShortcutActivator, Intent>{
          SingleActivator(LogicalKeyboardKey.enter): ActivateIntent(),
          SingleActivator(LogicalKeyboardKey.space): ActivateIntent(),
        },
        actions: <Type, Action<Intent>>{
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (_) {
              widget.onTap();
              return null;
            },
          ),
        },
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: disableAnimations
                ? Duration.zero
                : const Duration(milliseconds: 180),
            curve: Curves.easeOut,
            transform: Matrix4.translationValues(0, active ? -4 : 0, 0),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: active
                    ? [AppColors.surfaceElevated, AppColors.cardBackground]
                    : [AppColors.cardBackground, AppColors.cardBackground],
              ),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: active
                    ? AppColors.primaryAccent.withValues(alpha: 0.85)
                    : AppColors.border,
                width: active ? 1.4 : 1.0,
              ),
              boxShadow: active
                  ? [
                      BoxShadow(
                        color: AppColors.primaryAccent.withValues(alpha: 0.2),
                        blurRadius: 26,
                        offset: const Offset(0, 10),
                      ),
                    ]
                  : const [],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ProjectMockupVisual(
                  visual: projectVisualForId(project.id),
                  projectTitle: project.title,
                  height: 176,
                  previewImages: project.previewImages,
                ),
                const SizedBox(height: 18),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final platform in project.platforms)
                      _PlatformBadge(
                        platform: platform,
                        onTap: (platform.toLowerCase() == 'web' &&
                                project.webUrl != null)
                            ? () => LaunchHelpers.openExternalUrl(project.webUrl!)
                            : null,
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  project.title,
                  style: AppTypography.titleLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  project.subtitle,
                  style: AppTypography.labelSmall.copyWith(
                    color: AppColors.primaryAccentHover,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  project.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.bodyMedium,
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final tech in visibleChips) TechChip(label: tech),
                    if (overflowCount > 0)
                      TechChip(label: '+$overflowCount', highlighted: true),
                  ],
                ),
                if (cardAppStoreUrl != null ||
                    cardPlayStoreUrl != null ||
                    project.webUrl != null) ...[
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      if (cardAppStoreUrl != null)
                        _StoreLinkChip(
                          label: 'Download on the App Store',
                          icon: Icons.apple_rounded,
                          onTap: () => LaunchHelpers.openExternalUrl(
                            cardAppStoreUrl,
                          ),
                        ),
                      if (cardPlayStoreUrl != null)
                        _StoreLinkChip(
                          label: 'Get it on Google Play',
                          icon: Icons.shop_rounded,
                          onTap: () => LaunchHelpers.openExternalUrl(
                            cardPlayStoreUrl,
                          ),
                        ),
                      if (project.webUrl != null)
                        _StoreLinkChip(
                          label: 'Visit Website',
                          icon: Icons.language_rounded,
                          onTap: () => LaunchHelpers.openExternalUrl(
                            project.webUrl!,
                          ),
                        ),
                    ],
                  ),
                ],
                const SizedBox(height: 18),
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        'View case study',
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.labelLarge.copyWith(
                          color: active
                              ? AppColors.primaryAccentHover
                              : AppColors.primaryText,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Icon(
                      Icons.arrow_forward_rounded,
                      size: 16,
                      color: active
                          ? AppColors.primaryAccentHover
                          : AppColors.secondaryText,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );

    if (disableAnimations) return card;

    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(position: _slide, child: card),
    );
  }
}

class _PlatformBadge extends StatefulWidget {
  const _PlatformBadge({required this.platform, this.onTap});

  final String platform;
  final VoidCallback? onTap;

  @override
  State<_PlatformBadge> createState() => _PlatformBadgeState();
}

class _PlatformBadgeState extends State<_PlatformBadge> {
  bool _hovered = false;

  IconData get _icon => switch (widget.platform.toLowerCase()) {
        'android' => Icons.android_rounded,
        'ios' => Icons.phone_iphone_rounded,
        'web' => Icons.language_rounded,
        _ => Icons.devices_rounded,
      };

  @override
  Widget build(BuildContext context) {
    final interactive = widget.onTap != null;
    final badge = AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: (_hovered && interactive)
            ? AppColors.primaryAccentSoft
            : AppColors.surfaceElevated,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: (_hovered && interactive)
              ? AppColors.primaryAccent
              : AppColors.border,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(_icon, size: 12, color: AppColors.primaryAccentHover),
          const SizedBox(width: 5),
          Text(
            widget.platform,
            style: AppTypography.labelSmall.copyWith(
              fontSize: 11,
              color: AppColors.primaryText,
            ),
          ),
          if (interactive) ...[
            const SizedBox(width: 4),
            const Icon(
              Icons.open_in_new_rounded,
              size: 10,
              color: AppColors.primaryAccentHover,
            ),
          ],
        ],
      ),
    );

    if (!interactive) return badge;

    return Semantics(
      button: true,
      label: 'Open ${widget.platform} website',
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: badge,
        ),
      ),
    );
  }
}

class _StoreLinkChip extends StatefulWidget {
  const _StoreLinkChip({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  State<_StoreLinkChip> createState() => _StoreLinkChipState();
}

class _StoreLinkChipState extends State<_StoreLinkChip> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: widget.label,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
            decoration: BoxDecoration(
              color: _hovered
                  ? AppColors.primaryAccentSoft
                  : AppColors.surfaceElevated,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: _hovered ? AppColors.primaryAccent : AppColors.borderHover,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  widget.icon,
                  size: 14,
                  color: AppColors.primaryAccentHover,
                ),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    widget.label,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.labelSmall.copyWith(
                      fontSize: 11.5,
                      color: AppColors.primaryText,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

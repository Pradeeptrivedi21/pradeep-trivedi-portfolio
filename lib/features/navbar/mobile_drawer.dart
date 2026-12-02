import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/utils/launch_helpers.dart';
import '../../core/widgets/primary_button.dart';
import '../../providers/navigation_provider.dart';
import '../../providers/resume_provider.dart';
import 'navbar_widget.dart';

/// Responsive slide-down drawer for mobile and tablet viewports (< 1024px).
class MobileDrawer extends StatelessWidget {
  const MobileDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final navProvider = context.watch<NavigationProvider>();
    final resumeProvider = context.watch<ResumeProvider>();

    if (!navProvider.isDrawerOpen) {
      return const SizedBox.shrink();
    }

    return Positioned.fill(
      top: NavbarWidget.height,
      child: Stack(
        children: [
          Semantics(
            button: true,
            label: 'Dismiss navigation menu',
            child: GestureDetector(
              onTap: navProvider.closeDrawer,
              child: Container(
                color: Colors.black.withValues(alpha: 0.6),
              ),
            ),
          ),
          Container(
            width: double.infinity,
            constraints: const BoxConstraints(maxHeight: 520),
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            decoration: const BoxDecoration(
              color: AppColors.cardBackground,
              border: Border(
                bottom: BorderSide(color: AppColors.border),
              ),
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final section in navProvider.sections) ...[
                    _DrawerNavItem(
                      label: section,
                      icon: navIconForSection(section),
                      isActive: navProvider.activeSection == section,
                      onTap: () => navProvider.scrollTo(section),
                    ),
                    const SizedBox(height: 6),
                  ],
                  const SizedBox(height: 10),
                  Semantics(
                    button: true,
                    label: 'Download Resume PDF',
                    child: PrimaryButton(
                      label: 'Download Resume',
                      icon: Icons.download_rounded,
                      isLoading: resumeProvider.isLoading,
                      onPressed: () {
                        navProvider.closeDrawer();
                        LaunchHelpers.openResume(resumeProvider);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DrawerNavItem extends StatefulWidget {
  const _DrawerNavItem({
    required this.label,
    required this.icon,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool isActive;
  final VoidCallback onTap;

  @override
  State<_DrawerNavItem> createState() => _DrawerNavItemState();
}

class _DrawerNavItemState extends State<_DrawerNavItem> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final active = widget.isActive;
    return Semantics(
      button: true,
      selected: active,
      label: 'Navigate to ${widget.label} section',
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: active
                  ? AppColors.primaryAccentSoft
                  : (_hovered ? AppColors.surfaceElevated : Colors.transparent),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: active
                    ? AppColors.primaryAccent.withValues(alpha: 0.5)
                    : AppColors.border,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  widget.icon,
                  size: 18,
                  color: active
                      ? AppColors.primaryAccentHover
                      : AppColors.secondaryText,
                ),
                const SizedBox(width: 12),
                Text(
                  widget.label,
                  style: AppTypography.labelLarge.copyWith(
                    color: active ? AppColors.primaryText : AppColors.secondaryText,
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

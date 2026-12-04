import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/portfolio_data.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/utils/animation_helpers.dart';
import '../../core/utils/launch_helpers.dart';
import '../../core/widgets/primary_button.dart';
import '../../providers/navigation_provider.dart';
import '../../providers/resume_provider.dart';
import 'navbar_widget.dart';

/// Responsive slide-in right sidebar drawer for mobile and tablet viewports (< 1024px).
class MobileDrawer extends StatelessWidget {
  const MobileDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final navProvider = context.watch<NavigationProvider>();
    final resumeProvider = context.watch<ResumeProvider>();

    if (!navProvider.isDrawerOpen) {
      return const SizedBox.shrink();
    }

    final reduceMotion = shouldReduceMotion(context);
    final screenWidth = MediaQuery.sizeOf(context).width;
    final drawerWidth = math.min(310.0, screenWidth * 0.84);

    return Positioned.fill(
      top: NavbarWidget.height,
      child: Stack(
        children: [
          Semantics(
            button: true,
            label: 'Dismiss navigation menu',
            child: GestureDetector(
              onTap: navProvider.closeDrawer,
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                child: Container(
                  color: Colors.black.withValues(alpha: 0.65),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: TweenAnimationBuilder<Offset>(
              tween: Tween<Offset>(
                begin: reduceMotion ? Offset.zero : const Offset(1.0, 0.0),
                end: Offset.zero,
              ),
              duration: reduceMotion
                  ? Duration.zero
                  : const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              builder: (context, offset, child) => FractionalTranslation(
                translation: offset,
                child: child,
              ),
              child: Container(
                width: drawerWidth,
                height: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
                decoration: BoxDecoration(
                  color: AppColors.cardBackground.withValues(alpha: 0.96),
                  border: Border(
                    left: BorderSide(
                      color: AppColors.primaryAccent.withValues(alpha: 0.35),
                    ),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Text(
                          'NAVIGATION',
                          style: AppTypography.labelSmall.copyWith(
                            letterSpacing: 1.4,
                            color: AppColors.primaryAccentHover,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          PortfolioData.monogram,
                          style: AppTypography.labelLarge.copyWith(
                            color: AppColors.mutedText,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    const Divider(color: AppColors.border, height: 1),
                    const SizedBox(height: 14),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            for (final section in navProvider.sections) ...[
                              _DrawerNavItem(
                                label: section,
                                icon: navIconForSection(section),
                                isActive: navProvider.activeSection == section,
                                onTap: () => navProvider.scrollTo(section),
                              ),
                              const SizedBox(height: 8),
                            ],
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Divider(color: AppColors.border, height: 1),
                    const SizedBox(height: 14),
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
                    ? AppColors.primaryAccent.withValues(alpha: 0.55)
                    : AppColors.border,
              ),
            ),
            child: Row(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 160),
                  width: 3,
                  height: 18,
                  decoration: BoxDecoration(
                    color: active
                        ? AppColors.primaryAccentHover
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
                const SizedBox(width: 10),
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

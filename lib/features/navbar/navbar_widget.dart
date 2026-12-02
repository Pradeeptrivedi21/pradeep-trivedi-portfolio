import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_breakpoints.dart';
import '../../core/constants/portfolio_data.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/utils/launch_helpers.dart';
import '../../core/widgets/primary_button.dart';
import '../../providers/navigation_provider.dart';
import '../../providers/resume_provider.dart';

/// Maps portfolio section names to navigation icons.
IconData navIconForSection(String section) {
  return switch (section) {
    'Home' => Icons.home_outlined,
    'About' => Icons.person_outline_rounded,
    'Skills' => Icons.code_rounded,
    'Experience' => Icons.work_outline_rounded,
    'Projects' => Icons.apps_rounded,
    'Education' => Icons.school_outlined,
    'Contact' => Icons.mail_outline_rounded,
    _ => Icons.circle_outlined,
  };
}

/// Fixed top navigation bar with monogram, icon+label links, Resume CTA, and mobile hamburger.
class NavbarWidget extends StatelessWidget {
  const NavbarWidget({super.key});

  static const double height = 72.0;

  @override
  Widget build(BuildContext context) {
    final navProvider = context.watch<NavigationProvider>();
    final resumeProvider = context.watch<ResumeProvider>();
    final isDesktop = context.isDesktop;

    return Container(
      height: height,
      decoration: BoxDecoration(
        color: AppColors.background.withValues(alpha: 0.92),
        border: const Border(
          bottom: BorderSide(color: AppColors.border),
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppBreakpoints.maxContentWidth,
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: context.horizontalPadding),
            child: Row(
              children: [
                _MonogramButton(
                  onTap: () => navProvider.scrollTo(PortfolioData.navSections.first),
                ),
                const Spacer(),
                if (isDesktop) ...[
                  Flexible(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          for (final section in navProvider.sections)
                            Padding(
                              padding: const EdgeInsets.only(right: 4),
                              child: _NavItem(
                                label: section,
                                icon: navIconForSection(section),
                                isActive: navProvider.activeSection == section,
                                onTap: () => navProvider.scrollTo(section),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Semantics(
                    button: true,
                    label: 'Open Resume PDF',
                    child: PrimaryButton(
                      label: 'Resume',
                      icon: Icons.description_outlined,
                      isLoading: resumeProvider.isLoading,
                      onPressed: () => LaunchHelpers.openResume(resumeProvider),
                    ),
                  ),
                ] else ...[
                  _HamburgerButton(
                    isOpen: navProvider.isDrawerOpen,
                    onTap: navProvider.toggleDrawer,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MonogramButton extends StatefulWidget {
  const _MonogramButton({required this.onTap});

  final VoidCallback onTap;

  @override
  State<_MonogramButton> createState() => _MonogramButtonState();
}

class _MonogramButtonState extends State<_MonogramButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: '${PortfolioData.name} home',
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: _hovered ? AppColors.surfaceElevated : AppColors.cardBackground,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: _hovered ? AppColors.primaryAccent : AppColors.border,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  PortfolioData.monogram,
                  style: AppTypography.titleLarge.copyWith(
                    letterSpacing: -0.5,
                    color: AppColors.primaryText,
                  ),
                ),
                const SizedBox(width: 4),
                Container(
                  width: 7,
                  height: 7,
                  decoration: const BoxDecoration(
                    color: AppColors.primaryAccent,
                    shape: BoxShape.circle,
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

class _NavItem extends StatefulWidget {
  const _NavItem({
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
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final active = widget.isActive;
    final textColor = active
        ? AppColors.primaryText
        : (_hovered ? AppColors.primaryText : AppColors.secondaryText);
    final iconColor = active
        ? AppColors.primaryAccentHover
        : (_hovered ? AppColors.primaryAccentHover : AppColors.secondaryText);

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
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: active
                  ? AppColors.primaryAccentSoft
                  : (_hovered ? AppColors.surfaceElevated : Colors.transparent),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: active
                    ? AppColors.primaryAccent.withValues(alpha: 0.45)
                    : Colors.transparent,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(widget.icon, size: 16, color: iconColor),
                const SizedBox(width: 6),
                Text(
                  widget.label,
                  style: AppTypography.labelLarge.copyWith(
                    fontSize: 13.5,
                    color: textColor,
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

class _HamburgerButton extends StatefulWidget {
  const _HamburgerButton({required this.isOpen, required this.onTap});

  final bool isOpen;
  final VoidCallback onTap;

  @override
  State<_HamburgerButton> createState() => _HamburgerButtonState();
}

class _HamburgerButtonState extends State<_HamburgerButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: widget.isOpen ? 'Close navigation menu' : 'Open navigation menu',
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: _hovered ? AppColors.surfaceElevated : AppColors.cardBackground,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: _hovered ? AppColors.primaryAccent : AppColors.border,
              ),
            ),
            child: Icon(
              widget.isOpen ? Icons.close_rounded : Icons.menu_rounded,
              color: AppColors.primaryText,
              size: 22,
            ),
          ),
        ),
      ),
    );
  }
}

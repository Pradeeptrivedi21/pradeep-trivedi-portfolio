import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_breakpoints.dart';
import '../../core/constants/portfolio_data.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/utils/animation_helpers.dart';
import '../../core/utils/launch_helpers.dart';
import '../../providers/navigation_provider.dart';
import '../../providers/resume_provider.dart';

/// Maps portfolio section names to navigation icons.
IconData navIconForSection(String section) {
  return switch (section) {
    'Home' => Icons.home_rounded,
    'About' => Icons.person_outline_rounded,
    'Skills' => Icons.code_rounded,
    'Experience' => Icons.work_outline_rounded,
    'Projects' => Icons.apps_rounded,
    'Education' => Icons.school_outlined,
    'Contact' => Icons.mail_outline_rounded,
    _ => Icons.circle_outlined,
  };
}

/// Sticky dark-glass top navigation bar matching the futuristic reference design:
/// PT• monogram, all 7 nav links with glowing active pill, gradient Resume CTA,
/// and subtle blue horizon border + scroll progress indicator.
class NavbarWidget extends StatelessWidget {
  const NavbarWidget({super.key});

  static const double height = 74.0;

  @override
  Widget build(BuildContext context) {
    final navProvider = context.watch<NavigationProvider>();
    final resumeProvider = context.watch<ResumeProvider>();
    final isDesktop = context.isDesktop;

    return AnimatedBuilder(
      animation: navProvider.scrollController,
      builder: (context, child) {
        final positions = navProvider.scrollController.positions;
        final pos = positions.length == 1 ? positions.first : null;
        final hasDimensions = pos != null && pos.hasContentDimensions;
        final offset = hasDimensions ? pos.pixels : 0.0;
        final maxExtent = hasDimensions ? pos.maxScrollExtent : 0.0;
        final isScrolled = offset > 12.0;
        final progress =
            maxExtent > 0 ? (offset / maxExtent).clamp(0.0, 1.0) : 0.0;

        return ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
            child: AnimatedContainer(
              duration: shouldReduceMotion(context)
                  ? Duration.zero
                  : const Duration(milliseconds: 200),
              height: height,
              decoration: BoxDecoration(
                color: AppColors.background.withValues(
                  alpha: isScrolled ? 0.88 : 0.68,
                ),
                border: Border(
                  bottom: BorderSide(
                    color: AppColors.primaryAccent.withValues(
                      alpha: isScrolled ? 0.42 : 0.22,
                    ),
                  ),
                ),
                boxShadow: isScrolled
                    ? [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.48),
                          blurRadius: 22,
                          offset: const Offset(0, 6),
                        ),
                      ]
                    : const [],
              ),
              child: Stack(
                children: [
                  child!,
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    height: 2,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: FractionallySizedBox(
                        widthFactor: progress,
                        child: Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                AppColors.primaryAccent,
                                AppColors.cyanAccent,
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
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
                  onTap: () =>
                      navProvider.scrollTo(PortfolioData.navSections.first),
                ),
                if (isDesktop) ...[
                  const SizedBox(width: 16),
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerRight,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            for (final section in navProvider.sections)
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 3,
                                ),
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
                  ),
                  const SizedBox(width: 16),
                  Semantics(
                    button: true,
                    label: 'Open Resume PDF',
                    child: _NavResumeButton(
                      isLoading: resumeProvider.isLoading,
                      onPressed: () => LaunchHelpers.openResume(resumeProvider),
                    ),
                  ),
                ] else ...[
                  const Spacer(),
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

class _NavResumeButton extends StatefulWidget {
  const _NavResumeButton({
    required this.isLoading,
    required this.onPressed,
  });

  final bool isLoading;
  final VoidCallback onPressed;

  @override
  State<_NavResumeButton> createState() => _NavResumeButtonState();
}

class _NavResumeButtonState extends State<_NavResumeButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = shouldReduceMotion(context);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.isLoading ? null : widget.onPressed,
        child: AnimatedScale(
          scale: (_hovered && !reduceMotion) ? 1.03 : 1.0,
          duration: reduceMotion
              ? Duration.zero
              : const Duration(milliseconds: 160),
          child: AnimatedContainer(
            duration: reduceMotion
                ? Duration.zero
                : const Duration(milliseconds: 180),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: _hovered
                    ? [AppColors.primaryAccentHover, AppColors.cyanAccent]
                    : [AppColors.primaryAccent, const Color(0xFF0284C7)],
              ),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(
                color: AppColors.cyanAccent.withValues(alpha: _hovered ? 0.9 : 0.55),
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryAccent.withValues(
                    alpha: _hovered ? 0.5 : 0.32,
                  ),
                  blurRadius: _hovered ? 22 : 14,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (widget.isLoading)
                  const SizedBox(
                    width: 15,
                    height: 15,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.primaryText,
                    ),
                  )
                else
                  const Icon(
                    Icons.description_outlined,
                    size: 16,
                    color: AppColors.primaryText,
                  ),
                const SizedBox(width: 8),
                Text(
                  'Resume',
                  style: AppTypography.labelLarge.copyWith(fontSize: 13.5),
                ),
                const SizedBox(width: 6),
                const Icon(
                  Icons.download_rounded,
                  size: 16,
                  color: AppColors.primaryText,
                ),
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
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: _hovered
                  ? AppColors.surfaceElevated
                  : AppColors.cardBackground.withValues(alpha: 0.85),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(
                color: _hovered
                    ? AppColors.cyanAccent.withValues(alpha: 0.8)
                    : AppColors.primaryAccent.withValues(alpha: 0.4),
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryAccent.withValues(
                    alpha: _hovered ? 0.3 : 0.14,
                  ),
                  blurRadius: 14,
                ),
              ],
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
                const SizedBox(width: 5),
                Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: AppColors.cyanAccent,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.cyanAccent.withValues(alpha: 0.8),
                        blurRadius: 8,
                      ),
                    ],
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
        ? AppColors.cyanAccent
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
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
            decoration: BoxDecoration(
              gradient: active
                  ? LinearGradient(
                      colors: [
                        AppColors.primaryAccent.withValues(
                          alpha: _hovered ? 0.34 : 0.24,
                        ),
                        AppColors.cyanAccent.withValues(
                          alpha: _hovered ? 0.18 : 0.10,
                        ),
                      ],
                    )
                  : null,
              color: active
                  ? null
                  : (_hovered
                      ? AppColors.surfaceElevated.withValues(alpha: 0.8)
                      : Colors.transparent),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(
                color: active
                    ? AppColors.cyanAccent.withValues(alpha: 0.72)
                    : (_hovered
                        ? AppColors.primaryAccent.withValues(alpha: 0.4)
                        : Colors.transparent),
              ),
              boxShadow: active
                  ? [
                      BoxShadow(
                        color: AppColors.primaryAccent.withValues(alpha: 0.28),
                        blurRadius: 14,
                      ),
                    ]
                  : const [],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(widget.icon, size: 15, color: iconColor),
                const SizedBox(width: 6),
                Text(
                  widget.label,
                  style: AppTypography.labelLarge.copyWith(
                    fontSize: 13,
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
              color: _hovered
                  ? AppColors.surfaceElevated
                  : AppColors.cardBackground.withValues(alpha: 0.85),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: _hovered
                    ? AppColors.cyanAccent
                    : AppColors.primaryAccent.withValues(alpha: 0.35),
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

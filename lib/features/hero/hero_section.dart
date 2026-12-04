import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_breakpoints.dart';
import '../../core/constants/portfolio_data.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/utils/animation_helpers.dart';
import '../../core/utils/launch_helpers.dart';
import '../../core/widgets/animated_counter.dart';
import '../../core/widgets/hover_card.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/responsive_layout.dart';
import '../../providers/navigation_provider.dart';
import '../../providers/resume_provider.dart';
import 'hero_tech_visual.dart';

/// Split hero section with staggered entrance, gradient name typography,
/// animated role switcher, count-up metric cards, and interactive IDE visual.
class HeroSection extends StatefulWidget {
  const HeroSection({super.key});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with SingleTickerProviderStateMixin {
  Timer? _roleTimer;
  int _roleIndex = 0;
  Offset? _cursorLocalPos;
  late final AnimationController _entranceController;

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final disableAnimations = shouldReduceMotion(context);
    if (disableAnimations) {
      _entranceController.value = 1.0;
      _roleTimer?.cancel();
      _roleTimer = null;
    } else {
      if (!_entranceController.isCompleted && !_entranceController.isAnimating) {
        _entranceController.forward();
      }
      if (_roleTimer == null && PortfolioData.heroRoles.length > 1) {
        _roleTimer = Timer.periodic(const Duration(seconds: 3), (_) {
          if (!mounted) return;
          setState(() {
            _roleIndex = (_roleIndex + 1) % PortfolioData.heroRoles.length;
          });
        });
      }
    }
  }

  @override
  void dispose() {
    _roleTimer?.cancel();
    _entranceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = context.isDesktop;
    final reduceMotion = shouldReduceMotion(context);

    return MouseRegion(
      onHover: isDesktop && !reduceMotion
          ? (event) => setState(() => _cursorLocalPos = event.localPosition)
          : null,
      onExit: isDesktop && !reduceMotion
          ? (_) => setState(() => _cursorLocalPos = null)
          : null,
      child: Stack(
        children: [
          if (isDesktop && _cursorLocalPos != null && !reduceMotion)
            Positioned.fill(
              child: IgnorePointer(
                child: CustomPaint(
                  painter: _HeroCursorGlowPainter(position: _cursorLocalPos!),
                ),
              ),
            ),
          Padding(
            padding: EdgeInsets.only(
              top: isDesktop ? 56 : 36,
              bottom: isDesktop ? 56 : 40,
            ),
            child: ContentContainer(
              child: isDesktop
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          flex: 6,
                          child: _HeroContent(
                            currentRole: PortfolioData.heroRoles[_roleIndex],
                            entrance: _entranceController,
                          ),
                        ),
                        const SizedBox(width: 48),
                        Expanded(
                          flex: 5,
                          child: _StaggeredItem(
                            controller: _entranceController,
                            start: 0.25,
                            end: 0.9,
                            child: const Center(child: HeroTechVisual()),
                          ),
                        ),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _HeroContent(
                          currentRole: PortfolioData.heroRoles[_roleIndex],
                          entrance: _entranceController,
                        ),
                        const SizedBox(height: 36),
                        _StaggeredItem(
                          controller: _entranceController,
                          start: 0.25,
                          end: 0.9,
                          child: const Center(child: HeroTechVisual()),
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

class _HeroCursorGlowPainter extends CustomPainter {
  const _HeroCursorGlowPainter({required this.position});

  final Offset position;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromCircle(center: position, radius: 240);
    final paint = Paint()
      ..shader = RadialGradient(
        colors: [
          AppColors.primaryAccent.withValues(alpha: 0.08),
          Colors.transparent,
        ],
      ).createShader(rect);
    canvas.drawCircle(position, 240, paint);
  }

  @override
  bool shouldRepaint(covariant _HeroCursorGlowPainter oldDelegate) =>
      oldDelegate.position != position;
}

class _StaggeredItem extends StatelessWidget {
  const _StaggeredItem({
    required this.controller,
    required this.start,
    required this.end,
    required this.child,
  });

  final Animation<double> controller;
  final double start;
  final double end;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (shouldReduceMotion(context)) return child;

    final curve = CurvedAnimation(
      parent: controller,
      curve: Interval(start, end, curve: Curves.easeOutCubic),
    );

    return AnimatedBuilder(
      animation: curve,
      builder: (context, inner) {
        return Opacity(
          opacity: curve.value,
          child: Transform.translate(
            offset: Offset(0, (1 - curve.value) * 18),
            child: inner,
          ),
        );
      },
      child: child,
    );
  }
}

class _HeroContent extends StatelessWidget {
  const _HeroContent({
    required this.currentRole,
    required this.entrance,
  });

  final String currentRole;
  final Animation<double> entrance;

  static const List<IconData> _metricIcons = [
    Icons.timeline_rounded,
    Icons.flutter_dash_rounded,
    Icons.rocket_launch_outlined,
  ];

  @override
  Widget build(BuildContext context) {
    final navProvider = context.read<NavigationProvider>();
    final resumeProvider = context.watch<ResumeProvider>();
    final isMobile = context.isMobile;
    final disableAnimations = shouldReduceMotion(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _StaggeredItem(
          controller: entrance,
          start: 0.0,
          end: 0.45,
          child: _AvailabilityBadge(),
        ),
        const SizedBox(height: 22),
        _StaggeredItem(
          controller: entrance,
          start: 0.1,
          end: 0.6,
          child: ShaderMask(
            shaderCallback: (bounds) => LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.primaryText,
                AppColors.primaryText,
                AppColors.primaryAccentHover.withValues(alpha: 0.88),
              ],
              stops: const [0.0, 0.65, 1.0],
            ).createShader(bounds),
            child: Text(
              PortfolioData.name,
              style: (isMobile
                      ? AppTypography.displayMedium.copyWith(fontSize: 40)
                      : AppTypography.displayLarge.copyWith(
                          fontSize: 58,
                          letterSpacing: -0.8,
                        ))
                  .copyWith(color: Colors.white),
            ),
          ),
        ),
        const SizedBox(height: 12),
        _StaggeredItem(
          controller: entrance,
          start: 0.2,
          end: 0.7,
          child: AnimatedSwitcher(
            duration: disableAnimations
                ? Duration.zero
                : const Duration(milliseconds: 350),
            transitionBuilder: (child, animation) => FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.18),
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              ),
            ),
            child: Align(
              key: ValueKey<String>(currentRole),
              alignment: Alignment.centerLeft,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Text(
                      currentRole,
                      style: (isMobile
                              ? AppTypography.titleLarge
                              : AppTypography.headlineMedium)
                          .copyWith(color: AppColors.primaryAccentHover),
                    ),
                  ),
                  const SizedBox(width: 4),
                  const _BlinkingCursor(),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        _StaggeredItem(
          controller: entrance,
          start: 0.3,
          end: 0.8,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Text(
              'Architecting production-grade Android, iOS & Web apps across FinTech, E-Commerce, and Enterprise ERP with Clean Architecture and Riverpod/BLoC.',
              style: AppTypography.bodyLarge.copyWith(
                color: AppColors.secondaryText,
              ),
            ),
          ),
        ),
        const SizedBox(height: 28),
        _StaggeredItem(
          controller: entrance,
          start: 0.4,
          end: 0.9,
          child: Wrap(
            spacing: 14,
            runSpacing: 14,
            children: [
              for (var i = 0; i < PortfolioData.heroMetrics.length; i++)
                _MetricCard(
                  value: PortfolioData.heroMetrics[i].value,
                  label: PortfolioData.heroMetrics[i].label,
                  icon: _metricIcons[i % _metricIcons.length],
                ),
            ],
          ),
        ),
        const SizedBox(height: 30),
        _StaggeredItem(
          controller: entrance,
          start: 0.5,
          end: 1.0,
          child: Wrap(
            spacing: 14,
            runSpacing: 14,
            children: [
              Semantics(
                button: true,
                label: 'Download Resume PDF',
                child: PrimaryButton(
                  label: 'Download Resume',
                  icon: Icons.download_rounded,
                  isLoading: resumeProvider.isLoading,
                  onPressed: () => LaunchHelpers.openResume(resumeProvider),
                ),
              ),
              Semantics(
                button: true,
                label: 'Explore Projects section',
                child: PrimaryButton(
                  label: 'Explore Projects',
                  variant: PrimaryButtonVariant.outlined,
                  icon: Icons.arrow_downward_rounded,
                  onPressed: () => navProvider.scrollTo('Projects'),
                ),
              ),
              Semantics(
                button: true,
                label: 'Open LinkedIn profile',
                child: PrimaryButton(
                  label: 'LinkedIn',
                  variant: PrimaryButtonVariant.outlined,
                  icon: Icons.open_in_new_rounded,
                  onPressed: () =>
                      LaunchHelpers.openExternalUrl(PortfolioData.linkedInUrl),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _AvailabilityBadge extends StatefulWidget {
  @override
  State<_AvailabilityBadge> createState() => _AvailabilityBadgeState();
}

class _AvailabilityBadgeState extends State<_AvailabilityBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse;
  bool _running = false;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final disableLoop = shouldReduceMotion(context) || isWidgetTestBinding();
    if (disableLoop) {
      if (_running) {
        _pulse.stop();
        _running = false;
      }
    } else if (!_running) {
      _running = true;
      _pulse.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.primaryAccentSoft,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: AppColors.primaryAccent.withValues(alpha: 0.45),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedBuilder(
            animation: _pulse,
            builder: (context, _) {
              final glowOpacity = 0.35 + (_pulse.value * 0.45);
              return Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: AppColors.primaryAccentHover,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primaryAccent.withValues(alpha: glowOpacity),
                      blurRadius: 8,
                      spreadRadius: 1,
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(width: 10),
          Flexible(
            child: Text(
              'Available for Senior Flutter & Mobile Architecture Roles',
              style: AppTypography.labelLarge.copyWith(
                fontSize: 13,
                color: AppColors.primaryAccentHover,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BlinkingCursor extends StatefulWidget {
  const _BlinkingCursor();

  @override
  State<_BlinkingCursor> createState() => _BlinkingCursorState();
}

class _BlinkingCursorState extends State<_BlinkingCursor>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _running = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final disableLoop = shouldReduceMotion(context) || isWidgetTestBinding();
    if (disableLoop) {
      if (_running) {
        _controller.stop();
        _running = false;
      }
      _controller.value = 1.0;
    } else if (!_running) {
      _running = true;
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _controller,
      child: Container(
        width: 2.5,
        height: 24,
        decoration: BoxDecoration(
          color: AppColors.primaryAccentHover,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.value,
    required this.label,
    required this.icon,
  });

  final String value;
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return HoverCard(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      borderRadius: 16,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 140, maxWidth: 190),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AnimatedCounter(
                  value: value,
                  style: AppTypography.headlineMedium.copyWith(
                    color: AppColors.primaryAccentHover,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.primaryAccentSoft,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    icon,
                    size: 16,
                    color: AppColors.primaryAccentHover,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: AppTypography.labelSmall.copyWith(
                color: AppColors.secondaryText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

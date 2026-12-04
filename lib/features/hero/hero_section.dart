import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_breakpoints.dart';
import '../../core/constants/portfolio_data.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/utils/animation_helpers.dart';
import '../../core/utils/launch_helpers.dart';
import '../../core/widgets/animated_counter.dart';
import '../../core/widgets/responsive_layout.dart';
import '../../providers/navigation_provider.dart';
import '../../providers/resume_provider.dart';
import 'hero_tech_visual.dart';

/// Futuristic split hero section matching the reference dashboard design:
/// left introduction, highlighted name, 3 glass stat cards, 3 action pills;
/// right 3D developer workspace illustration.
class HeroSection extends StatefulWidget {
  const HeroSection({super.key});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with SingleTickerProviderStateMixin {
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
    if (shouldReduceMotion(context)) {
      _entranceController.value = 1.0;
    } else if (!_entranceController.isCompleted &&
        !_entranceController.isAnimating) {
      _entranceController.forward();
    }
  }

  @override
  void dispose() {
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
              top: isDesktop ? 44 : 28,
              bottom: isDesktop ? 28 : 22,
            ),
            child: ContentContainer(
              child: isDesktop
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          flex: 6,
                          child: _HeroContent(entrance: _entranceController),
                        ),
                        const SizedBox(width: 28),
                        Expanded(
                          flex: 6,
                          child: _StaggeredItem(
                            controller: _entranceController,
                            start: 0.2,
                            end: 0.9,
                            child: const Center(child: HeroTechVisual()),
                          ),
                        ),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _HeroContent(entrance: _entranceController),
                        const SizedBox(height: 28),
                        _StaggeredItem(
                          controller: _entranceController,
                          start: 0.2,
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
            offset: Offset(0, (1 - curve.value) * 16),
            child: inner,
          ),
        );
      },
      child: child,
    );
  }
}

class _HeroContent extends StatelessWidget {
  const _HeroContent({required this.entrance});

  final Animation<double> entrance;

  static const List<IconData> _metricIcons = [
    Icons.emoji_events_outlined,
    Icons.laptop_mac_rounded,
    Icons.rocket_launch_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    final navProvider = context.read<NavigationProvider>();
    final resumeProvider = context.watch<ResumeProvider>();
    final isMobile = context.isMobile;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _StaggeredItem(
          controller: entrance,
          start: 0.0,
          end: 0.45,
          child: const _GreetingBadge(),
        ),
        const SizedBox(height: 18),
        _StaggeredItem(
          controller: entrance,
          start: 0.1,
          end: 0.6,
          child: _HeroNameHeading(isMobile: isMobile),
        ),
        const SizedBox(height: 10),
        _StaggeredItem(
          controller: entrance,
          start: 0.2,
          end: 0.7,
          child: RichText(
            text: TextSpan(
              style: isMobile
                  ? AppTypography.titleLarge.copyWith(fontSize: 22)
                  : AppTypography.headlineMedium.copyWith(fontSize: 30),
              children: const [
                TextSpan(
                  text: 'Senior ',
                  style: TextStyle(color: AppColors.primaryText),
                ),
                TextSpan(
                  text: 'Flutter',
                  style: TextStyle(color: AppColors.cyanAccent),
                ),
                TextSpan(
                  text: ' Developer',
                  style: TextStyle(color: AppColors.primaryText),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        _StaggeredItem(
          controller: entrance,
          start: 0.3,
          end: 0.8,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 530),
            child: Text(
              '7+ Years of Experience in Building Scalable, High-Performance Android, iOS & Web Applications with Flutter.',
              style: AppTypography.bodyLarge.copyWith(
                color: AppColors.primaryText.withValues(alpha: 0.84),
              ),
            ),
          ),
        ),
        const SizedBox(height: 26),
        _StaggeredItem(
          controller: entrance,
          start: 0.4,
          end: 0.9,
          child: Wrap(
            spacing: 14,
            runSpacing: 14,
            children: [
              for (var i = 0; i < PortfolioData.heroMetrics.length; i++)
                _GlassStatCard(
                  value: PortfolioData.heroMetrics[i].value,
                  label: PortfolioData.heroMetrics[i].label,
                  icon: _metricIcons[i % _metricIcons.length],
                ),
            ],
          ),
        ),
        const SizedBox(height: 28),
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
                child: _HeroActionButton(
                  label: 'Download Resume',
                  leadingIcon: Icons.download_rounded,
                  trailingIcon: Icons.arrow_forward_rounded,
                  isPrimary: true,
                  isLoading: resumeProvider.isLoading,
                  onPressed: () => LaunchHelpers.openResume(resumeProvider),
                ),
              ),
              Semantics(
                button: true,
                label: 'Explore Projects section',
                child: _HeroActionButton(
                  label: 'Explore Projects',
                  leadingIcon: Icons.keyboard_arrow_down_rounded,
                  onPressed: () => navProvider.scrollTo('Projects'),
                ),
              ),
              Semantics(
                button: true,
                label: 'Open LinkedIn profile',
                child: _HeroActionButton(
                  label: 'LinkedIn',
                  leadingIcon: Icons.open_in_new_rounded,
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

class _GreetingBadge extends StatelessWidget {
  const _GreetingBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.cardBackground.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: AppColors.primaryAccent.withValues(alpha: 0.45),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryAccent.withValues(alpha: 0.16),
            blurRadius: 14,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.monitor_heart_outlined,
            size: 16,
            color: AppColors.cyanAccent,
          ),
          const SizedBox(width: 8),
          Text(
            'Hi there! 👋',
            style: AppTypography.labelLarge.copyWith(
              fontSize: 13.5,
              color: AppColors.primaryText,
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroNameHeading extends StatelessWidget {
  const _HeroNameHeading({required this.isMobile});

  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    final baseStyle = isMobile
        ? AppTypography.displayMedium.copyWith(
            fontSize: 38,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.6,
          )
        : AppTypography.displayLarge.copyWith(
            fontSize: 56,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.9,
          );

    final trivediPaint = Paint()
      ..shader = const LinearGradient(
        colors: [AppColors.primaryAccentHover, AppColors.cyanAccent],
      ).createShader(Rect.fromLTWH(0, 0, isMobile ? 160 : 240, 60));

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Text.rich(
          TextSpan(
            style: baseStyle,
            children: [
              const TextSpan(
                text: 'Pradeep ',
                style: TextStyle(color: AppColors.primaryText),
              ),
              TextSpan(
                text: 'Trivedi',
                style: TextStyle(foreground: trivediPaint),
              ),
            ],
          ),
        ),
        Positioned(
          right: 2,
          bottom: -4,
          child: CustomPaint(
            size: Size(isMobile ? 118 : 176, 6),
            painter: _NameUnderlinePainter(),
          ),
        ),
      ],
    );
  }
}

class _NameUnderlinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = const LinearGradient(
        colors: [AppColors.primaryAccent, AppColors.cyanAccent],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.2
      ..strokeCap = StrokeCap.round;

    final path = Path()
      ..moveTo(0, size.height * 0.75)
      ..quadraticBezierTo(
        size.width * 0.5,
        0,
        size.width,
        size.height * 0.65,
      );
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _GlassStatCard extends StatefulWidget {
  const _GlassStatCard({
    required this.value,
    required this.label,
    required this.icon,
  });

  final String value;
  final String label;
  final IconData icon;

  @override
  State<_GlassStatCard> createState() => _GlassStatCardState();
}

class _GlassStatCardState extends State<_GlassStatCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = shouldReduceMotion(context);

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: reduceMotion
            ? Duration.zero
            : const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(
          0,
          (_hovered && !reduceMotion) ? -3.0 : 0.0,
          0,
        ),
        constraints: const BoxConstraints(minWidth: 162, maxWidth: 196),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: _hovered
                ? [
                    AppColors.surfaceElevated,
                    AppColors.primaryAccent.withValues(alpha: 0.18),
                  ]
                : [
                    AppColors.cardBackground.withValues(alpha: 0.92),
                    AppColors.surfaceElevated.withValues(alpha: 0.72),
                  ],
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _hovered
                ? AppColors.cyanAccent.withValues(alpha: 0.75)
                : AppColors.primaryAccent.withValues(alpha: 0.38),
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryAccent.withValues(
                alpha: _hovered ? 0.24 : 0.10,
              ),
              blurRadius: _hovered ? 22 : 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: AppColors.primaryAccentSoft,
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.cyanAccent.withValues(alpha: 0.45),
                ),
              ),
              child: Icon(
                widget.icon,
                size: 18,
                color: AppColors.cyanAccent,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedCounter(
                    value: widget.value,
                    style: AppTypography.titleLarge.copyWith(
                      fontSize: 22,
                      color: AppColors.primaryText,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    widget.label,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.labelSmall.copyWith(
                      fontSize: 11.5,
                      height: 1.25,
                      color: AppColors.secondaryText,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroActionButton extends StatefulWidget {
  const _HeroActionButton({
    required this.label,
    required this.leadingIcon,
    required this.onPressed,
    this.trailingIcon,
    this.isPrimary = false,
    this.isLoading = false,
  });

  final String label;
  final IconData leadingIcon;
  final IconData? trailingIcon;
  final VoidCallback onPressed;
  final bool isPrimary;
  final bool isLoading;

  @override
  State<_HeroActionButton> createState() => _HeroActionButtonState();
}

class _HeroActionButtonState extends State<_HeroActionButton> {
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
          scale: (_hovered && !reduceMotion) ? 1.025 : 1.0,
          duration: reduceMotion
              ? Duration.zero
              : const Duration(milliseconds: 160),
          child: AnimatedContainer(
            duration: reduceMotion
                ? Duration.zero
                : const Duration(milliseconds: 180),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
            decoration: BoxDecoration(
              gradient: widget.isPrimary
                  ? LinearGradient(
                      colors: _hovered
                          ? [AppColors.primaryAccentHover, AppColors.cyanAccent]
                          : [AppColors.primaryAccent, const Color(0xFF0EA5E9)],
                    )
                  : null,
              color: widget.isPrimary
                  ? null
                  : (_hovered
                      ? AppColors.surfaceElevated
                      : AppColors.cardBackground.withValues(alpha: 0.85)),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(
                color: widget.isPrimary
                    ? AppColors.cyanAccent.withValues(alpha: 0.6)
                    : (_hovered
                        ? AppColors.cyanAccent.withValues(alpha: 0.7)
                        : AppColors.primaryAccent.withValues(alpha: 0.35)),
              ),
              boxShadow: [
                if (widget.isPrimary || _hovered)
                  BoxShadow(
                    color: AppColors.primaryAccent.withValues(
                      alpha: widget.isPrimary
                          ? (_hovered ? 0.48 : 0.30)
                          : 0.22,
                    ),
                    blurRadius: _hovered ? 22 : 14,
                    offset: const Offset(0, 4),
                  ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (widget.isLoading)
                  const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.primaryText,
                    ),
                  )
                else
                  Icon(
                    widget.leadingIcon,
                    size: 17,
                    color: AppColors.primaryText,
                  ),
                const SizedBox(width: 8),
                Text(widget.label, style: AppTypography.labelLarge),
                if (widget.trailingIcon != null) ...[
                  const SizedBox(width: 8),
                  Icon(
                    widget.trailingIcon,
                    size: 17,
                    color: AppColors.primaryText,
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

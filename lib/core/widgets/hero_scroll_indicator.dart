import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import '../utils/animation_helpers.dart';
import 'responsive_layout.dart';

/// Animated mouse scroll indicator with flanking blue lines matching the reference design.
class HeroScrollIndicator extends StatefulWidget {
  const HeroScrollIndicator({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  State<HeroScrollIndicator> createState() => _HeroScrollIndicatorState();
}

class _HeroScrollIndicatorState extends State<HeroScrollIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _running = false;
  bool _hovered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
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
    final reduceMotion = shouldReduceMotion(context);

    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 24),
      child: ContentContainer(
        child: Semantics(
          button: true,
          label: 'Scroll down to About section',
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            onEnter: (_) => setState(() => _hovered = true),
            onExit: (_) => setState(() => _hovered = false),
            child: GestureDetector(
              onTap: widget.onTap,
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 1,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.transparent,
                            AppColors.primaryAccent.withValues(alpha: 0.45),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 24,
                          height: 38,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(
                              color: _hovered
                                  ? AppColors.cyanAccent
                                  : AppColors.primaryAccentHover
                                      .withValues(alpha: 0.8),
                              width: 1.6,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primaryAccent
                                    .withValues(alpha: 0.3),
                                blurRadius: 12,
                              ),
                            ],
                          ),
                          child: Align(
                            alignment: Alignment.topCenter,
                            child: AnimatedBuilder(
                              animation: _controller,
                              builder: (context, child) {
                                final offsetY = reduceMotion
                                    ? 7.0
                                    : 6.0 + (_controller.value * 9.0);
                                return Padding(
                                  padding: EdgeInsets.only(top: offsetY),
                                  child: child,
                                );
                              },
                              child: Container(
                                width: 4,
                                height: 7,
                                decoration: BoxDecoration(
                                  color: AppColors.cyanAccent,
                                  borderRadius: BorderRadius.circular(999),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Scroll Down',
                          style: AppTypography.labelSmall.copyWith(
                            color: _hovered
                                ? AppColors.primaryText
                                : AppColors.secondaryText,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 1,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppColors.primaryAccent.withValues(alpha: 0.45),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/animation_helpers.dart';

/// Displays the dedicated 3D developer workspace illustration asset
/// with circular blue ambient lighting and smooth floating animation.
class HeroTechVisual extends StatefulWidget {
  const HeroTechVisual({super.key});

  @override
  State<HeroTechVisual> createState() => _HeroTechVisualState();
}

class _HeroTechVisualState extends State<HeroTechVisual>
    with SingleTickerProviderStateMixin {
  late final AnimationController _floatController;
  bool _running = false;
  bool _hovered = false;

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final disableLoop = shouldReduceMotion(context) || isWidgetTestBinding();
    if (disableLoop) {
      if (_running) {
        _floatController.stop();
        _running = false;
      }
    } else if (!_running) {
      _running = true;
      _floatController.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = shouldReduceMotion(context);

    return Semantics(
      image: true,
      label:
          'Developer sitting at desk with coding monitor, Flutter logo, and floating UI cards',
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 580),
        child: AspectRatio(
          aspectRatio: 16 / 9,
          child: MouseRegion(
            onEnter: (_) => setState(() => _hovered = true),
            onExit: (_) => setState(() => _hovered = false),
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Circular futuristic blue ambient glow behind workspace
                AnimatedContainer(
                  duration: reduceMotion
                      ? Duration.zero
                      : const Duration(milliseconds: 240),
                  width: 380,
                  height: 300,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        AppColors.primaryAccent.withValues(
                          alpha: _hovered ? 0.34 : 0.24,
                        ),
                        AppColors.cyanAccent.withValues(
                          alpha: _hovered ? 0.14 : 0.08,
                        ),
                        Colors.transparent,
                      ],
                      stops: const [0.0, 0.52, 1.0],
                    ),
                  ),
                ),
                AnimatedBuilder(
                  animation: _floatController,
                  builder: (context, child) {
                    final dy = reduceMotion
                        ? 0.0
                        : (_floatController.value - 0.5) * 10.0;
                    return Transform.translate(
                      offset: Offset(0, dy),
                      child: child,
                    );
                  },
                  child: AnimatedScale(
                    scale: (_hovered && !reduceMotion) ? 1.02 : 1.0,
                    duration: reduceMotion
                        ? Duration.zero
                        : const Duration(milliseconds: 220),
                    curve: Curves.easeOutCubic,
                    child: Image.asset(
                      'assets/images/hero_workspace.png',
                      fit: BoxFit.contain,
                      filterQuality: FilterQuality.high,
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

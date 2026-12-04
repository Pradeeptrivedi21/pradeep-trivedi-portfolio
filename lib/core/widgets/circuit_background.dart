import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../utils/animation_helpers.dart';

/// Renders a deep-navy/black futuristic canvas with subtle curved blue/cyan
/// lighting arcs, edge dot-matrix accents, and gentle animated signal pulses.
class CircuitBackground extends StatefulWidget {
  const CircuitBackground({super.key, required this.child});

  final Widget child;

  @override
  State<CircuitBackground> createState() => _CircuitBackgroundState();
}

class _CircuitBackgroundState extends State<CircuitBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;
  bool _loopRunning = false;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final disableLoop = shouldReduceMotion(context) || isWidgetTestBinding();
    if (disableLoop) {
      if (_loopRunning) {
        _pulseController.stop();
        _loopRunning = false;
      }
    } else if (!_loopRunning) {
      _loopRunning = true;
      _pulseController.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.background,
            AppColors.backgroundDeep,
            AppColors.background,
          ],
        ),
      ),
      child: AnimatedBuilder(
        animation: _pulseController,
        builder: (context, child) {
          return CustomPaint(
            painter: _FuturisticLightingPainter(progress: _pulseController.value),
            child: child,
          );
        },
        child: widget.child,
      ),
    );
  }
}

class _FuturisticLightingPainter extends CustomPainter {
  const _FuturisticLightingPainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final shift = (progress - 0.5) * 24.0;

    // Top-right hero ambient electric/cyan blue glow
    final heroGlow = Paint()
      ..shader = RadialGradient(
        center: const Alignment(0.55, -0.78),
        radius: 0.95,
        colors: [
          AppColors.primaryAccent.withValues(alpha: 0.22),
          AppColors.cyanAccent.withValues(alpha: 0.06),
          Colors.transparent,
        ],
        stops: const [0.0, 0.42, 1.0],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), heroGlow);

    // Top-left subtle blue corner rim glow
    final leftGlow = Paint()
      ..shader = RadialGradient(
        center: Alignment(-0.92, -0.88 + (shift * 0.001)),
        radius: 0.55,
        colors: [
          AppColors.primaryAccent.withValues(alpha: 0.16),
          Colors.transparent,
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), leftGlow);

    // Subtle curved blue neon arc in upper viewport
    final arcPaint = Paint()
      ..shader = LinearGradient(
        colors: [
          Colors.transparent,
          AppColors.primaryAccentHover.withValues(alpha: 0.22),
          AppColors.cyanAccent.withValues(alpha: 0.18),
          Colors.transparent,
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, 640))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;

    final arcPath = Path()
      ..moveTo(size.width * 0.15, 110 + shift * 0.4)
      ..quadraticBezierTo(
        size.width * 0.55,
        28 + shift * 0.2,
        size.width * 0.95,
        240 - shift * 0.3,
      );
    canvas.drawPath(arcPath, arcPaint);

    // Subtle edge dot-matrix grid on left & right margins (matching reference)
    final dotPaint = Paint()
      ..color = AppColors.cyanAccent.withValues(alpha: 0.16)
      ..style = PaintingStyle.fill;

    const double dotGap = 16.0;
    for (var row = 0; row < 12; row++) {
      for (var col = 0; col < 4; col++) {
        final y = 130.0 + row * dotGap;
        if (y < size.height) {
          canvas.drawCircle(Offset(18.0 + col * dotGap, y), 1.3, dotPaint);
          if (size.width > 600) {
            canvas.drawCircle(
              Offset(size.width - 18.0 - col * dotGap, y),
              1.3,
              dotPaint,
            );
          }
        }
      }
    }

    // Subtle orthogonal technical grid lines
    final gridPaint = Paint()
      ..color = AppColors.border.withValues(alpha: 0.16)
      ..strokeWidth = 0.7;
    const double step = 110.0;
    for (double x = 0; x <= size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y <= size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _FuturisticLightingPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

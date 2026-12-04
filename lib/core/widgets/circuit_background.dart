import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../utils/animation_helpers.dart';

/// Renders a deep-black (#050505) canvas with a subtle, deterministic
/// circuit-board pattern, top ambient Electric Blue glow, and gentle animated
/// signal pulses (disabled automatically under reduced motion or widget tests).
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
      duration: const Duration(seconds: 7),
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
      _pulseController.repeat();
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
      decoration: const BoxDecoration(color: AppColors.background),
      child: AnimatedBuilder(
        animation: _pulseController,
        builder: (context, child) {
          return CustomPaint(
            painter: _CircuitPainter(progress: _pulseController.value),
            child: child,
          );
        },
        child: widget.child,
      ),
    );
  }
}

class _CircuitPainter extends CustomPainter {
  const _CircuitPainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    // Subtle top radial Electric Blue ambient atmosphere
    final topGlow = Paint()
      ..shader = RadialGradient(
        center: const Alignment(0.15, -0.88),
        radius: 1.05,
        colors: [
          AppColors.primaryAccent.withValues(alpha: 0.11),
          AppColors.primaryAccent.withValues(alpha: 0.03),
          Colors.transparent,
        ],
        stops: const [0.0, 0.45, 1.0],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), topGlow);

    final gridPaint = Paint()
      ..color = AppColors.border.withValues(alpha: 0.25)
      ..strokeWidth = 0.8
      ..style = PaintingStyle.stroke;

    final tracePaint = Paint()
      ..color = AppColors.border.withValues(alpha: 0.42)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    final nodePaint = Paint()
      ..color = AppColors.primaryAccent.withValues(alpha: 0.24)
      ..style = PaintingStyle.fill;

    final ringPaint = Paint()
      ..color = AppColors.primaryAccent.withValues(alpha: 0.16)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    const double step = 96.0;

    // Subtle orthogonal technical grid
    for (double x = 0; x <= size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y <= size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    // Deterministic circuit traces and nodes at staggered intersections
    int rowIndex = 0;
    for (double y = step; y < size.height; y += step * 2) {
      int colIndex = 0;
      for (double x = step; x < size.width; x += step * 2) {
        final offsetX = ((rowIndex + colIndex) % 2 == 0) ? 0.0 : step * 0.5;
        final start = Offset(x + offsetX, y);
        final elbow = Offset(start.dx + 32, start.dy);
        final end = Offset(
          elbow.dx + 16,
          elbow.dy + ((colIndex % 2 == 0) ? 24 : -24),
        );

        final path = Path()
          ..moveTo(start.dx, start.dy)
          ..lineTo(elbow.dx, elbow.dy)
          ..lineTo(end.dx, end.dy);
        canvas.drawPath(path, tracePaint);

        canvas.drawCircle(start, 2.2, nodePaint);
        canvas.drawCircle(end, 3.0, ringPaint);

        // Subtle traveling blue signal pulse on every 3rd trace
        if (progress > 0 && (rowIndex + colIndex) % 3 == 0) {
          final localT = (progress + (rowIndex * 0.17 + colIndex * 0.23)) % 1.0;
          final pulsePos = localT < 0.65
              ? Offset.lerp(start, elbow, localT / 0.65)!
              : Offset.lerp(elbow, end, (localT - 0.65) / 0.35)!;
          canvas.drawCircle(
            pulsePos,
            2.4,
            Paint()
              ..color = AppColors.primaryAccentHover.withValues(alpha: 0.45),
          );
        }
        colIndex++;
      }
      rowIndex++;
    }
  }

  @override
  bool shouldRepaint(covariant _CircuitPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

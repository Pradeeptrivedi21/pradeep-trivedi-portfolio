import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Renders a deep-black (#050505) canvas with a subtle, deterministic
/// circuit-board / technical trace pattern underneath [child].
class CircuitBackground extends StatelessWidget {
  const CircuitBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(color: AppColors.background),
      child: CustomPaint(
        painter: _CircuitPainter(),
        child: child,
      ),
    );
  }
}

class _CircuitPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = AppColors.border.withValues(alpha: 0.28)
      ..strokeWidth = 0.8
      ..style = PaintingStyle.stroke;

    final tracePaint = Paint()
      ..color = AppColors.border.withValues(alpha: 0.45)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    final nodePaint = Paint()
      ..color = AppColors.primaryAccent.withValues(alpha: 0.22)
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
        final end = Offset(elbow.dx + 16, elbow.dy + ((colIndex % 2 == 0) ? 24 : -24));

        final path = Path()
          ..moveTo(start.dx, start.dy)
          ..lineTo(elbow.dx, elbow.dy)
          ..lineTo(end.dx, end.dy);
        canvas.drawPath(path, tracePaint);

        canvas.drawCircle(start, 2.2, nodePaint);
        canvas.drawCircle(end, 3.0, ringPaint);
        colIndex++;
      }
      rowIndex++;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

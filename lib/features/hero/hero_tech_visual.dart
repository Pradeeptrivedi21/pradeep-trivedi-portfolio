import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

/// Custom vector developer-at-desk illustration in blues and greys only.
class HeroTechVisual extends StatelessWidget {
  const HeroTechVisual({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      image: true,
      label: 'Developer at desk illustration',
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 460),
        child: AspectRatio(
          aspectRatio: 1.12,
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.border),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: CustomPaint(
                painter: _DeveloperDeskPainter(),
                size: Size.infinite,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DeveloperDeskPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Subtle radial electric-blue ambient glow
    final glowPaint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(0.0, -0.15),
        radius: 0.72,
        colors: [
          AppColors.primaryAccent.withValues(alpha: 0.16),
          AppColors.primaryAccent.withValues(alpha: 0.0),
        ],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h), glowPaint);

    // Subtle background grid
    final gridPaint = Paint()
      ..color = AppColors.border.withValues(alpha: 0.55)
      ..strokeWidth = 1;
    const step = 28.0;
    for (double x = step; x < w; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, h), gridPaint);
    }
    for (double y = step; y < h; y += step) {
      canvas.drawLine(Offset(0, y), Offset(w, y), gridPaint);
    }

    // Desk surface
    final deskY = h * 0.74;
    final deskPaint = Paint()..color = AppColors.surfaceElevated;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.08, deskY, w * 0.84, h * 0.055),
        const Radius.circular(6),
      ),
      deskPaint,
    );
    final deskBorder = Paint()
      ..color = AppColors.borderHover
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.08, deskY, w * 0.84, h * 0.055),
        const Radius.circular(6),
      ),
      deskBorder,
    );

    // Desk legs
    final legPaint = Paint()..color = AppColors.borderHover;
    canvas.drawRect(Rect.fromLTWH(w * 0.16, deskY + h * 0.055, w * 0.025, h * 0.16), legPaint);
    canvas.drawRect(Rect.fromLTWH(w * 0.815, deskY + h * 0.055, w * 0.025, h * 0.16), legPaint);

    // Main monitor stand & screen
    final monW = w * 0.44;
    final monH = h * 0.30;
    final monX = w * 0.30;
    final monY = deskY - monH - h * 0.06;

    // Stand neck & base
    canvas.drawRect(
      Rect.fromLTWH(monX + monW * 0.45, monY + monH, monW * 0.10, h * 0.06),
      Paint()..color = AppColors.borderHover,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(monX + monW * 0.30, deskY - h * 0.015, monW * 0.40, h * 0.015),
        const Radius.circular(3),
      ),
      Paint()..color = AppColors.mutedText,
    );

    // Monitor frame
    final monRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(monX, monY, monW, monH),
      const Radius.circular(10),
    );
    canvas.drawRRect(monRect, Paint()..color = AppColors.background);
    canvas.drawRRect(
      monRect,
      Paint()
        ..color = AppColors.primaryAccent.withValues(alpha: 0.75)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8,
    );

    // Code lines on monitor
    final codeBlue = Paint()
      ..color = AppColors.primaryAccentHover
      ..strokeWidth = 3.2
      ..strokeCap = StrokeCap.round;
    final codeGrey = Paint()
      ..color = AppColors.mutedText
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round;
    final codeLight = Paint()
      ..color = AppColors.secondaryText
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round;

    final padX = monX + monW * 0.08;
    var lineY = monY + monH * 0.18;
    final lineGap = monH * 0.13;

    canvas.drawLine(Offset(padX, lineY), Offset(padX + monW * 0.34, lineY), codeBlue);
    canvas.drawLine(Offset(padX + monW * 0.39, lineY), Offset(padX + monW * 0.62, lineY), codeGrey);
    lineY += lineGap;
    canvas.drawLine(Offset(padX + monW * 0.08, lineY), Offset(padX + monW * 0.48, lineY), codeLight);
    lineY += lineGap;
    canvas.drawLine(Offset(padX + monW * 0.08, lineY), Offset(padX + monW * 0.28, lineY), codeBlue);
    canvas.drawLine(Offset(padX + monW * 0.33, lineY), Offset(padX + monW * 0.68, lineY), codeGrey);
    lineY += lineGap;
    canvas.drawLine(Offset(padX + monW * 0.14, lineY), Offset(padX + monW * 0.56, lineY), codeLight);
    lineY += lineGap;
    canvas.drawLine(Offset(padX, lineY), Offset(padX + monW * 0.26, lineY), codeBlue);

    // Floating mobile device preview on right
    final phoneW = w * 0.13;
    final phoneH = h * 0.24;
    final phoneX = w * 0.78;
    final phoneY = deskY - phoneH - h * 0.02;
    final phoneRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(phoneX, phoneY, phoneW, phoneH),
      const Radius.circular(10),
    );
    canvas.drawRRect(phoneRect, Paint()..color = AppColors.background);
    canvas.drawRRect(
      phoneRect,
      Paint()
        ..color = AppColors.borderHover
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );
    // Mobile UI header bar & cards
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(phoneX + phoneW * 0.14, phoneY + phoneH * 0.14, phoneW * 0.72, phoneH * 0.18),
        const Radius.circular(4),
      ),
      Paint()..color = AppColors.primaryAccent.withValues(alpha: 0.7),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(phoneX + phoneW * 0.14, phoneY + phoneH * 0.40, phoneW * 0.72, phoneH * 0.18),
        const Radius.circular(4),
      ),
      Paint()..color = AppColors.surfaceElevated,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(phoneX + phoneW * 0.14, phoneY + phoneH * 0.65, phoneW * 0.72, phoneH * 0.18),
        const Radius.circular(4),
      ),
      Paint()..color = AppColors.surfaceElevated,
    );

    // Coffee mug on left of desk
    final mugX = w * 0.16;
    final mugH = h * 0.065;
    final mugW = w * 0.055;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(mugX, deskY - mugH, mugW, mugH),
        const Radius.circular(4),
      ),
      Paint()..color = AppColors.mutedText,
    );

    // Stylized developer silhouette seated on left-center
    final devCenterX = w * 0.27;
    // Head
    canvas.drawCircle(
      Offset(devCenterX, h * 0.42),
      w * 0.048,
      Paint()..color = AppColors.secondaryText,
    );
    // Torso / hoodie in electric blue
    final torsoPath = Path()
      ..moveTo(devCenterX - w * 0.085, deskY)
      ..quadraticBezierTo(devCenterX - w * 0.08, h * 0.49, devCenterX, h * 0.49)
      ..quadraticBezierTo(devCenterX + w * 0.085, h * 0.49, devCenterX + w * 0.11, deskY)
      ..close();
    canvas.drawPath(
      torsoPath,
      Paint()..color = AppColors.primaryAccent.withValues(alpha: 0.88),
    );

    // Laptop on desk in front of developer
    final laptopPath = Path()
      ..moveTo(w * 0.34, deskY)
      ..lineTo(w * 0.48, deskY)
      ..lineTo(w * 0.45, deskY - h * 0.09)
      ..lineTo(w * 0.32, deskY - h * 0.09)
      ..close();
    canvas.drawPath(laptopPath, Paint()..color = AppColors.borderHover);

    // Floating status badge top-left
    final badgeRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.10, h * 0.12, w * 0.24, h * 0.07),
      const Radius.circular(999),
    );
    canvas.drawRRect(badgeRect, Paint()..color = AppColors.primaryAccentSoft);
    canvas.drawRRect(
      badgeRect,
      Paint()
        ..color = AppColors.primaryAccent.withValues(alpha: 0.5)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
    canvas.drawCircle(
      Offset(w * 0.135, h * 0.155),
      4,
      Paint()..color = AppColors.primaryAccentHover,
    );
    canvas.drawLine(
      Offset(w * 0.16, h * 0.155),
      Offset(w * 0.30, h * 0.155),
      codeLight,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

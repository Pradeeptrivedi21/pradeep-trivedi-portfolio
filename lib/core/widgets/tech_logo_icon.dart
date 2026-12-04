import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Recognizable technology icons for the Tech Stack marquee, combining
/// crisp custom-painted brand marks with Material platform icons.
class TechLogoIcon extends StatelessWidget {
  const TechLogoIcon({
    super.key,
    required this.name,
    this.size = 24,
  });

  final String name;
  final double size;

  @override
  Widget build(BuildContext context) {
    return switch (name) {
      'Flutter' => CustomPaint(
          size: Size.square(size),
          painter: _FlutterLogoPainter(),
        ),
      'Dart' => CustomPaint(
          size: Size.square(size),
          painter: _DartLogoPainter(),
        ),
      'Firebase' => CustomPaint(
          size: Size.square(size),
          painter: _FirebaseLogoPainter(),
        ),
      'REST APIs' => Icon(
          Icons.cloud_sync_rounded,
          size: size,
          color: AppColors.cyanAccent,
        ),
      'Provider' => Icon(
          Icons.view_in_ar_rounded,
          size: size,
          color: AppColors.primaryAccentHover,
        ),
      'Riverpod' => Icon(
          Icons.hexagon_outlined,
          size: size,
          color: const Color(0xFF60A5FA),
        ),
      'GetX' => CustomPaint(
          size: Size.square(size),
          painter: _GetXLogoPainter(),
        ),
      'BLoC' => Icon(
          Icons.widgets_outlined,
          size: size,
          color: AppColors.cyanAccent,
        ),
      'Android' => Icon(
          Icons.android_rounded,
          size: size,
          color: const Color(0xFF34D399),
        ),
      'iOS' => Icon(
          Icons.apple_rounded,
          size: size,
          color: AppColors.primaryText,
        ),
      'Git' => Icon(
          Icons.account_tree_rounded,
          size: size,
          color: const Color(0xFFF97316),
        ),
      'GitHub' => CustomPaint(
          size: Size.square(size),
          painter: _GitHubLogoPainter(),
        ),
      _ => Icon(
          Icons.code_rounded,
          size: size,
          color: AppColors.primaryAccentHover,
        ),
    };
  }
}

class _FlutterLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final lightBlue = Paint()..color = const Color(0xFF54C5F8);
    final midBlue = Paint()..color = const Color(0xFF29B6F6);
    final deepBlue = Paint()..color = const Color(0xFF01579B);

    final topBeam = Path()
      ..moveTo(w * 0.58, h * 0.06)
      ..lineTo(w * 0.14, h * 0.50)
      ..lineTo(w * 0.28, h * 0.64)
      ..lineTo(w * 0.86, h * 0.06)
      ..close();
    canvas.drawPath(topBeam, lightBlue);

    final bottomUpper = Path()
      ..moveTo(w * 0.58, h * 0.46)
      ..lineTo(w * 0.35, h * 0.69)
      ..lineTo(w * 0.49, h * 0.83)
      ..lineTo(w * 0.86, h * 0.46)
      ..close();
    canvas.drawPath(bottomUpper, lightBlue);

    final bottomTip = Path()
      ..moveTo(w * 0.49, h * 0.83)
      ..lineTo(w * 0.61, h * 0.94)
      ..lineTo(w * 0.86, h * 0.94)
      ..lineTo(w * 0.61, h * 0.69)
      ..close();
    canvas.drawPath(bottomTip, deepBlue);

    final fold = Path()
      ..moveTo(w * 0.35, h * 0.69)
      ..lineTo(w * 0.49, h * 0.55)
      ..lineTo(w * 0.61, h * 0.69)
      ..lineTo(w * 0.49, h * 0.83)
      ..close();
    canvas.drawPath(fold, midBlue);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _DartLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final teal = Paint()..color = const Color(0xFF00D2B8);
    final blue = Paint()..color = const Color(0xFF0175C2);
    final deep = Paint()..color = const Color(0xFF13B9FD);

    final leftWing = Path()
      ..moveTo(w * 0.22, h * 0.26)
      ..lineTo(w * 0.68, h * 0.14)
      ..lineTo(w * 0.86, h * 0.32)
      ..lineTo(w * 0.86, h * 0.72)
      ..lineTo(w * 0.36, h * 0.72)
      ..close();
    canvas.drawPath(leftWing, blue);

    final topHighlight = Path()
      ..moveTo(w * 0.22, h * 0.26)
      ..lineTo(w * 0.68, h * 0.14)
      ..lineTo(w * 0.52, h * 0.48)
      ..close();
    canvas.drawPath(topHighlight, teal);

    final bottomSlice = Path()
      ..moveTo(w * 0.36, h * 0.72)
      ..lineTo(w * 0.78, h * 0.72)
      ..lineTo(w * 0.64, h * 0.88)
      ..lineTo(w * 0.24, h * 0.62)
      ..close();
    canvas.drawPath(bottomSlice, deep);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _FirebaseLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final amber = Paint()..color = const Color(0xFFFFCA28);
    final orange = Paint()..color = const Color(0xFFF57C00);

    final baseFlame = Path()
      ..moveTo(w * 0.22, h * 0.74)
      ..lineTo(w * 0.34, h * 0.14)
      ..lineTo(w * 0.52, h * 0.42)
      ..lineTo(w * 0.68, h * 0.24)
      ..lineTo(w * 0.80, h * 0.74)
      ..lineTo(w * 0.50, h * 0.92)
      ..close();
    canvas.drawPath(baseFlame, amber);

    final innerFlame = Path()
      ..moveTo(w * 0.22, h * 0.74)
      ..lineTo(w * 0.56, h * 0.40)
      ..lineTo(w * 0.80, h * 0.74)
      ..lineTo(w * 0.50, h * 0.92)
      ..close();
    canvas.drawPath(innerFlame, orange);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _GetXLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final p1 = Paint()
      ..color = AppColors.cyanAccent
      ..strokeWidth = w * 0.14
      ..strokeCap = StrokeCap.round;
    final p2 = Paint()
      ..color = AppColors.primaryAccentHover
      ..strokeWidth = w * 0.14
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(w * 0.22, h * 0.22), Offset(w * 0.78, h * 0.78), p1);
    canvas.drawLine(Offset(w * 0.78, h * 0.22), Offset(w * 0.22, h * 0.78), p2);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _GitHubLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final white = Paint()..color = AppColors.primaryText;
    final dark = Paint()..color = AppColors.cardBackground;

    canvas.drawCircle(Offset(w * 0.5, h * 0.5), w * 0.42, white);
    // Stylized octocat silhouette cutout at bottom
    final cutout = Path()
      ..moveTo(w * 0.34, h * 0.86)
      ..quadraticBezierTo(w * 0.34, h * 0.62, w * 0.50, h * 0.62)
      ..quadraticBezierTo(w * 0.66, h * 0.62, w * 0.66, h * 0.86)
      ..close();
    canvas.drawPath(cutout, dark);
    // Ears
    final leftEar = Path()
      ..moveTo(w * 0.30, h * 0.34)
      ..lineTo(w * 0.34, h * 0.20)
      ..lineTo(w * 0.42, h * 0.28)
      ..close();
    final rightEar = Path()
      ..moveTo(w * 0.70, h * 0.34)
      ..lineTo(w * 0.66, h * 0.20)
      ..lineTo(w * 0.58, h * 0.28)
      ..close();
    canvas.drawPath(leftEar, white);
    canvas.drawPath(rightEar, white);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

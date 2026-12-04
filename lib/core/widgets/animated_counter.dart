import 'package:flutter/material.dart';
import '../utils/animation_helpers.dart';

/// Animates numeric prefixes like `'7+'`, `'6+'`, or `'12+'` from 0 on first build.
class AnimatedCounter extends StatelessWidget {
  const AnimatedCounter({
    super.key,
    required this.value,
    required this.style,
    this.duration = const Duration(milliseconds: 900),
  });

  final String value;
  final TextStyle style;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    final match = RegExp(r'^(\d+)(.*)$').firstMatch(value.trim());
    if (match == null || shouldReduceMotion(context)) {
      return Text(value, style: style);
    }

    final target = int.tryParse(match.group(1) ?? '') ?? 0;
    final suffix = match.group(2) ?? '';

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: target.toDouble()),
      duration: duration,
      curve: Curves.easeOutCubic,
      builder: (context, current, _) {
        return Text('${current.round()}$suffix', style: style);
      },
    );
  }
}

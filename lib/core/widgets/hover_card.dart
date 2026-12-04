import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../utils/animation_helpers.dart';

/// Reusable dark-glass card with Electric Blue hover border, subtle glow, and lift.
class HoverCard extends StatefulWidget {
  const HoverCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(22),
    this.borderRadius = 16.0,
    this.isHighlighted = false,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final bool isHighlighted;
  final VoidCallback? onTap;

  @override
  State<HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<HoverCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = shouldReduceMotion(context);
    final active = _hovered || widget.isHighlighted;
    final duration =
        reduceMotion ? Duration.zero : const Duration(milliseconds: 200);

    final borderColor = _hovered
        ? AppColors.primaryAccent.withValues(alpha: 0.72)
        : (widget.isHighlighted
            ? AppColors.primaryAccent.withValues(alpha: 0.45)
            : AppColors.border);

    return MouseRegion(
      cursor: widget.onTap != null
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: duration,
          curve: Curves.easeOutCubic,
          transform: Matrix4.translationValues(
            0,
            (_hovered && !reduceMotion) ? -3.0 : 0.0,
            0,
          ),
          padding: widget.padding,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: _hovered
                  ? [AppColors.surfaceElevated, AppColors.cardBackground]
                  : [AppColors.cardBackground, AppColors.cardBackground],
            ),
            borderRadius: BorderRadius.circular(widget.borderRadius),
            border: Border.all(color: borderColor),
            boxShadow: active
                ? [
                    BoxShadow(
                      color: AppColors.primaryAccent.withValues(
                        alpha: _hovered ? 0.16 : 0.08,
                      ),
                      blurRadius: _hovered ? 24 : 16,
                      offset: const Offset(0, 8),
                    ),
                  ]
                : const [],
          ),
          child: widget.child,
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import '../utils/animation_helpers.dart';

enum PrimaryButtonVariant { filled, outlined }

/// Reusable portfolio CTA button supporting filled/outlined styles,
/// hover transitions, and inline loading indicator.
class PrimaryButton extends StatefulWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = PrimaryButtonVariant.filled,
    this.icon,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final PrimaryButtonVariant variant;
  final IconData? icon;
  final bool isLoading;

  @override
  State<PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<PrimaryButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onPressed != null && !widget.isLoading;
    final isFilled = widget.variant == PrimaryButtonVariant.filled;
    final reduceMotion = shouldReduceMotion(context);

    final bgColor = isFilled
        ? (_hovered ? AppColors.primaryAccentHover : AppColors.primaryAccent)
        : (_hovered ? AppColors.primaryAccentSoft : Colors.transparent);

    final borderColor = isFilled
        ? Colors.transparent
        : (_hovered ? AppColors.primaryAccent : AppColors.borderHover);

    return MouseRegion(
      cursor: enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: enabled ? widget.onPressed : null,
        child: AnimatedScale(
          scale: (_hovered && enabled && !reduceMotion) ? 1.02 : 1.0,
          duration: reduceMotion
              ? Duration.zero
              : const Duration(milliseconds: 160),
          curve: Curves.easeOutCubic,
          child: AnimatedOpacity(
            duration: reduceMotion
                ? Duration.zero
                : const Duration(milliseconds: 160),
            opacity: enabled || widget.isLoading ? 1.0 : 0.55,
            child: AnimatedContainer(
              duration: reduceMotion
                  ? Duration.zero
                  : const Duration(milliseconds: 180),
              curve: Curves.easeOut,
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 13),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: borderColor),
                boxShadow: (_hovered && enabled)
                    ? [
                        BoxShadow(
                          color: AppColors.primaryAccent.withValues(
                            alpha: isFilled ? 0.38 : 0.18,
                          ),
                          blurRadius: isFilled ? 20 : 14,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : (isFilled && enabled
                        ? [
                            BoxShadow(
                              color: AppColors.primaryAccent.withValues(alpha: 0.2),
                              blurRadius: 12,
                              offset: const Offset(0, 3),
                            ),
                          ]
                        : const []),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (widget.isLoading) ...[
                    const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.primaryText,
                      ),
                    ),
                    const SizedBox(width: 10),
                  ] else if (widget.icon != null) ...[
                    Icon(widget.icon, size: 18, color: AppColors.primaryText),
                    const SizedBox(width: 8),
                  ],
                  Flexible(
                    child: Text(
                      widget.label,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.labelLarge,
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

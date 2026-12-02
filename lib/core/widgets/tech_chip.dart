import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

/// Small rounded technology badge used in skill groups and project cards.
class TechChip extends StatelessWidget {
  const TechChip({
    super.key,
    required this.label,
    this.highlighted = false,
  });

  final String label;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: highlighted
            ? AppColors.primaryAccentSoft
            : AppColors.background,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: highlighted
              ? AppColors.primaryAccent.withValues(alpha: 0.45)
              : AppColors.border,
        ),
      ),
      child: Text(
        label,
        style: AppTypography.labelSmall.copyWith(
          color: highlighted
              ? AppColors.primaryText
              : AppColors.secondaryText,
        ),
      ),
    );
  }
}

/// Rounded category filter pill with active Electric Blue (#2563EB) state.
class FilterPill extends StatefulWidget {
  const FilterPill({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  State<FilterPill> createState() => _FilterPillState();
}

class _FilterPillState extends State<FilterPill> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final active = widget.isSelected;
    final borderColor = active
        ? AppColors.primaryAccent
        : (_hovered ? AppColors.borderHover : AppColors.border);
    final backgroundColor = active
        ? AppColors.primaryAccent
        : (_hovered ? AppColors.surfaceElevated : AppColors.cardBackground);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: borderColor),
          ),
          child: Text(
            widget.label,
            style: AppTypography.labelLarge.copyWith(
              fontSize: 13.5,
              color: active ? AppColors.primaryText : AppColors.secondaryText,
            ),
          ),
        ),
      ),
    );
  }
}

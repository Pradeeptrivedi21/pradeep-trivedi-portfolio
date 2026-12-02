import 'package:flutter/material.dart';
import '../constants/app_breakpoints.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

/// Centered section heading matching the portfolio's editorial hierarchy.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.eyebrow,
  });

  final String title;
  final String? subtitle;
  final String? eyebrow;

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (eyebrow != null) ...[
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.primaryAccentSoft,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(
                color: AppColors.primaryAccent.withValues(alpha: 0.35),
              ),
            ),
            child: Text(
              eyebrow!.toUpperCase(),
              style: AppTypography.labelSmall.copyWith(
                color: AppColors.primaryAccentHover,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.1,
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
        Text(
          title,
          textAlign: TextAlign.center,
          style: isMobile
              ? AppTypography.headlineMedium
              : AppTypography.displayMedium,
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Text(
              subtitle!,
              textAlign: TextAlign.center,
              style: AppTypography.bodyLarge,
            ),
          ),
        ],
        const SizedBox(height: 18),
        Container(
          width: 48,
          height: 3,
          decoration: BoxDecoration(
            color: AppColors.primaryAccent,
            borderRadius: BorderRadius.circular(999),
          ),
        ),
      ],
    );
  }
}

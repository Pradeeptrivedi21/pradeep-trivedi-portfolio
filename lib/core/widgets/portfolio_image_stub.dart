import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Non-web implementation using standard `Image.network`.
Widget buildRemotePortfolioImage({
  required String url,
  required BoxFit fit,
  required AlignmentGeometry alignment,
  required FilterQuality filterQuality,
}) {
  return Image.network(
    url,
    fit: fit,
    alignment: alignment,
    filterQuality: filterQuality,
    loadingBuilder: (context, child, loadingProgress) {
      if (loadingProgress == null) return child;
      return Container(
        color: AppColors.cardBackground,
        alignment: Alignment.center,
        child: const SizedBox(
          width: 22,
          height: 22,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: AppColors.primaryAccentHover,
          ),
        ),
      );
    },
    errorBuilder: (_, _, _) => Container(
      color: AppColors.cardBackground,
      alignment: Alignment.center,
      padding: const EdgeInsets.all(12),
      child: const Icon(
        Icons.broken_image_outlined,
        color: AppColors.mutedText,
        size: 28,
      ),
    ),
  );
}

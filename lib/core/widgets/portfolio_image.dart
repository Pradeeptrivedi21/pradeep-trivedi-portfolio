import 'package:flutter/material.dart';
import '../constants/portfolio_asset_urls.dart';
import '../theme/app_colors.dart';
import '../utils/animation_helpers.dart';

/// Displays portfolio images from Google Drive with loading state,
/// in-memory/HTTP caching, and graceful local-asset or icon fallback.
class PortfolioImage extends StatelessWidget {
  const PortfolioImage({
    super.key,
    required this.path,
    this.fit = BoxFit.contain,
    this.alignment = Alignment.center,
    this.filterQuality = FilterQuality.high,
  });

  final String path;
  final BoxFit fit;
  final AlignmentGeometry alignment;
  final FilterQuality filterQuality;

  @override
  Widget build(BuildContext context) {
    final isLocalAssetKey = path.startsWith('assets/');

    // Widget tests run offline where Image.network throws 400; use local asset in tests.
    if (isWidgetTestBinding() && isLocalAssetKey) {
      return Image.asset(
        path,
        fit: fit,
        alignment: alignment,
        filterQuality: filterQuality,
        errorBuilder: (_, _, _) => const _ErrorPlaceholder(),
      );
    }

    final remoteUrl = PortfolioAssetUrls.resolve(path);
    if (remoteUrl == null) {
      if (isLocalAssetKey) {
        return Image.asset(
          path,
          fit: fit,
          alignment: alignment,
          filterQuality: filterQuality,
          errorBuilder: (_, _, _) => const _ErrorPlaceholder(),
        );
      }
      return const _ErrorPlaceholder();
    }

    return Image.network(
      remoteUrl,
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
      errorBuilder: (context, error, stackTrace) {
        if (isLocalAssetKey) {
          return Image.asset(
            path,
            fit: fit,
            alignment: alignment,
            filterQuality: filterQuality,
            errorBuilder: (_, _, _) => const _ErrorPlaceholder(),
          );
        }
        return const _ErrorPlaceholder();
      },
    );
  }
}

class _ErrorPlaceholder extends StatelessWidget {
  const _ErrorPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.cardBackground,
      alignment: Alignment.center,
      padding: const EdgeInsets.all(12),
      child: const Icon(
        Icons.broken_image_outlined,
        color: AppColors.mutedText,
        size: 28,
      ),
    );
  }
}

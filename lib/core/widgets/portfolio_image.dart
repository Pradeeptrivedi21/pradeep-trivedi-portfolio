import 'dart:typed_data';
import 'package:flutter/material.dart';
import '../constants/portfolio_asset_urls.dart';
import '../theme/app_colors.dart';
import '../utils/animation_helpers.dart';
import 'portfolio_image_stub.dart'
    if (dart.library.js_interop) 'portfolio_image_web.dart' as platform_img;

/// Displays portfolio images directly from Google Drive with loading state,
/// browser/memory caching, and graceful error handling.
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

  // 1x1 transparent PNG used in offline widget tests.
  static final Uint8List _testPlaceholderPng = Uint8List.fromList(const [
    0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 0x00, 0x00, 0x00, 0x0D,
    0x49, 0x48, 0x44, 0x52, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01,
    0x08, 0x06, 0x00, 0x00, 0x00, 0x1F, 0x15, 0xC4, 0x89, 0x00, 0x00, 0x00,
    0x0A, 0x49, 0x44, 0x41, 0x54, 0x78, 0x9C, 0x63, 0x00, 0x01, 0x00, 0x00,
    0x05, 0x00, 0x01, 0x0D, 0x0A, 0x2D, 0xB4, 0x00, 0x00, 0x00, 0x00, 0x49,
    0x45, 0x4E, 0x44, 0xAE, 0x42, 0x60, 0x82,
  ]);

  @override
  Widget build(BuildContext context) {
    if (isWidgetTestBinding()) {
      return Image.memory(
        _testPlaceholderPng,
        fit: fit,
        alignment: alignment,
        filterQuality: filterQuality,
      );
    }

    final remoteUrl = PortfolioAssetUrls.resolve(path);
    if (remoteUrl == null) {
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

    return platform_img.buildRemotePortfolioImage(
      url: remoteUrl,
      fit: fit,
      alignment: alignment,
      filterQuality: filterQuality,
    );
  }
}

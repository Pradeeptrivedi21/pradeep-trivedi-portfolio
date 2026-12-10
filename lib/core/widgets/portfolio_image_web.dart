import 'package:flutter/material.dart';
import 'package:web/web.dart' as web;
import '../theme/app_colors.dart';

/// Web implementation using a native HTML `<img>` element with `no-referrer`
/// so Google Drive CDN images load without CanvasKit CORS/fetch issues.
Widget buildRemotePortfolioImage({
  required String url,
  required BoxFit fit,
  required AlignmentGeometry alignment,
  required FilterQuality filterQuality,
}) {
  return _WebDriveImage(
    key: ValueKey<String>('$url-${fit.name}'),
    url: url,
    fit: fit,
    alignment: alignment,
  );
}

class _WebDriveImage extends StatefulWidget {
  const _WebDriveImage({
    super.key,
    required this.url,
    required this.fit,
    required this.alignment,
  });

  final String url;
  final BoxFit fit;
  final AlignmentGeometry alignment;

  @override
  State<_WebDriveImage> createState() => _WebDriveImageState();
}

class _WebDriveImageState extends State<_WebDriveImage> {
  bool _loaded = false;
  bool _hasError = false;

  String get _objectFit => switch (widget.fit) {
        BoxFit.cover => 'cover',
        BoxFit.fill => 'fill',
        BoxFit.fitWidth || BoxFit.fitHeight || BoxFit.scaleDown => 'contain',
        _ => 'contain',
      };

  String get _objectPosition =>
      widget.alignment == Alignment.topCenter ? 'top center' : 'center';

  @override
  Widget build(BuildContext context) {
    if (_hasError) {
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

    return Stack(
      fit: StackFit.expand,
      children: [
        if (!_loaded)
          Container(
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
          ),
        IgnorePointer(
          child: HtmlElementView.fromTagName(
            tagName: 'img',
            onElementCreated: (Object element) {
              final img = element as web.HTMLImageElement;
              img.referrerPolicy = 'no-referrer';
              img.decoding = 'async';
              img.loading = 'eager';
              img.style.width = '100%';
              img.style.height = '100%';
              img.style.display = 'block';
              img.style.backgroundColor = 'transparent';
              img.style.objectFit = _objectFit;
              img.style.objectPosition = _objectPosition;
              img.style.pointerEvents = 'none';
              img.style.userSelect = 'none';

              img.onLoad.listen((_) {
                if (mounted && !_loaded) {
                  setState(() => _loaded = true);
                }
              });
              img.onError.listen((_) {
                if (mounted && !_hasError) {
                  setState(() => _hasError = true);
                }
              });
              img.src = widget.url;
              if (img.complete && img.naturalWidth > 0) {
                _loaded = true;
              }
            },
          ),
        ),
      ],
    );
  }
}

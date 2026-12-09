import 'package:flutter/material.dart';
import '../../core/constants/app_breakpoints.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/animation_helpers.dart';
import '../../core/widgets/portfolio_image.dart';

/// Displays Pradeep Trivedi's professional profile portrait in the Hero section
/// with preserved natural aspect ratio (882:1024), BoxFit.cover framing,
/// and a clean dark-glass + Electric Blue border container.
class HeroTechVisual extends StatefulWidget {
  const HeroTechVisual({super.key});

  @override
  State<HeroTechVisual> createState() => _HeroTechVisualState();
}

class _HeroTechVisualState extends State<HeroTechVisual> {
  bool _hovered = false;

  static const double _naturalAspectRatio = 882 / 1024;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = shouldReduceMotion(context);
    final maxWidth = context.isDesktop
        ? 380.0
        : (context.isTablet ? 320.0 : 270.0);

    return Semantics(
      image: true,
      label: 'Professional profile photo of Pradeep Trivedi',
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: AspectRatio(
          aspectRatio: _naturalAspectRatio,
          child: MouseRegion(
            onEnter: (_) => setState(() => _hovered = true),
            onExit: (_) => setState(() => _hovered = false),
            child: AnimatedContainer(
              duration: reduceMotion
                  ? Duration.zero
                  : const Duration(milliseconds: 200),
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.cyanAccent.withValues(
                      alpha: _hovered ? 0.85 : 0.55,
                    ),
                    AppColors.primaryAccent.withValues(
                      alpha: _hovered ? 0.75 : 0.42,
                    ),
                    AppColors.border,
                  ],
                ),
                borderRadius: BorderRadius.circular(26),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryAccent.withValues(
                      alpha: _hovered ? 0.28 : 0.18,
                    ),
                    blurRadius: _hovered ? 32 : 24,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(22),
                ),
                clipBehavior: Clip.antiAlias,
                child: const PortfolioImage(
                  path: 'assets/images/profile_photo.jpg',
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

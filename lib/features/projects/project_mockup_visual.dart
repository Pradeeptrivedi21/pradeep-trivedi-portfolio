import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/portfolio_image.dart';
import 'project_mockup_scenes_a.dart';
import 'project_mockup_scenes_b.dart';

/// Enumerates the 9 illustrative presentation mockups for portfolio projects.
enum ProjectVisual {
  ecosystem,
  fintech,
  marketplace,
  enterprise,
  sapRbac,
  videoTutoring,
  offlineGoals,
  coursePlayer,
  repairBooking,
}

/// Maps a [ProjectModel.id] to its corresponding [ProjectVisual].
ProjectVisual projectVisualForId(String projectId) {
  return switch (projectId) {
    'valezo-ecosystem' => ProjectVisual.ecosystem,
    'finerp-mechanic-performance' => ProjectVisual.fintech,
    'souqkit' => ProjectVisual.marketplace,
    'wonderful-group' => ProjectVisual.enterprise,
    'unipharma' => ProjectVisual.sapRbac,
    'tutortod' => ProjectVisual.videoTutoring,
    'inching-toward-success' => ProjectVisual.offlineGoals,
    'digital-class-big-success' => ProjectVisual.coursePlayer,
    'khatu-repair' => ProjectVisual.repairBooking,
    _ => ProjectVisual.enterprise,
  };
}

/// Renders an illustrative, generic UI mockup in blues and greys for a project,
/// or real project screenshots when [previewImages] is provided.
class ProjectMockupVisual extends StatelessWidget {
  const ProjectMockupVisual({
    super.key,
    required this.visual,
    required this.projectTitle,
    this.height = 190,
    this.previewImages = const [],
  });

  final ProjectVisual visual;
  final String projectTitle;
  final double height;
  final List<String> previewImages;

  @override
  Widget build(BuildContext context) {
    final hasImages = previewImages.isNotEmpty;

    return Semantics(
      image: true,
      label: hasImages
          ? '$projectTitle application screenshots'
          : '$projectTitle illustrative preview',
      child: Container(
        height: height,
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.border),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(13),
          child: Stack(
            children: [
              Positioned.fill(
                child: CustomPaint(painter: _MockupBackgroundPainter()),
              ),
              if (hasImages)
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: _buildImageRow(),
                )
              else ...[
                Padding(
                  padding: const EdgeInsets.fromLTRB(14, 14, 14, 28),
                  child: _buildScene(),
                ),
                Positioned(
                  right: 10,
                  bottom: 6,
                  child: Text(
                    'Illustrative preview',
                    style: AppTypography.labelSmall.copyWith(
                      fontSize: 10,
                      color: AppColors.mutedText,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImageRow() {
    final visibleImages = previewImages.take(3).toList(growable: false);
    final extraCount = previewImages.length - visibleImages.length;

    return Stack(
      children: [
        Row(
          children: [
            for (var i = 0; i < visibleImages.length; i++) ...[
              if (i > 0) const SizedBox(width: 8),
              Expanded(
                child: Center(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(7),
                      child: PortfolioImage(
                        path: visibleImages[i],
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
        if (extraCount > 0)
          Positioned(
            right: 4,
            bottom: 4,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.cardBackground.withValues(alpha: 0.92),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: AppColors.primaryAccent),
              ),
              child: Text(
                '+$extraCount screens',
                style: AppTypography.labelSmall.copyWith(
                  fontSize: 10,
                  color: AppColors.primaryText,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildScene() {
    return switch (visual) {
      ProjectVisual.ecosystem => const EcosystemScene(),
      ProjectVisual.fintech => const FintechScene(),
      ProjectVisual.marketplace => const MarketplaceScene(),
      ProjectVisual.enterprise => const EnterpriseScene(),
      ProjectVisual.sapRbac => const SapRbacScene(),
      ProjectVisual.videoTutoring => const VideoTutoringScene(),
      ProjectVisual.offlineGoals => const OfflineGoalsScene(),
      ProjectVisual.coursePlayer => const CoursePlayerScene(),
      ProjectVisual.repairBooking => const RepairBookingScene(),
    };
  }
}

class _MockupBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final glow = Paint()
      ..shader = RadialGradient(
        center: const Alignment(0, -0.3),
        radius: 0.9,
        colors: [
          AppColors.primaryAccent.withValues(alpha: 0.14),
          AppColors.primaryAccent.withValues(alpha: 0.0),
        ],
      ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, glow);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class MockupFrame extends StatelessWidget {
  const MockupFrame({
    super.key,
    required this.child,
    this.highlighted = false,
  });

  final Widget child;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: highlighted
              ? AppColors.primaryAccent.withValues(alpha: 0.7)
              : AppColors.borderHover,
        ),
      ),
      child: child,
    );
  }
}

class MockupBar extends StatelessWidget {
  const MockupBar({super.key, this.width, this.height = 6, this.blue = false});

  final double? width;
  final double height;
  final bool blue;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: blue ? AppColors.primaryAccentHover : AppColors.borderHover,
        borderRadius: BorderRadius.circular(999),
      ),
    );
  }
}

class MockupPillTag extends StatelessWidget {
  const MockupPillTag(this.label, {super.key, this.blue = false});

  final String label;
  final bool blue;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: blue ? AppColors.primaryAccentSoft : AppColors.surfaceElevated,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: blue
              ? AppColors.primaryAccent.withValues(alpha: 0.5)
              : AppColors.border,
        ),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: AppTypography.labelSmall.copyWith(
          fontSize: 9.5,
          color: blue ? AppColors.primaryAccentHover : AppColors.secondaryText,
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../../core/constants/app_breakpoints.dart';
import '../../core/constants/portfolio_data.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/hover_card.dart';
import '../../core/widgets/responsive_layout.dart';
import '../../core/widgets/scroll_reveal.dart';
import '../../core/widgets/section_header.dart';
import '../../models/experience_model.dart';

/// Vertical timeline of Pradeep Trivedi's 3 professional roles.
class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = context.isDesktop;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: isDesktop ? 72 : 52),
      child: ContentContainer(
        child: ScrollReveal(
          child: Column(
            children: [
              const SectionHeader(
                eyebrow: 'Experience',
                title: 'Career Timeline',
                subtitle: PortfolioData.location,
              ),
              const SizedBox(height: 36),
              Column(
                children: [
                  for (var i = 0; i < PortfolioData.experiences.length; i++)
                    _TimelineItem(
                      experience: PortfolioData.experiences[i],
                      isLast: i == PortfolioData.experiences.length - 1,
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  const _TimelineItem({
    required this.experience,
    required this.isLast,
  });

  final ExperienceModel experience;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: 0,
          bottom: 0,
          left: 0,
          width: 28,
          child: Column(
            children: [
              const SizedBox(height: 10),
              Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  color: experience.isCurrent
                      ? AppColors.primaryAccent
                      : AppColors.cardBackground,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: experience.isCurrent
                        ? AppColors.primaryAccentHover
                        : AppColors.borderHover,
                    width: 2.2,
                  ),
                  boxShadow: experience.isCurrent
                      ? [
                          BoxShadow(
                            color: AppColors.primaryAccent.withValues(alpha: 0.5),
                            blurRadius: 12,
                            spreadRadius: 2,
                          ),
                        ]
                      : const [],
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          experience.isCurrent
                              ? AppColors.primaryAccent.withValues(alpha: 0.65)
                              : AppColors.borderHover,
                          AppColors.border,
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.only(left: 44, bottom: isLast ? 0 : 24),
          child: HoverCard(
            padding: const EdgeInsets.all(24),
            borderRadius: 18,
            isHighlighted: experience.isCurrent,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Wrap(
                        spacing: 10,
                        runSpacing: 8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            experience.role,
                            style: AppTypography.titleLarge,
                          ),
                          if (experience.isCurrent)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primaryAccentSoft,
                                borderRadius: BorderRadius.circular(999),
                                border: Border.all(
                                  color: AppColors.primaryAccent
                                      .withValues(alpha: 0.5),
                                ),
                              ),
                              child: Text(
                                'Current',
                                style: AppTypography.labelSmall.copyWith(
                                  color: AppColors.primaryAccentHover,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      '${experience.company} • ${experience.location}',
                      style: AppTypography.bodyMedium.copyWith(
                        color: AppColors.primaryText,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceElevated,
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Text(
                        experience.period,
                        style: AppTypography.labelSmall.copyWith(
                          color: AppColors.primaryAccentHover,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                for (final highlight in experience.highlights)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Container(
                            width: 5,
                            height: 5,
                            decoration: const BoxDecoration(
                              color: AppColors.primaryAccentHover,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            highlight,
                            style: AppTypography.bodyMedium,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

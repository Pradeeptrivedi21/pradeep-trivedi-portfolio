import 'package:flutter/material.dart';
import '../../core/constants/app_breakpoints.dart';
import '../../core/constants/portfolio_data.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/hover_card.dart';
import '../../core/widgets/responsive_layout.dart';
import '../../core/widgets/scroll_reveal.dart';
import '../../core/widgets/section_header.dart';

/// Displays Pradeep Trivedi's Master of Computer Applications (MCA) degree card.
class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = context.isDesktop;
    const edu = PortfolioData.education;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: isDesktop ? 72 : 52),
      child: ContentContainer(
        child: ScrollReveal(
          child: Column(
            children: [
              const SectionHeader(
                eyebrow: 'Education',
                title: 'Academic Background',
              ),
              const SizedBox(height: 36),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 740),
                child: HoverCard(
                  padding: EdgeInsets.all(isDesktop ? 28 : 22),
                  borderRadius: 18,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.primaryAccentSoft,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: AppColors.primaryAccent.withValues(alpha: 0.45),
                          ),
                        ),
                        child: const Icon(
                          Icons.school_outlined,
                          size: 26,
                          color: AppColors.primaryAccentHover,
                        ),
                      ),
                      const SizedBox(width: 18),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              edu.degree,
                              style: AppTypography.titleLarge,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '${edu.institution}, ${edu.location}',
                              style: AppTypography.bodyLarge.copyWith(
                                color: AppColors.primaryText,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primaryAccentSoft,
                                borderRadius: BorderRadius.circular(999),
                                border: Border.all(
                                  color: AppColors.primaryAccent.withValues(alpha: 0.4),
                                ),
                              ),
                              child: Text(
                                edu.period,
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
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

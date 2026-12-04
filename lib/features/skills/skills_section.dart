import 'package:flutter/material.dart';
import '../../core/constants/app_breakpoints.dart';
import '../../core/constants/portfolio_data.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/hover_card.dart';
import '../../core/widgets/responsive_layout.dart';
import '../../core/widgets/scroll_reveal.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/tech_chip.dart';
import '../../models/skill_group_model.dart';

/// Displays the 8 technical skill groups with domain icons and hover glow.
class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  static IconData _iconForGroup(String title) {
    final lower = title.toLowerCase();
    if (lower.contains('mobile') || lower.contains('framework')) {
      return Icons.phone_android_rounded;
    }
    if (lower.contains('language')) return Icons.code_rounded;
    if (lower.contains('state') || lower.contains('architecture')) {
      return Icons.account_tree_outlined;
    }
    if (lower.contains('backend') || lower.contains('api')) {
      return Icons.cloud_queue_rounded;
    }
    if (lower.contains('database') || lower.contains('storage')) {
      return Icons.storage_rounded;
    }
    if (lower.contains('payment') || lower.contains('fintech')) {
      return Icons.payments_outlined;
    }
    if (lower.contains('deployment') || lower.contains('release') || lower.contains('store')) {
      return Icons.rocket_launch_outlined;
    }
    if (lower.contains('tool') || lower.contains('dev')) {
      return Icons.build_outlined;
    }
    return Icons.auto_awesome_outlined;
  }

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
                eyebrow: 'Skills',
                title: 'Technical Expertise',
                subtitle: PortfolioData.subtitle,
              ),
              const SizedBox(height: 36),
              LayoutBuilder(
                builder: (context, constraints) {
                  final columns = context.isDesktop
                      ? 3
                      : (context.isTablet ? 2 : 1);
                  const spacing = 18.0;
                  final cardWidth =
                      (constraints.maxWidth - spacing * (columns - 1)) / columns;

                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: [
                      for (final group in PortfolioData.skillGroups)
                        SizedBox(
                          width: cardWidth,
                          child: _SkillGroupCard(
                            group: group,
                            icon: _iconForGroup(group.title),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SkillGroupCard extends StatelessWidget {
  const _SkillGroupCard({
    required this.group,
    required this.icon,
  });

  final SkillGroupModel group;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return HoverCard(
      padding: const EdgeInsets.all(22),
      borderRadius: 16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primaryAccentSoft,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: AppColors.primaryAccent.withValues(alpha: 0.35),
                  ),
                ),
                child: Icon(
                  icon,
                  size: 16,
                  color: AppColors.primaryAccentHover,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  group.title,
                  style: AppTypography.titleMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final skill in group.skills) TechChip(label: skill),
            ],
          ),
        ],
      ),
    );
  }
}

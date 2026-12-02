import 'package:flutter/material.dart';
import '../../core/constants/app_breakpoints.dart';
import '../../core/constants/portfolio_data.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/responsive_layout.dart';
import '../../core/widgets/scroll_reveal.dart';
import '../../core/widgets/section_header.dart';

/// Professional summary, location, and core contact details.
class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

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
                eyebrow: 'About',
                title: 'Professional Summary',
                subtitle: '${PortfolioData.title} • ${PortfolioData.subtitle}',
              ),
              const SizedBox(height: 36),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(isDesktop ? 32 : 22),
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      PortfolioData.summary,
                      style: AppTypography.bodyLarge.copyWith(
                        color: AppColors.primaryText.withValues(alpha: 0.9),
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Divider(color: AppColors.border, height: 1),
                    const SizedBox(height: 20),
                    Wrap(
                      spacing: 24,
                      runSpacing: 14,
                      children: const [
                        _AboutDetailItem(
                          icon: Icons.location_on_outlined,
                          label: 'Location',
                          value: PortfolioData.location,
                        ),
                        _AboutDetailItem(
                          icon: Icons.email_outlined,
                          label: 'Email',
                          value: PortfolioData.email,
                        ),
                        _AboutDetailItem(
                          icon: Icons.phone_outlined,
                          label: 'Phone',
                          value: PortfolioData.phone,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AboutDetailItem extends StatelessWidget {
  const _AboutDetailItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.primaryAccentSoft,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 18, color: AppColors.primaryAccentHover),
        ),
        const SizedBox(width: 10),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(label, style: AppTypography.labelSmall),
              Text(
                value,
                style: AppTypography.bodyMedium.copyWith(
                  color: AppColors.primaryText,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

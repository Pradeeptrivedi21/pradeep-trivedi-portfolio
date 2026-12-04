import 'package:flutter/material.dart';
import '../../core/constants/app_breakpoints.dart';
import '../../core/constants/portfolio_data.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/hover_card.dart';
import '../../core/widgets/responsive_layout.dart';
import '../../core/widgets/scroll_reveal.dart';
import '../../core/widgets/section_header.dart';

/// Professional summary with split editorial + highlight pillars layout.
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
              if (isDesktop)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Expanded(flex: 7, child: _SummaryCard()),
                    const SizedBox(width: 20),
                    Expanded(
                      flex: 5,
                      child: Column(
                        children: const [
                          _FocusPillarCard(
                            icon: Icons.layers_outlined,
                            title: 'Clean Architecture & Scale',
                            description:
                                'Modular MVVM & Clean Architecture with Riverpod, Provider, and BLoC for maintainable production codebases.',
                          ),
                          SizedBox(height: 14),
                          _FocusPillarCard(
                            icon: Icons.devices_rounded,
                            title: 'Multi-Role Ecosystems',
                            description:
                                'End-to-end Customer, Partner/Vendor, Driver, FinTech & Enterprise ERP applications across Android, iOS & Web.',
                          ),
                          SizedBox(height: 14),
                          _FocusPillarCard(
                            icon: Icons.verified_outlined,
                            title: 'Store & Release Ownership',
                            description:
                                'Full release lifecycle across Google Play Console, Apple App Store Connect, TestFlight, and Flutter Web.',
                          ),
                        ],
                      ),
                    ),
                  ],
                )
              else
                Column(
                  children: const [
                    _SummaryCard(),
                    SizedBox(height: 16),
                    _FocusPillarCard(
                      icon: Icons.layers_outlined,
                      title: 'Clean Architecture & Scale',
                      description:
                          'Modular MVVM & Clean Architecture with Riverpod, Provider, and BLoC for maintainable production codebases.',
                    ),
                    SizedBox(height: 12),
                    _FocusPillarCard(
                      icon: Icons.devices_rounded,
                      title: 'Multi-Role Ecosystems',
                      description:
                          'End-to-end Customer, Partner/Vendor, Driver, FinTech & Enterprise ERP applications across Android, iOS & Web.',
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

class _SummaryCard extends StatelessWidget {
  const _SummaryCard();

  @override
  Widget build(BuildContext context) {
    final isDesktop = context.isDesktop;
    return HoverCard(
      padding: EdgeInsets.all(isDesktop ? 30 : 22),
      borderRadius: 18,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: AppColors.primaryAccentSoft,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: AppColors.primaryAccent.withValues(alpha: 0.4),
                  ),
                ),
                child: const Icon(
                  Icons.person_outline_rounded,
                  size: 18,
                  color: AppColors.primaryAccentHover,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Engineering Overview',
                  style: AppTypography.titleLarge,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            PortfolioData.summary,
            style: AppTypography.bodyLarge.copyWith(
              color: AppColors.primaryText.withValues(alpha: 0.92),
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
    );
  }
}

class _FocusPillarCard extends StatelessWidget {
  const _FocusPillarCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return HoverCard(
      padding: const EdgeInsets.all(18),
      borderRadius: 16,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: AppColors.primaryAccentSoft,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: AppColors.primaryAccent.withValues(alpha: 0.35),
              ),
            ),
            child: Icon(icon, size: 18, color: AppColors.primaryAccentHover),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTypography.titleMedium),
                const SizedBox(height: 4),
                Text(description, style: AppTypography.bodyMedium),
              ],
            ),
          ),
        ],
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

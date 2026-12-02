import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_breakpoints.dart';
import '../../core/constants/portfolio_data.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/utils/launch_helpers.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/responsive_layout.dart';
import '../../providers/navigation_provider.dart';
import '../../providers/resume_provider.dart';
import 'hero_tech_visual.dart';

/// Split hero section: greeting, name, rotating role, metrics, and CTAs on left;
/// custom vector developer illustration on right (stacked below on mobile/tablet).
class HeroSection extends StatefulWidget {
  const HeroSection({super.key});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection> {
  Timer? _roleTimer;
  int _roleIndex = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    if (disableAnimations) {
      _roleTimer?.cancel();
      _roleTimer = null;
    } else if (_roleTimer == null && PortfolioData.heroRoles.length > 1) {
      _roleTimer = Timer.periodic(const Duration(seconds: 3), (_) {
        if (!mounted) return;
        setState(() {
          _roleIndex = (_roleIndex + 1) % PortfolioData.heroRoles.length;
        });
      });
    }
  }

  @override
  void dispose() {
    _roleTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = context.isDesktop;

    return Padding(
      padding: EdgeInsets.only(
        top: isDesktop ? 56 : 36,
        bottom: isDesktop ? 72 : 48,
      ),
      child: ContentContainer(
        child: isDesktop
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    flex: 6,
                    child: _HeroContent(
                      currentRole: PortfolioData.heroRoles[_roleIndex],
                    ),
                  ),
                  const SizedBox(width: 48),
                  const Expanded(
                    flex: 5,
                    child: Center(child: HeroTechVisual()),
                  ),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _HeroContent(
                    currentRole: PortfolioData.heroRoles[_roleIndex],
                  ),
                  const SizedBox(height: 36),
                  const Center(child: HeroTechVisual()),
                ],
              ),
      ),
    );
  }
}

class _HeroContent extends StatelessWidget {
  const _HeroContent({required this.currentRole});

  final String currentRole;

  @override
  Widget build(BuildContext context) {
    final navProvider = context.read<NavigationProvider>();
    final resumeProvider = context.watch<ResumeProvider>();
    final isMobile = context.isMobile;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
          decoration: BoxDecoration(
            color: AppColors.primaryAccentSoft,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: AppColors.primaryAccent.withValues(alpha: 0.4),
            ),
          ),
          child: Text(
            PortfolioData.heroGreeting,
            style: AppTypography.labelLarge.copyWith(
              color: AppColors.primaryAccentHover,
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          PortfolioData.name,
          style: isMobile
              ? AppTypography.displayMedium
              : AppTypography.displayLarge,
        ),
        const SizedBox(height: 12),
        AnimatedSwitcher(
          duration: disableAnimations
              ? Duration.zero
              : const Duration(milliseconds: 350),
          transitionBuilder: (child, animation) => FadeTransition(
            opacity: animation,
            child: child,
          ),
          child: Align(
            key: ValueKey<String>(currentRole),
            alignment: Alignment.centerLeft,
            child: Text(
              currentRole,
              style: (isMobile
                      ? AppTypography.titleLarge
                      : AppTypography.headlineMedium)
                  .copyWith(color: AppColors.primaryAccentHover),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          PortfolioData.subtitle,
          style: AppTypography.bodyLarge,
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 14,
          runSpacing: 14,
          children: [
            for (final metric in PortfolioData.heroMetrics)
              _MetricCard(value: metric.value, label: metric.label),
          ],
        ),
        const SizedBox(height: 32),
        Wrap(
          spacing: 14,
          runSpacing: 14,
          children: [
            Semantics(
              button: true,
              label: 'Download Resume PDF',
              child: PrimaryButton(
                label: 'Download Resume',
                icon: Icons.download_rounded,
                isLoading: resumeProvider.isLoading,
                onPressed: () => LaunchHelpers.openResume(resumeProvider),
              ),
            ),
            Semantics(
              button: true,
              label: 'Explore Projects section',
              child: PrimaryButton(
                label: 'Explore Projects',
                variant: PrimaryButtonVariant.outlined,
                icon: Icons.arrow_downward_rounded,
                onPressed: () => navProvider.scrollTo('Projects'),
              ),
            ),
            Semantics(
              button: true,
              label: 'Open LinkedIn profile',
              child: PrimaryButton(
                label: 'LinkedIn',
                variant: PrimaryButtonVariant.outlined,
                icon: Icons.open_in_new_rounded,
                onPressed: () =>
                    LaunchHelpers.openExternalUrl(PortfolioData.linkedInUrl),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 145, maxWidth: 210),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: AppTypography.headlineMedium.copyWith(
              color: AppColors.primaryAccentHover,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: AppTypography.labelSmall,
          ),
        ],
      ),
    );
  }
}

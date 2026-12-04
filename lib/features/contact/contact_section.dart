import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_breakpoints.dart';
import '../../core/constants/portfolio_data.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/utils/launch_helpers.dart';
import '../../core/widgets/hover_card.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/responsive_layout.dart';
import '../../core/widgets/scroll_reveal.dart';
import '../../core/widgets/section_header.dart';
import '../../providers/resume_provider.dart';
import '../admin/admin_dialog.dart';

/// Contact CTA banner, 4 contact cards, and footer with admin lock icon.
class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = context.isDesktop;

    return Padding(
      padding: EdgeInsets.only(top: isDesktop ? 72 : 52, bottom: 36),
      child: ContentContainer(
        child: ScrollReveal(
          child: Column(
            children: [
              const SectionHeader(
                eyebrow: 'Contact',
                title: 'Get In Touch',
                subtitle: PortfolioData.location,
              ),
              const SizedBox(height: 36),
              const _ContactCtaBanner(),
              const SizedBox(height: 20),
              LayoutBuilder(
                builder: (context, constraints) {
                  final columns = context.isDesktop
                      ? 4
                      : (context.isTablet ? 2 : 1);
                  const spacing = 16.0;
                  final cardWidth =
                      (constraints.maxWidth - spacing * (columns - 1)) / columns;

                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: [
                      SizedBox(
                        width: cardWidth,
                        child: _ContactCard(
                          icon: Icons.email_outlined,
                          title: 'Email',
                          value: PortfolioData.email,
                          semanticsLabel: 'Send email to ${PortfolioData.email}',
                          onTap: () =>
                              LaunchHelpers.openMailTo(PortfolioData.email),
                        ),
                      ),
                      SizedBox(
                        width: cardWidth,
                        child: _ContactCard(
                          icon: Icons.phone_outlined,
                          title: 'Phone',
                          value: PortfolioData.phone,
                          semanticsLabel: 'Call ${PortfolioData.phone}',
                          onTap: () => LaunchHelpers.openTel(PortfolioData.phone),
                        ),
                      ),
                      SizedBox(
                        width: cardWidth,
                        child: const _ContactCard(
                          icon: Icons.location_on_outlined,
                          title: 'Location',
                          value: PortfolioData.location,
                          semanticsLabel: 'Location ${PortfolioData.location}',
                        ),
                      ),
                      SizedBox(
                        width: cardWidth,
                        child: _ContactCard(
                          icon: Icons.open_in_new_rounded,
                          title: 'LinkedIn',
                          value: 'linkedin.com/in/pradeep-trivedi',
                          semanticsLabel: 'Open LinkedIn profile',
                          onTap: () => LaunchHelpers.openExternalUrl(
                            PortfolioData.linkedInUrl,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 56),
              const Divider(color: AppColors.border, height: 1),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      PortfolioData.copyrightText,
                      style: AppTypography.labelSmall,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const _AdminLockButton(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ContactCtaBanner extends StatelessWidget {
  const _ContactCtaBanner();

  @override
  Widget build(BuildContext context) {
    final isDesktop = context.isDesktop;
    final resumeProvider = context.watch<ResumeProvider>();

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isDesktop ? 28 : 22),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.surfaceElevated,
            AppColors.cardBackground,
            AppColors.primaryAccentSoft,
          ],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.primaryAccent.withValues(alpha: 0.4),
        ),
      ),
      child: Wrap(
        spacing: 20,
        runSpacing: 16,
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Let's Build Something Impactful",
                  style: AppTypography.titleLarge,
                ),
                const SizedBox(height: 6),
                Text(
                  'Looking for a Senior Flutter Developer to architect or scale your Android, iOS, or Web product? Reach out directly.',
                  style: AppTypography.bodyMedium,
                ),
              ],
            ),
          ),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              PrimaryButton(
                label: 'Email Me',
                icon: Icons.mail_outline_rounded,
                onPressed: () => LaunchHelpers.openMailTo(PortfolioData.email),
              ),
              PrimaryButton(
                label: 'Resume PDF',
                variant: PrimaryButtonVariant.outlined,
                icon: Icons.download_rounded,
                isLoading: resumeProvider.isLoading,
                onPressed: () => LaunchHelpers.openResume(resumeProvider),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ContactCard extends StatelessWidget {
  const _ContactCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.semanticsLabel,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String value;
  final String semanticsLabel;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final interactive = onTap != null;
    return Semantics(
      button: interactive,
      label: semanticsLabel,
      child: HoverCard(
        padding: const EdgeInsets.all(20),
        borderRadius: 16,
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.primaryAccentSoft,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                size: 20,
                color: AppColors.primaryAccentHover,
              ),
            ),
            const SizedBox(height: 14),
            Text(title, style: AppTypography.labelSmall),
            const SizedBox(height: 4),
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
    );
  }
}

class _AdminLockButton extends StatefulWidget {
  const _AdminLockButton();

  @override
  State<_AdminLockButton> createState() => _AdminLockButtonState();
}

class _AdminLockButtonState extends State<_AdminLockButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Open admin resume portal',
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: () => AdminDialog.show(context),
          child: Tooltip(
            message: 'Admin portal',
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: _hovered ? AppColors.surfaceElevated : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: _hovered ? AppColors.borderHover : Colors.transparent,
                ),
              ),
              child: Icon(
                Icons.lock_outline_rounded,
                size: 16,
                color: _hovered ? AppColors.primaryText : AppColors.mutedText,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

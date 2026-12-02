import 'package:flutter/material.dart';
import '../../core/constants/app_breakpoints.dart';
import '../../core/constants/portfolio_data.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/utils/launch_helpers.dart';
import '../../core/widgets/responsive_layout.dart';
import '../../core/widgets/scroll_reveal.dart';
import '../../core/widgets/section_header.dart';
import '../admin/admin_dialog.dart';

/// Contact cards (email, phone, location, LinkedIn) and footer with Phase 4 admin lock icon.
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
                        child: _ContactCard(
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

class _ContactCard extends StatefulWidget {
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
  State<_ContactCard> createState() => _ContactCardState();
}

class _ContactCardState extends State<_ContactCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final interactive = widget.onTap != null;
    return Semantics(
      button: interactive,
      label: widget.semanticsLabel,
      child: MouseRegion(
        cursor: interactive ? SystemMouseCursors.click : SystemMouseCursors.basic,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: _hovered && interactive
                  ? AppColors.surfaceElevated
                  : AppColors.cardBackground,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: _hovered && interactive
                    ? AppColors.primaryAccent
                    : AppColors.border,
              ),
            ),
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
                    widget.icon,
                    size: 20,
                    color: AppColors.primaryAccentHover,
                  ),
                ),
                const SizedBox(height: 14),
                Text(widget.title, style: AppTypography.labelSmall),
                const SizedBox(height: 4),
                Text(
                  widget.value,
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.primaryText,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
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

import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/utils/animation_helpers.dart';

/// Interactive dark-glass IDE code card + floating mobile device badge
/// built strictly in the dark + Electric Blue palette.
class HeroTechVisual extends StatefulWidget {
  const HeroTechVisual({super.key});

  @override
  State<HeroTechVisual> createState() => _HeroTechVisualState();
}

class _HeroTechVisualState extends State<HeroTechVisual>
    with SingleTickerProviderStateMixin {
  late final AnimationController _floatController;
  bool _running = false;
  bool _hovered = false;

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final disableLoop = shouldReduceMotion(context) || isWidgetTestBinding();
    if (disableLoop) {
      if (_running) {
        _floatController.stop();
        _running = false;
      }
    } else if (!_running) {
      _running = true;
      _floatController.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = shouldReduceMotion(context);

    return Semantics(
      image: true,
      label: 'Senior Flutter architecture and mobile preview showcase',
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 470),
        child: MouseRegion(
          onEnter: (_) => setState(() => _hovered = true),
          onExit: (_) => setState(() => _hovered = false),
          child: AnimatedBuilder(
            animation: _floatController,
            builder: (context, child) {
              final dy = reduceMotion ? 0.0 : (_floatController.value - 0.5) * 10;
              return Transform.translate(
                offset: Offset(0, dy),
                child: child,
              );
            },
            child: AnimatedContainer(
              duration: reduceMotion
                  ? Duration.zero
                  : const Duration(milliseconds: 220),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.surfaceElevated,
                    AppColors.cardBackground,
                  ],
                ),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: _hovered
                      ? AppColors.primaryAccent.withValues(alpha: 0.75)
                      : AppColors.borderHover.withValues(alpha: 0.8),
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryAccent.withValues(
                      alpha: _hovered ? 0.22 : 0.10,
                    ),
                    blurRadius: _hovered ? 36 : 24,
                    offset: const Offset(0, 14),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // IDE Window Header
                  Row(
                    children: [
                      _WindowDot(color: AppColors.mutedText),
                      const SizedBox(width: 6),
                      _WindowDot(color: AppColors.borderHover),
                      const SizedBox(width: 6),
                      _WindowDot(color: AppColors.primaryAccentHover),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'developer_profile.dart',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.labelSmall.copyWith(
                            color: AppColors.secondaryText,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primaryAccentSoft,
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(
                            color: AppColors.primaryAccent.withValues(alpha: 0.45),
                          ),
                        ),
                        child: Text(
                          'Flutter 3.x',
                          style: AppTypography.labelSmall.copyWith(
                            fontSize: 11,
                            color: AppColors.primaryAccentHover,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Code Editor Surface
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _CodeLine(
                          lineNo: '01',
                          spans: [
                            _CodePart('class ', isAccent: true),
                            _CodePart('PradeepTrivedi ', isPrimary: true),
                            _CodePart('extends ', isAccent: true),
                            _CodePart('SeniorFlutterDev {', isPrimary: true),
                          ],
                        ),
                        _CodeLine(
                          lineNo: '02',
                          spans: [
                            _CodePart('  final ', isAccent: true),
                            _CodePart('experience = '),
                            _CodePart("'7+ Years'", isHighlight: true),
                            _CodePart(';'),
                          ],
                        ),
                        _CodeLine(
                          lineNo: '03',
                          spans: [
                            _CodePart('  final ', isAccent: true),
                            _CodePart('platforms = ['),
                            _CodePart("'Android', 'iOS', 'Web'", isHighlight: true),
                            _CodePart('];'),
                          ],
                        ),
                        _CodeLine(
                          lineNo: '04',
                          spans: [
                            _CodePart('  final ', isAccent: true),
                            _CodePart('state = ['),
                            _CodePart("'Riverpod', 'BLoC', 'Provider'", isHighlight: true),
                            _CodePart('];'),
                          ],
                        ),
                        _CodeLine(
                          lineNo: '05',
                          spans: [
                            _CodePart('  final ', isAccent: true),
                            _CodePart('shipped = '),
                            _CodePart("'12+ Live Apps'", isHighlight: true),
                            _CodePart(';'),
                          ],
                        ),
                        _CodeLine(
                          lineNo: '06',
                          spans: [_CodePart('}', isPrimary: true)],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  // Bottom Production Status Strip
                  Row(
                    children: [
                      Expanded(
                        child: _MiniStatusTile(
                          icon: Icons.verified_outlined,
                          title: 'Clean Architecture',
                          subtitle: 'MVVM • SOLID • CI/CD',
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _MiniStatusTile(
                          icon: Icons.storefront_outlined,
                          title: 'Store Releases',
                          subtitle: 'Play Store & App Store',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _WindowDot extends StatelessWidget {
  const _WindowDot({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 9,
      height: 9,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

class _CodePart {
  const _CodePart(
    this.text, {
    this.isAccent = false,
    this.isHighlight = false,
    this.isPrimary = false,
  });

  final String text;
  final bool isAccent;
  final bool isHighlight;
  final bool isPrimary;
}

class _CodeLine extends StatelessWidget {
  const _CodeLine({required this.lineNo, required this.spans});

  final String lineNo;
  final List<_CodePart> spans;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3.5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 24,
            child: Text(
              lineNo,
              style: AppTypography.labelSmall.copyWith(
                fontFamily: 'monospace',
                fontSize: 11.5,
                color: AppColors.mutedText,
              ),
            ),
          ),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: AppTypography.bodyMedium.copyWith(
                  fontFamily: 'monospace',
                  fontSize: 12.5,
                  height: 1.45,
                  color: AppColors.secondaryText,
                ),
                children: [
                  for (final part in spans)
                    TextSpan(
                      text: part.text,
                      style: TextStyle(
                        color: part.isAccent
                            ? AppColors.primaryAccentHover
                            : part.isHighlight
                                ? AppColors.primaryText
                                : part.isPrimary
                                    ? AppColors.primaryText
                                    : AppColors.secondaryText,
                        fontWeight: (part.isAccent || part.isPrimary)
                            ? FontWeight.w600
                            : FontWeight.w400,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniStatusTile extends StatelessWidget {
  const _MiniStatusTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: AppColors.primaryAccentSoft,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 15, color: AppColors.primaryAccentHover),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.labelSmall.copyWith(
                    color: AppColors.primaryText,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.labelSmall.copyWith(
                    fontSize: 11,
                    color: AppColors.mutedText,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import '../constants/app_breakpoints.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import '../utils/animation_helpers.dart';
import 'responsive_layout.dart';

/// Technology item rendered inside [TechMarquee].
class MarqueeTechItem {
  const MarqueeTechItem({required this.label, required this.icon});

  final String label;
  final IconData icon;
}

/// Seamless, hover-pausable infinite technology marquee in the dark + blue theme.
class TechMarquee extends StatefulWidget {
  const TechMarquee({super.key});

  static const List<MarqueeTechItem> items = [
    MarqueeTechItem(label: 'Flutter', icon: Icons.flutter_dash_rounded),
    MarqueeTechItem(label: 'Dart', icon: Icons.code_rounded),
    MarqueeTechItem(label: 'Firebase', icon: Icons.local_fire_department_outlined),
    MarqueeTechItem(label: 'REST APIs', icon: Icons.api_rounded),
    MarqueeTechItem(label: 'Provider', icon: Icons.layers_outlined),
    MarqueeTechItem(label: 'Riverpod', icon: Icons.hub_outlined),
    MarqueeTechItem(label: 'GetX', icon: Icons.bolt_rounded),
    MarqueeTechItem(label: 'BLoC', icon: Icons.account_tree_outlined),
    MarqueeTechItem(label: 'Android', icon: Icons.android_rounded),
    MarqueeTechItem(label: 'iOS', icon: Icons.phone_iphone_rounded),
    MarqueeTechItem(label: 'Flutter Web', icon: Icons.language_rounded),
    MarqueeTechItem(label: 'Git', icon: Icons.merge_type_rounded),
    MarqueeTechItem(label: 'GitHub', icon: Icons.terminal_rounded),
  ];

  @override
  State<TechMarquee> createState() => _TechMarqueeState();
}

class _TechMarqueeState extends State<TechMarquee>
    with SingleTickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  late final Ticker _ticker;
  Duration? _lastElapsed;
  bool _isPaused = false;
  bool _tickerStarted = false;

  static const double _pixelsPerSecond = 44.0;

  @override
  void initState() {
    super.initState();
    _ticker = createTicker(_onTick);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final disableLoop = shouldReduceMotion(context) || isWidgetTestBinding();
    if (disableLoop) {
      if (_tickerStarted) {
        _ticker.stop();
        _tickerStarted = false;
      }
    } else if (!_tickerStarted) {
      _tickerStarted = true;
      _ticker.start();
    }
  }

  void _onTick(Duration elapsed) {
    if (!mounted || _isPaused || !_scrollController.hasClients) {
      _lastElapsed = elapsed;
      return;
    }
    final previous = _lastElapsed;
    _lastElapsed = elapsed;
    if (previous == null) return;

    final dtSeconds = (elapsed - previous).inMicroseconds / 1000000.0;
    final position = _scrollController.position;
    if (position.maxScrollExtent <= 0) return;

    // Duplicate track allows seamless wrap-around at half the total scroll extent.
    final loopExtent = position.maxScrollExtent / 2;
    if (loopExtent <= 0) return;

    var nextOffset = _scrollController.offset + _pixelsPerSecond * dtSeconds;
    if (nextOffset >= loopExtent) {
      nextOffset -= loopExtent;
    }
    _scrollController.jumpTo(nextOffset);
  }

  @override
  void dispose() {
    _ticker.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = shouldReduceMotion(context);
    final isDesktop = context.isDesktop;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: isDesktop ? 14 : 10),
      child: ContentContainer(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: AppColors.cardBackground.withValues(alpha: 0.72),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: AppColors.primaryAccentHover,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        'CORE TECHNOLOGY STACK',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.labelSmall.copyWith(
                          letterSpacing: 1.4,
                          fontWeight: FontWeight.w600,
                          color: AppColors.secondaryText,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              if (reduceMotion)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    alignment: WrapAlignment.center,
                    children: [
                      for (final item in TechMarquee.items)
                        _MarqueePill(item: item),
                    ],
                  ),
                )
              else
                MouseRegion(
                  onEnter: (_) => _isPaused = true,
                  onExit: (_) => _isPaused = false,
                  child: ShaderMask(
                    shaderCallback: (bounds) => const LinearGradient(
                      colors: [
                        Colors.transparent,
                        Colors.white,
                        Colors.white,
                        Colors.transparent,
                      ],
                      stops: [0.0, 0.06, 0.94, 1.0],
                    ).createShader(bounds),
                    blendMode: BlendMode.dstIn,
                    child: SizedBox(
                      height: 44,
                      child: ListView.builder(
                        controller: _scrollController,
                        scrollDirection: Axis.horizontal,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: TechMarquee.items.length * 2,
                        itemBuilder: (context, index) {
                          final item = TechMarquee
                              .items[index % TechMarquee.items.length];
                          return Padding(
                            padding: const EdgeInsets.only(right: 12),
                            child: _MarqueePill(item: item),
                          );
                        },
                      ),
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

class _MarqueePill extends StatefulWidget {
  const _MarqueePill({required this.item});

  final MarqueeTechItem item;

  @override
  State<_MarqueePill> createState() => _MarqueePillState();
}

class _MarqueePillState extends State<_MarqueePill> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        decoration: BoxDecoration(
          color: _hovered
              ? AppColors.primaryAccentSoft
              : AppColors.surfaceElevated,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: _hovered
                ? AppColors.primaryAccent.withValues(alpha: 0.75)
                : AppColors.border,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              widget.item.icon,
              size: 16,
              color: _hovered
                  ? AppColors.primaryAccentHover
                  : AppColors.primaryAccent,
            ),
            const SizedBox(width: 8),
            Text(
              widget.item.label,
              style: AppTypography.labelLarge.copyWith(
                fontSize: 13,
                color: _hovered
                    ? AppColors.primaryText
                    : AppColors.secondaryText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

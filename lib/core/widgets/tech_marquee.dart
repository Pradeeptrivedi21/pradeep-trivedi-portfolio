import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import '../constants/app_breakpoints.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import '../utils/animation_helpers.dart';
import 'responsive_layout.dart';
import 'tech_logo_icon.dart';

/// Full-width dark glassmorphism Tech Stack marquee matching the reference design:
/// Left "Tech Stack / I Work With" label, center seamless infinite icons+labels,
/// right Pause/Resume circular button.
class TechMarquee extends StatefulWidget {
  const TechMarquee({super.key});

  static const List<String> technologies = [
    'Flutter',
    'Dart',
    'Firebase',
    'REST APIs',
    'Provider',
    'Riverpod',
    'GetX',
    'BLoC',
    'Android',
    'iOS',
    'Git',
    'GitHub',
  ];

  @override
  State<TechMarquee> createState() => _TechMarqueeState();
}

class _TechMarqueeState extends State<TechMarquee>
    with SingleTickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  late final Ticker _ticker;
  Duration? _lastElapsed;
  bool _hoverPaused = false;
  bool _userPaused = false;
  bool _tickerStarted = false;

  static const double _pixelsPerSecond = 42.0;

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
    if (!mounted ||
        _hoverPaused ||
        _userPaused ||
        !_scrollController.hasClients) {
      _lastElapsed = elapsed;
      return;
    }
    final previous = _lastElapsed;
    _lastElapsed = elapsed;
    if (previous == null) return;

    final dtSeconds = (elapsed - previous).inMicroseconds / 1000000.0;
    final position = _scrollController.position;
    if (!position.hasContentDimensions || position.maxScrollExtent <= 0) return;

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
    final isMobile = context.isMobile;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: ContentContainer(
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 16 : 22,
            vertical: 16,
          ),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.cardBackground.withValues(alpha: 0.92),
                AppColors.surfaceElevated.withValues(alpha: 0.84),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: AppColors.primaryAccent.withValues(alpha: 0.42),
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryAccent.withValues(alpha: 0.14),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: isMobile
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        const Expanded(child: _TechStackHeader(compact: true)),
                        _PauseButton(
                          isPaused: _userPaused,
                          onTap: () => setState(() => _userPaused = !_userPaused),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    _buildTrack(reduceMotion),
                  ],
                )
              : Row(
                  children: [
                    const _TechStackHeader(compact: false),
                    Container(
                      width: 1,
                      height: 46,
                      margin: const EdgeInsets.symmetric(horizontal: 18),
                      color: AppColors.borderHover.withValues(alpha: 0.45),
                    ),
                    Expanded(child: _buildTrack(reduceMotion)),
                    Container(
                      width: 1,
                      height: 46,
                      margin: const EdgeInsets.symmetric(horizontal: 18),
                      color: AppColors.borderHover.withValues(alpha: 0.45),
                    ),
                    _PauseButton(
                      isPaused: _userPaused,
                      onTap: () => setState(() => _userPaused = !_userPaused),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildTrack(bool reduceMotion) {
    if (reduceMotion) {
      return Wrap(
        spacing: 18,
        runSpacing: 12,
        alignment: WrapAlignment.center,
        children: [
          for (final tech in TechMarquee.technologies)
            _MarqueeTechTile(name: tech),
        ],
      );
    }

    return MouseRegion(
      onEnter: (_) => _hoverPaused = true,
      onExit: (_) => _hoverPaused = false,
      child: ShaderMask(
        shaderCallback: (bounds) => const LinearGradient(
          colors: [
            Colors.transparent,
            Colors.white,
            Colors.white,
            Colors.transparent,
          ],
          stops: [0.0, 0.05, 0.95, 1.0],
        ).createShader(bounds),
        blendMode: BlendMode.dstIn,
        child: SizedBox(
          height: 58,
          child: ListView.builder(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: TechMarquee.technologies.length * 2,
            itemBuilder: (context, index) {
              final tech = TechMarquee
                  .technologies[index % TechMarquee.technologies.length];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: _MarqueeTechTile(name: tech),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _TechStackHeader extends StatelessWidget {
  const _TechStackHeader({required this.compact});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(9),
          decoration: BoxDecoration(
            color: AppColors.primaryAccentSoft,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColors.cyanAccent.withValues(alpha: 0.4),
            ),
          ),
          child: const Icon(
            Icons.layers_rounded,
            size: 20,
            color: AppColors.cyanAccent,
          ),
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Tech Stack',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.titleMedium.copyWith(fontSize: 15),
              ),
              Text(
                'I Work With',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.labelSmall.copyWith(
                  color: AppColors.secondaryText,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MarqueeTechTile extends StatefulWidget {
  const _MarqueeTechTile({required this.name});

  final String name;

  @override
  State<_MarqueeTechTile> createState() => _MarqueeTechTileState();
}

class _MarqueeTechTileState extends State<_MarqueeTechTile> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: _hovered ? AppColors.primaryAccentSoft : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            TechLogoIcon(name: widget.name, size: 24),
            const SizedBox(height: 6),
            Text(
              widget.name,
              style: AppTypography.labelSmall.copyWith(
                fontSize: 11.5,
                color: _hovered ? AppColors.primaryText : AppColors.secondaryText,
                fontWeight: _hovered ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PauseButton extends StatefulWidget {
  const _PauseButton({required this.isPaused, required this.onTap});

  final bool isPaused;
  final VoidCallback onTap;

  @override
  State<_PauseButton> createState() => _PauseButtonState();
}

class _PauseButtonState extends State<_PauseButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: widget.isPaused ? 'Resume tech marquee' : 'Pause tech marquee',
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: _hovered
                  ? AppColors.primaryAccentSoft
                  : AppColors.background.withValues(alpha: 0.8),
              shape: BoxShape.circle,
              border: Border.all(
                color: _hovered
                    ? AppColors.cyanAccent
                    : AppColors.primaryAccent.withValues(alpha: 0.45),
              ),
            ),
            child: Icon(
              widget.isPaused ? Icons.play_arrow_rounded : Icons.pause_rounded,
              size: 18,
              color: AppColors.primaryText,
            ),
          ),
        ),
      ),
    );
  }
}

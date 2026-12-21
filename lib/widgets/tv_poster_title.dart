import 'dart:async';

import 'package:flutter/material.dart';

import '../focus/card_focus_scope.dart';
import '../services/device_performance.dart';
import '../services/settings_service.dart';
import '../utils/platform_detector.dart';
import 'settings_builder.dart';

/// Scrolls clipped synopsis text after a short dwell, without growing its slot.
class TvSynopsis extends ScrollingTitle {
  TvSynopsis(String text, {super.key, required int maxLines, TextStyle? style, Key? textKey, super.enabled})
    : super(
        vertical: true,
        scrollKey: const ValueKey('tv-synopsis-scroll'),
        title: Text(text, key: textKey, maxLines: maxLines, overflow: TextOverflow.ellipsis, style: style),
      );

  @override
  Widget build(BuildContext context) => PlatformDetector.isTV() ? super.build(context) : title;
}

/// Reveals a clipped title while the poster has focus, without resizing it.
class TvPosterTitle extends StatelessWidget {
  const TvPosterTitle({super.key, required this.title, this.unfocusedText});

  final Text title;
  final String? unfocusedText;

  @override
  Widget build(BuildContext context) {
    if (CardFocusScope.maybeOf(context) != true) {
      final short = unfocusedText;
      if (short == null || short == title.data) return title;
      return Text(
        short,
        style: title.style,
        textAlign: title.textAlign,
        maxLines: title.maxLines,
        overflow: title.overflow,
        semanticsLabel: title.data,
      );
    }
    return ScrollingTitle(
      title: title,
      scrollKey: const ValueKey('tv-poster-title-scroll'),
      repeat: true,
      focusedPoster: true,
    );
  }
}

/// Reveals an overflowing label. Only horizontal titles can repeat.
class ScrollingTitle extends StatelessWidget {
  const ScrollingTitle({
    super.key,
    required this.title,
    this.scrollKey,
    this.vertical = false,
    this.enabled = true,
    this.repeat = false,
    this.focusedPoster = false,
    this.onRevealed,
  });

  final Text title;
  final Key? scrollKey;
  final bool vertical;
  final bool enabled;
  final bool repeat;
  final bool focusedPoster;
  final VoidCallback? onRevealed;

  @override
  Widget build(BuildContext context) {
    if (!enabled ||
        title.data == null ||
        SettingsService.instanceOrNull == null ||
        MediaQuery.disableAnimationsOf(context) ||
        MediaQuery.accessibleNavigationOf(context) ||
        !TickerMode.valuesOf(context).enabled ||
        ModalRoute.isCurrentOf(context) == false) {
      return title;
    }

    // A focused caption reveals text, even when decorative effects are reduced.
    if (focusedPoster) return _scrollingTitle();
    return SettingsBuilder(
      prefs: const [SettingsService.visualEffects, SettingsService.fireStickMode],
      builder: (context) {
        final effects = context.settingsRead(SettingsService.visualEffects);
        final fireStick = context.settingsRead(SettingsService.fireStickMode);
        if (effects == VisualEffectsSetting.reduced ||
            (fireStick && !(vertical && effects == VisualEffectsSetting.full))) {
          return title;
        }
        return _scrollingTitle();
      },
    );
  }

  Widget _scrollingTitle() {
    return LayoutBuilder(
      builder: (context, bounds) {
        if (!bounds.hasBoundedWidth || bounds.maxWidth <= 0) return title;
        final direction = Directionality.of(context);
        final text = title.data!;
        final span = TextSpan(text: text, style: DefaultTextStyle.of(context).style.merge(title.style));
        final painter = TextPainter(
          text: span,
          textDirection: direction,
          textScaler: MediaQuery.textScalerOf(context),
          locale: Localizations.maybeLocaleOf(context),
          maxLines: title.maxLines,
          ellipsis: '…',
        )..layout(maxWidth: bounds.maxWidth);
        final clipped = painter.didExceedMaxLines;
        if (!clipped) {
          painter.dispose();
          return title;
        }
        if (vertical) {
          final height = painter.height;
          final lineHeight = painter.preferredLineHeight;
          painter.dispose();
          return SizedBox(
            height: height,
            child: DelayedRevealScroll(
              key: ValueKey((text, bounds.maxWidth, height, direction)),
              scrollKey: scrollKey,
              pixelsPerSecond: lineHeight / 1.65,
              child: Text(text, style: title.style, key: title.key),
            ),
          );
        }

        final line = text.replaceAll(RegExp(r'[\r\n]+'), ' ');
        painter
          ..text = TextSpan(text: line, style: span.style)
          ..maxLines = 1
          ..ellipsis = null
          ..layout();
        final distance = painter.width - bounds.maxWidth;
        painter.dispose();
        if (distance <= 0) return title;

        return _TitleScroll(
          key: ValueKey((line, direction, distance, repeat)),
          title: title,
          line: line,
          distance: distance,
          direction: direction,
          scrollKey: scrollKey,
          repeat: repeat,
          delayMs: onRevealed != null
              ? 0
              : repeat && !focusedPoster
              ? 1500
              : 700,
          onRevealed: onRevealed,
        );
      },
    );
  }
}

class _TitleScroll extends StatefulWidget {
  const _TitleScroll({
    super.key,
    required this.title,
    required this.line,
    required this.distance,
    required this.direction,
    required this.scrollKey,
    required this.repeat,
    required this.delayMs,
    this.onRevealed,
  });

  final Text title;
  final String line;
  final double distance;
  final TextDirection direction;
  final Key? scrollKey;
  final bool repeat;
  final int delayMs;
  final VoidCallback? onRevealed;

  @override
  State<_TitleScroll> createState() => _TitleScrollState();
}

class _TitleScrollState extends State<_TitleScroll> {
  Timer? _endPause;
  int _cycle = 0;

  @override
  void dispose() {
    _endPause?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final delayMs = widget.delayMs;
    final travelMs = (widget.distance / 36 * 1000).ceil();
    return TweenAnimationBuilder<double>(
      key: ValueKey(_cycle),
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: delayMs + travelMs),
      onEnd: !widget.repeat
          ? widget.onRevealed
          : () {
              _endPause = Timer(const Duration(seconds: 3), () => setState(() => _cycle++));
            },
      child: ExcludeSemantics(child: Text(widget.line, style: widget.title.style, maxLines: 1, softWrap: false)),
      builder: (context, progress, child) {
        final traveled = (progress * (delayMs + travelMs) - delayMs).clamp(0, travelMs) / travelMs;
        if (traveled == 0) return widget.title;
        return Stack(
          children: [
            Visibility.maintain(visible: false, child: widget.title),
            Positioned.fill(
              child: RepaintBoundary(
                child: ClipRect(
                  child: OverflowBox(
                    alignment: AlignmentDirectional.topStart,
                    maxWidth: double.infinity,
                    child: Transform.translate(
                      key: widget.scrollKey,
                      offset: Offset(widget.distance * traveled * (widget.direction == TextDirection.ltr ? -1 : 1), 0),
                      child: child,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class DelayedRevealScroll extends StatefulWidget {
  const DelayedRevealScroll({
    super.key,
    required this.child,
    required this.scrollKey,
    required this.pixelsPerSecond,
    this.axis = Axis.vertical,
  });

  final Widget child;
  final Axis axis;
  final Key? scrollKey;
  final double pixelsPerSecond;

  @override
  State<DelayedRevealScroll> createState() => _DelayedRevealScrollState();
}

class _DelayedRevealScrollState extends State<DelayedRevealScroll> {
  final _controller = ScrollController(keepScrollOffset: false);
  Timer? _dwell;

  @override
  void initState() {
    super.initState();
    _dwell = Timer(const Duration(seconds: 3), () => unawaited(_reveal()));
  }

  Future<void> _reveal() async {
    if (!_controller.hasClients || !TickerMode.valuesOf(context).enabled || ModalRoute.isCurrentOf(context) == false) {
      return;
    }
    final distance = _controller.position.maxScrollExtent;
    if (distance <= 0) return;
    await _controller.animateTo(
      distance,
      duration: Duration(milliseconds: (1000 * distance / widget.pixelsPerSecond).ceil()),
      curve: Curves.linear,
    );
    if (!mounted) return;
    _dwell = Timer(const Duration(seconds: 4), () {
      if (_controller.hasClients) _controller.jumpTo(0);
    });
  }

  @override
  void dispose() {
    _dwell?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    key: widget.scrollKey,
    scrollDirection: widget.axis,
    controller: _controller,
    primary: false,
    physics: const NeverScrollableScrollPhysics(),
    child: widget.child,
  );
}

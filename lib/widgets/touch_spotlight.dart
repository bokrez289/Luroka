import 'dart:async';

import 'package:flutter/material.dart';

import '../i18n/strings.g.dart';
import '../media/media_item.dart';
import '../media/media_server_client.dart';
import '../services/settings_service.dart';
import '../services/device_performance.dart';
import '../utils/platform_detector.dart';
import 'library_overview_preview.dart';
import 'media_grid_delegate.dart';
import 'settings_builder.dart';

int touchPosterColumns(
  BuildContext context,
  double width, {
  bool split = false,
  Pref<int> sizePref = SettingsService.libraryDensity,
}) {
  final geometry = MediaGridGeometry.resolve(
    context: context,
    crossAxisExtent: width,
    density: SettingsService.instance.read(sizePref),
    fullBleedImage: true,
    minPosterWidth: MediaQuery.textScalerOf(context).scale(82),
  );
  return geometry.columnCount.clamp(1, split ? 5 : 10);
}

/// Swipe and idle rotation share a single selection with the gallery and its actions.
class TouchSpotlightCarousel extends StatefulWidget {
  const TouchSpotlightCarousel({
    super.key,
    required this.child,
    required this.index,
    required this.count,
    required this.onChanged,
    required this.active,
    this.pinned = false,
    this.gallery,
  });

  final TouchSpotlight child;
  final int index, count;
  final ValueChanged<int> onChanged;
  final bool active, pinned;
  final ScrollController? gallery;

  @override
  State<TouchSpotlightCarousel> createState() => _TouchSpotlightCarouselState();
}

class _TouchSpotlightCarouselState extends State<TouchSpotlightCarousel> with WidgetsBindingObserver {
  Timer? _timer;
  ScrollPosition? _scroll;
  bool _touching = false;
  bool _motion = false;
  bool _current = false;
  bool _foreground = true;
  double _drag = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    widget.gallery?.addListener(_schedule);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _current = TickerMode.valuesOf(context).enabled && ModalRoute.isCurrentOf(context) != false;
    _motion =
        !MediaQuery.disableAnimationsOf(context) &&
        !MediaQuery.accessibleNavigationOf(context) &&
        SettingsService.instance.read(SettingsService.visualEffects) != VisualEffectsSetting.reduced;
    _scroll?.removeListener(_schedule);
    _scroll = Scrollable.maybeOf(context, axis: Axis.vertical)?.position;
    _scroll?.addListener(_schedule);
    _schedule();
  }

  @override
  void didUpdateWidget(TouchSpotlightCarousel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.gallery != oldWidget.gallery) {
      oldWidget.gallery?.removeListener(_schedule);
      widget.gallery?.addListener(_schedule);
    }
    if (widget.index != oldWidget.index ||
        widget.count != oldWidget.count ||
        widget.active != oldWidget.active ||
        widget.pinned != oldWidget.pinned ||
        widget.child.item.globalKey != oldWidget.child.item.globalKey) {
      _schedule();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _foreground = state == AppLifecycleState.resumed;
    _schedule();
  }

  void _schedule() {
    _timer?.cancel();
    if (!_foreground || !_motion || !_current || _touching || !widget.active || widget.pinned || widget.count < 2) {
      return;
    }
    _timer = Timer(const Duration(seconds: 10), () {
      final box = context.findRenderObject();
      if (box is! RenderBox || !box.attached || !box.hasSize || _scroll?.isScrollingNotifier.value == true) return;
      final center = box.localToGlobal(box.size.center(Offset.zero));
      if (!(Offset.zero & MediaQuery.sizeOf(context)).contains(center)) return;
      if (_scroll != null && _scroll!.pixels > box.size.height / 2) return;
      _move(1);
    });
  }

  void _move(int step) {
    if (widget.count > 1 && widget.active) widget.onChanged((widget.index + step) % widget.count);
    _schedule();
  }

  void _touch(bool down) {
    _touching = down;
    _schedule();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _scroll?.removeListener(_schedule);
    widget.gallery?.removeListener(_schedule);
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final multiple = widget.count > 1;
    final colors = Theme.of(context).colorScheme;
    final dots = widget.count.clamp(1, 7);
    final first = (widget.index - dots ~/ 2).clamp(0, widget.count - dots);
    return Listener(
      onPointerDown: (_) => _touch(true),
      onPointerUp: (_) => _touch(false),
      onPointerCancel: (_) => _touch(false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onHorizontalDragStart: multiple ? (_) => _drag = 0 : null,
        onHorizontalDragUpdate: multiple ? (d) => _drag += d.delta.dx : null,
        onHorizontalDragEnd: multiple
            ? (d) {
                final velocity = d.primaryVelocity ?? 0;
                if (_drag.abs() < 30 && velocity.abs() < 280) return;
                final left = (velocity.abs() >= 280 ? velocity : _drag) < 0;
                _move(left == (Directionality.of(context) == TextDirection.ltr) ? 1 : -1);
              }
            : null,
        child: Column(
          children: [
            Expanded(
              child: AnimatedSwitcher(
                duration: _motion ? const Duration(milliseconds: 320) : Duration.zero,
                switchInCurve: Curves.easeOut,
                switchOutCurve: Curves.easeIn,
                layoutBuilder: (current, old) => Stack(
                  fit: StackFit.expand,
                  children: [
                    for (final previous in old) IgnorePointer(child: ExcludeSemantics(child: previous)),
                    ?current,
                  ],
                ),
                child: KeyedSubtree(key: ValueKey(widget.child.item.globalKey), child: widget.child),
              ),
            ),
            if (multiple)
              Semantics(
                value: '${widget.index + 1} / ${widget.count}',
                increasedValue: '${(widget.index + 1) % widget.count + 1} / ${widget.count}',
                decreasedValue: '${(widget.index - 1) % widget.count + 1} / ${widget.count}',
                onIncrease: () => _move(1),
                onDecrease: () => _move(-1),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (int i = first; i < first + dots; i++)
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 3, vertical: 6),
                        width: i == widget.index ? 17 : 5,
                        height: 5,
                        decoration: BoxDecoration(
                          color: i == widget.index ? colors.primary : colors.outline,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    if (widget.count > dots)
                      Padding(
                        padding: const EdgeInsetsDirectional.only(start: 6),
                        child: ExcludeSemantics(
                          child: Text(
                            '${widget.index + 1} / ${widget.count}',
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Keep the action targets tied to the selected library copy, even while
/// the image and metadata are being enriched.
class TouchSpotlight extends StatelessWidget {
  const TouchSpotlight({
    super.key,
    required this.item,
    required this.client,
    required this.onDetails,
    this.artwork,
    this.onPlay,
    this.status,
    this.favorite = false,
    this.centered = false,
    this.onRequest,
  });

  final MediaItem item;
  final MediaItem? artwork;
  final MediaServerClient? client;
  final VoidCallback onDetails;
  final VoidCallback? onPlay;
  final Widget? status;
  final VoidCallback? onRequest;
  final bool favorite, centered;

  @override
  Widget build(BuildContext context) {
    final wide = PlatformDetector.isLandscapeTablet(context);
    final details = Text(t.tonight.details, maxLines: 1, overflow: TextOverflow.ellipsis);
    final primary = onPlay ?? onRequest;
    return SettingsBuilder(
      prefs: const [SettingsService.hideSpoilers, SettingsService.posterRating, SettingsService.posterDetails],
      builder: (context) => LibraryOverviewPreview(
        item: item,
        artwork: artwork,
        client: client,
        hideSpoilers: SettingsService.instance.read(SettingsService.hideSpoilers),
        favorites: favorite && wide,
        search: !wide,
        centered: centered && !wide,
        showSynopsis: wide,
        actions: Column(
          crossAxisAlignment: centered && !wide ? CrossAxisAlignment.center : CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            ?status,
            if (status != null) const SizedBox(height: 10),
            Row(
              mainAxisAlignment: centered && !wide ? MainAxisAlignment.center : MainAxisAlignment.start,
              children: [
                if (primary != null) ...[
                  Flexible(
                    child: FilledButton.icon(
                      onPressed: primary,
                      icon: Icon(onPlay == null ? Icons.add : Icons.play_arrow_rounded),
                      label: Text(
                        onPlay == null ? t.seerr.request : t.common.play,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                ],
                Flexible(
                  child: primary == null
                      ? FilledButton.icon(onPressed: onDetails, icon: const Icon(Icons.info_outline), label: details)
                      : OutlinedButton.icon(onPressed: onDetails, icon: const Icon(Icons.info_outline), label: details),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

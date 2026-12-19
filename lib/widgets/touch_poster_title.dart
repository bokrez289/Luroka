import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import '../media/media_item.dart';
import '../services/device_performance.dart';
import '../services/settings_service.dart';
import 'media_card.dart';
import 'tv_poster_title.dart';

/// One idle sequence for the page, including its independently scrolling shelves.
class TouchPosterTitle extends StatefulWidget {
  const TouchPosterTitle({super.key, required this.title});
  final Text title;

  static final _pages = Expando<_Marquee>();

  static void prioritize(BuildContext context, String itemKey) {
    final route = ModalRoute.of(context);
    if (route != null) _pages[route]?.restart(preferred: itemKey);
  }

  @override
  State<TouchPosterTitle> createState() => _TouchPosterTitleState();
}

class _TouchPosterTitleState extends State<TouchPosterTitle> {
  _Marquee? page;
  late List<ScrollableState> scrollables;
  late Set<ScrollPosition> positions;
  MediaCardState? card;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    page?.remove(this);
    page = null;
    final route = ModalRoute.of(context);
    if (route == null ||
        !route.isCurrent ||
        !TickerMode.valuesOf(context).enabled ||
        MediaQuery.disableAnimationsOf(context) ||
        MediaQuery.accessibleNavigationOf(context)) {
      return;
    }
    card = context.findAncestorStateOfType<MediaCardState>();
    scrollables = [];
    for (var s = Scrollable.maybeOf(context); s != null; s = Scrollable.maybeOf(s.context)) {
      scrollables.add(s);
    }
    if (scrollables.isEmpty) return;
    positions = {for (final s in scrollables) s.position};
    page = TouchPosterTitle._pages[route] ??= _Marquee();
    page!.add(this);
  }

  @override
  void didUpdateWidget(TouchPosterTitle oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.title.data != widget.title.data) page?.restart();
  }

  @override
  void dispose() {
    page?.remove(this);
    super.dispose();
  }

  void refresh() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) => page?.active == this
      ? ScrollingTitle(
          title: widget.title,
          scrollKey: const ValueKey('touch-poster-title-scroll'),
          onRevealed: () => page?.finish(this),
        )
      : widget.title;
}

class _Marquee {
  final _titles = <_TouchPosterTitleState>{};
  final _listeners = <ScrollPosition, int>{};
  final _queue = <_TouchPosterTitleState>[];
  _TouchPosterTitleState? active;
  Timer? _timer;
  String? _preferred;

  void add(_TouchPosterTitleState title) {
    _titles.add(title);
    for (final p in title.positions) {
      if (!_listeners.containsKey(p)) p.isScrollingNotifier.addListener(_scrollChanged);
      _listeners[p] = (_listeners[p] ?? 0) + 1;
    }
    if (active == null && _timer == null) _scrollChanged();
  }

  void remove(_TouchPosterTitleState title) {
    _titles.remove(title);
    _queue.remove(title);
    for (final p in title.positions) {
      if (_listeners[p] == 1) {
        p.isScrollingNotifier.removeListener(_scrollChanged);
        _listeners.remove(p);
      } else {
        _listeners[p] = _listeners[p]! - 1;
      }
    }
    if (active == title || _titles.isEmpty) {
      active = null;
      restart();
    }
  }

  void _scrollChanged() => restart();

  void restart({String? preferred}) {
    _timer?.cancel();
    _timer = null;
    _preferred = preferred;
    _queue.clear();
    final previous = active;
    active = null;
    if (previous != null) {
      scheduleMicrotask(previous.refresh);
    }
    if (_titles.isEmpty || _listeners.keys.any((p) => p.isScrollingNotifier.value)) return;
    _timer = Timer(const Duration(seconds: 1), _chooseRow);
  }

  void _chooseRow() {
    _timer = null;
    final settings = SettingsService.instanceOrNull;
    if (settings == null ||
        settings.read(SettingsService.visualEffects) == VisualEffectsSetting.reduced ||
        settings.read(SettingsService.fireStickMode)) {
      return;
    }
    final candidates = <({_TouchPosterTitleState title, Rect rect, double score})>[];
    // Measure only at rest. The paragraph already knows whether it was truncated.
    for (final title in _titles) {
      final label = title.context.findRenderObject();
      if (label is! RenderParagraph || !label.attached || !label.hasSize || !label.didExceedMaxLines) continue;
      final box = title.card?.context.findRenderObject() ?? label;
      if (box is! RenderBox || !box.hasSize || box.size.isEmpty) continue;
      final rect = box.localToGlobal(Offset.zero) & box.size;
      var viewport = Offset.zero & MediaQuery.sizeOf(title.context);
      for (final scrollable in title.scrollables) {
        final view = scrollable.context.findRenderObject();
        if (view is RenderBox && view.hasSize) {
          viewport = viewport.intersect(view.localToGlobal(Offset.zero) & view.size);
        }
      }
      final visible = rect.intersect(viewport);
      if (visible.isEmpty ||
          visible.width < rect.width * .9 ||
          !viewport.contains(label.localToGlobal(label.size.center(Offset.zero)))) {
        continue;
      }
      final item = title.card?.widget.item;
      final preferred = _preferred != null && item is MediaItem && item.globalKey == _preferred;
      final score = preferred
          ? 3.0
          : visible.height / rect.height - (rect.center.dy - viewport.center.dy).abs() / viewport.height * .1;
      candidates.add((title: title, rect: rect, score: score));
    }
    _preferred = null;
    if (candidates.isEmpty) return;
    final best = candidates.reduce((a, b) => a.score >= b.score ? a : b);
    candidates.sort((a, b) => a.rect.left.compareTo(b.rect.left));
    _queue.addAll([
      for (final c in candidates)
        if ((c.rect.top - best.rect.top).abs() < 5) c.title,
    ]);
    if (best.score == 3) {
      _queue.remove(best.title);
      _queue.insert(0, best.title);
    }
    _next();
  }

  void _next() {
    _timer = null;
    final previous = active;
    active = _queue.isEmpty ? null : _queue.removeAt(0);
    previous?.refresh();
    active?.refresh();
  }

  void finish(_TouchPosterTitleState title) {
    if (title == active) _timer = Timer(const Duration(milliseconds: 900), _next);
  }
}

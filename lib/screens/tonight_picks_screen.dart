import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../focus/focusable_wrapper.dart';
import '../focus/input_mode_tracker.dart';
import '../i18n/strings.g.dart';
import '../media/media_item.dart';
import '../media/media_server_client.dart';
import '../media/tonight_picks.dart';
import '../profiles/active_profile_provider.dart';
import '../providers/hidden_libraries_provider.dart';
import '../providers/multi_server_provider.dart';
import '../providers/watch_state_store.dart';
import '../theme/luroka_motion.dart';
import '../utils/media_image_helper.dart';
import '../utils/media_server_http_client.dart';
import '../widgets/app_menu.dart';
import '../widgets/dialog_action_button.dart';
import '../widgets/focusable_list_tile.dart';
import '../widgets/focused_scroll_scaffold.dart';
import '../widgets/optimized_media_image.dart';

class TonightPicksScreen extends StatefulWidget {
  const TonightPicksScreen({
    super.key,
    required this.load,
    required this.loadGenres,
    required this.isCurrent,
    required this.visible,
    required this.resolveClient,
    required this.onDetails,
    required this.onPlay,
  });

  final Future<({List<MediaItem> items, bool incomplete})> Function(AbortController, Set<String> genres) load;
  final Future<Map<String, String>> Function() loadGenres;
  final bool Function() isCurrent;
  final bool Function(MediaItem) visible;
  final MediaServerClient? Function(MediaItem) resolveClient;
  final ValueChanged<MediaItem> onDetails;
  final Future<void> Function(MediaItem) onPlay;

  @override
  State<TonightPicksScreen> createState() => _TonightPicksScreenState();
}

class _TonightPicksScreenState extends State<TonightPicksScreen> {
  static const _times = [null, 60, 90, 120];
  static const _ink = Color(0xFF10111B);
  static const _paper = Color(0xFFF4EFF7);
  static const _muted = Color(0xFFD4C8DC);
  static const _rose = Color(0xFFFFB8DB);

  AbortController? _request;
  final _items = <String, MediaItem>{};
  final _dismissed = <MediaItem>[];
  List<MediaItem?> _kept = [null, null, null];
  final _featured = ValueNotifier(0);
  int? _minutes;
  Set<String> _genres = const {};
  Map<String, String> _genreNames = const {};
  TonightAnimation _animation = TonightAnimation.include;
  bool _loading = true;
  bool _incomplete = false;
  bool _loadingGenres = false;
  bool _playing = false;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  @override
  void dispose() {
    _request?.abort();
    _featured.dispose();
    super.dispose();
  }

  Future<bool> _load({bool append = false}) async {
    _request?.abort();
    final request = _request = AbortController();
    setState(() {
      _loading = true;
      if (!append) _items.clear();
    });
    try {
      final result = await widget.load(request, _genres);
      if (!mounted || request.isAborted) return false;
      setState(() {
        for (final item in result.items) {
          _items[item.globalKey] = item;
        }
        _incomplete = result.incomplete;
        _loading = false;
      });
      return true;
    } catch (_) {
      if (!mounted || request.isAborted) return false;
      setState(() {
        _incomplete = true;
        _loading = false;
      });
      return false;
    }
  }

  List<MediaItem> _pool(WatchStateStore? watch) => filterTonightPicks(
    _items.values.where(widget.visible).map((item) => watch?.apply(item) ?? item),
    maxMinutes: _minutes,
    genres: _genres,
    animation: _animation,
    dismissed: _dismissed,
  );

  List<MediaItem?> _shortlist(List<MediaItem> pool) {
    final byKey = {for (final item in pool) item.globalKey: item};
    final slots = [for (final item in _kept) byKey[item?.globalKey]];
    for (var slot = 0; slot < slots.length; slot++) {
      slots[slot] ??= nextTonightPick(pool, slots.nonNulls, _genres);
    }
    return slots;
  }

  void _resetSlots() {
    _kept = [null, null, null];
    _featured.value = 0;
  }

  Future<void> _swap(int slot, List<MediaItem?> slots, List<MediaItem> pool) async {
    if (_loading || !widget.isCurrent()) return;
    final previous = slots[slot]!;
    final keptKeys = slots.nonNulls.map((item) => item.globalKey).toSet();
    MediaItem? findReplacement(List<MediaItem> candidates) => nextTonightPick(
      candidates.where((item) => item.globalKey != previous.globalKey),
      candidates.where((item) => item.globalKey != previous.globalKey && keptKeys.contains(item.globalKey)),
      _genres,
    );
    var replacement = findReplacement(pool);
    if (replacement == null && _incomplete) {
      final filters = (_minutes, _genres, _animation);
      setState(() => _kept = slots);
      if (!await _load(append: true) || !mounted || !widget.isCurrent()) return;
      if (filters != (_minutes, _genres, _animation)) return;
      replacement = findReplacement(_pool(context.read<WatchStateStore?>()));
    }
    if (replacement == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(_incomplete ? t.tonight.noSampleMatches : t.tonight.noMore)));
      return;
    }
    setState(() {
      _dismissed.add(previous);
      _kept = [...slots]..[slot] = replacement;
    });
  }

  Future<void> _play(MediaItem item) async {
    if (_playing || !widget.isCurrent() || !widget.visible(item)) return;
    _playing = true;
    try {
      await widget.onPlay(item);
    } finally {
      _playing = false;
    }
  }

  void _details(MediaItem item) {
    if (widget.isCurrent() && widget.visible(item)) widget.onDetails(item);
  }

  String _duration(int minutes) => t.tonight.minutes(value: minutes);
  String _timeLabel(int? minutes) => minutes == null ? t.tonight.anyLength : _duration(minutes);

  String? _runtime(MediaItem item) {
    final duration = item.durationMs;
    return duration == null || duration <= 0 ? null : _duration((duration / 60000).ceil());
  }

  void _setTime(int? minutes) {
    if (_minutes == minutes || !widget.isCurrent()) return;
    setState(() {
      _minutes = minutes;
      _resetSlots();
    });
  }

  Future<void> _chooseTime(BuildContext anchor) async {
    final value = await showAdaptiveAppMenu<int>(
      anchor,
      anchorRect: _anchorRect(anchor),
      title: t.tonight.length,
      focusFirstItem: true,
      entries: [
        for (final minutes in _times)
          AppMenuItem(value: minutes ?? 0, label: _timeLabel(minutes), selected: _minutes == minutes),
      ],
    );
    if (mounted && value != null) _setTime(value == 0 ? null : value);
  }

  Rect _anchorRect(BuildContext context) {
    final box = context.findRenderObject()! as RenderBox;
    return box.localToGlobal(Offset.zero) & box.size;
  }

  String _animationLabel(TonightAnimation value) => switch (value) {
    TonightAnimation.include => t.tonight.includeAnimation,
    TonightAnimation.exclude => t.tonight.noAnimation,
    TonightAnimation.only => t.tonight.animationOnly,
  };

  Future<void> _chooseAnimation(BuildContext anchor) async {
    final value = await showAdaptiveAppMenu<TonightAnimation>(
      anchor,
      anchorRect: _anchorRect(anchor),
      title: t.tonight.animation,
      focusFirstItem: true,
      entries: [
        for (final option in TonightAnimation.values)
          AppMenuItem(value: option, label: _animationLabel(option), selected: option == _animation),
      ],
    );
    if (!mounted || !widget.isCurrent() || value == null || value == _animation) return;
    setState(() {
      _animation = value;
      _resetSlots();
    });
  }

  Future<void> _chooseGenres() async {
    if (_loadingGenres) return;
    setState(() => _loadingGenres = true);
    String? message;
    try {
      _genreNames = {..._genreNames, ...await widget.loadGenres()};
      if (_genreNames.isEmpty) message = t.tonight.noGenres;
    } catch (_) {
      message = t.tonight.genreFailed;
    } finally {
      if (mounted) setState(() => _loadingGenres = false);
    }
    if (!mounted || !widget.isCurrent() || ModalRoute.of(context)?.isCurrent != true) return;
    final entries = _genreNames.entries.toList()..sort((a, b) => a.key.compareTo(b.key));
    final pending = {..._genres};
    final keyboard = InputModeTracker.isKeyboardMode(context, listen: false);
    final result = await showDialog<Set<String>>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, update) => AlertDialog(
          title: Text(t.tonight.genres),
          scrollable: true,
          content: SizedBox(
            width: 360,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(message ?? t.tonight.matchAnyGenre),
                if (entries.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  FocusableCheckboxListTile(
                    title: Text(t.tonight.anyGenre),
                    autofocus: keyboard,
                    value: pending.isEmpty,
                    onChanged: (_) => update(pending.clear),
                  ),
                  for (final entry in entries)
                    FocusableCheckboxListTile(
                      title: Text(entry.value),
                      value: pending.contains(entry.key),
                      onChanged: (value) => update(() {
                        if (value == true) {
                          pending.add(entry.key);
                        } else {
                          pending.remove(entry.key);
                        }
                      }),
                    ),
                ],
              ],
            ),
          ),
          actions: [
            DialogActionButton(label: t.common.cancel, onPressed: () => Navigator.pop(context)),
            DialogActionButton(
              label: t.common.save,
              autofocus: keyboard && entries.isEmpty,
              isPrimary: true,
              onPressed: () => Navigator.pop(context, pending),
            ),
          ],
        ),
      ),
    );
    if (!mounted || !widget.isCurrent() || result == null || setEquals(result, _genres)) return;
    _genres = result;
    _resetSlots();
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<ActiveProfileProvider?>();
    context.watch<HiddenLibrariesProvider?>();
    context.watch<MultiServerProvider?>();
    final watch = context.watch<WatchStateStore?>();
    final current = widget.isCurrent();
    final pool = current ? _pool(watch) : const <MediaItem>[];
    final slots = _shortlist(pool);
    final count = slots.nonNulls.length;
    final hasMore = pool.length > count;
    return FocusedScrollScaffold(
      title: Text(t.tonight.title),
      slivers: [
        SliverSafeArea(
          top: false,
          bottom: false,
          sliver: SliverToBoxAdapter(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1400),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 22),
                  child: LayoutBuilder(
                    builder: (_, bounds) {
                      final wide = bounds.maxWidth >= 740;
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (current) ...[_filters(compact: bounds.maxWidth < 520), const SizedBox(height: 14)],
                          if (!current)
                            Text(t.tonight.unavailable)
                          else if (count > 0)
                            ValueListenableBuilder(
                              valueListenable: _featured,
                              builder: (_, featured, _) {
                                final activeSlot = slots[featured] != null
                                    ? featured
                                    : slots.indexWhere((item) => item != null);
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.stretch,
                                  children: [
                                    _hero(
                                      slots[activeSlot]!,
                                      height: wide ? (bounds.maxWidth * .30).clamp(280, 430).toDouble() : 360,
                                      wide: wide,
                                      onSwap: () => unawaited(_swap(activeSlot, slots, pool)),
                                    ),
                                    const SizedBox(height: 12),
                                    _shortlistView(slots, activeSlot, wide, hasMore, pool),
                                  ],
                                );
                              },
                            ),
                          if (current && count == 0 && !_loading)
                            Text(_incomplete ? t.tonight.noSampleMatches : t.tonight.noMatches),
                          if (_loading)
                            const Padding(
                              padding: EdgeInsets.all(14),
                              child: Center(child: CircularProgressIndicator()),
                            )
                          else if (current && _incomplete && (count < 3 || !hasMore))
                            Padding(
                              padding: const EdgeInsets.only(top: 10),
                              child: Align(
                                alignment: AlignmentDirectional.centerStart,
                                child: _action(t.tonight.newSample, Icons.refresh_rounded, () {
                                  setState(() => _kept = slots);
                                  unawaited(_load(append: true));
                                }),
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _filters({required bool compact}) {
    final names = _genres.map((key) => _genreNames[key] ?? key);
    final genreLabel = _genres.isEmpty
        ? (compact ? t.tonight.genres : t.tonight.anyGenre)
        : _genres.length <= 2
        ? names.join(' / ')
        : '${names.take(2).join(' / ')} +${_genres.length - 2}';
    return Wrap(
      spacing: compact ? 6 : 8,
      runSpacing: 8,
      children: [
        if (compact)
          Builder(
            builder: (anchor) => _action(
              _minutes == null ? t.tonight.anyLength : t.tonight.upTo(value: _duration(_minutes!)),
              Icons.schedule_rounded,
              () => unawaited(_chooseTime(anchor)),
              menu: true,
            ),
          )
        else
          for (final minutes in _times)
            _action(
              _timeLabel(minutes),
              minutes == _minutes ? Icons.check_rounded : null,
              () => _setTime(minutes),
              checked: minutes == _minutes,
            ),
        _action(
          _loadingGenres ? t.common.loading : genreLabel,
          compact ? null : Icons.theaters_outlined,
          () => unawaited(_chooseGenres()),
          menu: true,
        ),
        Builder(
          builder: (anchor) => _action(
            compact && _animation == TonightAnimation.include ? t.tonight.animation : _animationLabel(_animation),
            compact ? null : Icons.animation_rounded,
            () => unawaited(_chooseAnimation(anchor)),
            menu: true,
          ),
        ),
      ],
    );
  }

  Widget _hero(MediaItem item, {required bool wide, required double height, required VoidCallback onSwap}) {
    final motion = LurokaMotion.of(context, LurokaMotion.scene);
    final art = item.resolvedBackdropPaths.firstOrNull ?? item.thumbPath;
    final duration = item.durationMs;
    final spare = _minutes == null || duration == null ? null : (_minutes! * 60000 - duration) ~/ 60000;
    final matchingGenre = item.genres?.where((genre) => _genres.contains(tonightGenreKey(genre))).firstOrNull;
    final metadata = [if (item.year != null) '${item.year}', ?_runtime(item), ?matchingGenre].join('  ·  ');
    final textTheme = Theme.of(context).textTheme;
    final titleStyle = (wide ? textTheme.displaySmall : textTheme.headlineLarge)?.copyWith(
      color: _paper,
      fontWeight: FontWeight.w800,
      height: 1.04,
    );
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: ColoredBox(
        color: _ink,
        child: Stack(
          children: [
            Positioned.fill(
              child: AnimatedSwitcher(
                duration: motion,
                switchInCurve: LurokaMotion.curve,
                layoutBuilder: (current, previous) => Stack(fit: StackFit.expand, children: [...previous, ?current]),
                child: LayoutBuilder(
                  key: ValueKey((item.globalKey, art)),
                  builder: (_, bounds) {
                    if (!widget.visible(item) || art == null) return const SizedBox.shrink();
                    return OptimizedMediaImage(
                      client: widget.resolveClient(item),
                      imagePath: art,
                      width: bounds.maxWidth,
                      height: bounds.maxHeight,
                      imageType: ImageType.featureArt,
                      fit: BoxFit.cover,
                      alignment: wide
                          ? AlignmentDirectional.topEnd.resolve(Directionality.of(context))
                          : Alignment.topCenter,
                      fadeInDuration: motion,
                      placeholder: (_, _) => const SizedBox.shrink(),
                      errorWidget: (_, _, _) => const SizedBox.shrink(),
                    );
                  },
                ),
              ),
            ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: wide
                      ? const LinearGradient(
                          begin: AlignmentDirectional.centerStart,
                          end: AlignmentDirectional.centerEnd,
                          colors: [Color(0xF510111B), Color(0xEB10111B), Color(0x6610111B), Color(0x1010111B)],
                          stops: [0, .40, .71, 1],
                        )
                      : const LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0x1010111B), Color(0xA010111B), _ink],
                          stops: [0, .35, .89],
                        ),
                ),
              ),
            ),
            ConstrainedBox(
              constraints: BoxConstraints(minHeight: height),
              child: Align(
                alignment: AlignmentDirectional.bottomStart,
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: wide ? 460 : double.infinity),
                  child: Padding(
                    padding: EdgeInsets.all(wide ? 26 : 16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (spare != null && spare > 0) ...[
                          Text(
                            t.tonight.timeToSpare(duration: _duration(spare)),
                            style: const TextStyle(color: _rose),
                          ),
                          const SizedBox(height: 6),
                        ],
                        Text(item.displayTitle, maxLines: 2, overflow: TextOverflow.ellipsis, style: titleStyle),
                        if (metadata.isNotEmpty) ...[
                          const SizedBox(height: 6),
                          Text(metadata, style: const TextStyle(color: _muted)),
                        ],
                        if (item.summary case final summary? when summary.isNotEmpty) ...[
                          const SizedBox(height: 6),
                          Text(
                            summary,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: _paper),
                          ),
                        ],
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _action(
                              t.common.play,
                              Icons.play_arrow_rounded,
                              () => unawaited(_play(item)),
                              primary: true,
                              onHero: true,
                              key: const ValueKey('tonight-play'),
                            ),
                            _action(t.tonight.details, null, () => _details(item), onHero: true),
                            _action(t.tonight.swap, Icons.swap_horiz_rounded, onSwap, onHero: true),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _shortlistView(List<MediaItem?> slots, int selected, bool wide, bool hasMore, List<MediaItem> pool) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(t.tonight.shortlist, style: Theme.of(context).textTheme.titleMedium),
            if (hasMore)
              _action(
                pool.length - slots.nonNulls.length >= 3 ? t.tonight.more : t.activityStats.showMore,
                Icons.refresh_rounded,
                () => setState(() {
                  _dismissed.addAll(slots.nonNulls);
                  _resetSlots();
                }),
              ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var slot = 0; slot < slots.length; slot++) ...[
              if (slot != 0) const SizedBox(width: 8),
              Expanded(
                key: ValueKey(slot),
                child: slots[slot] == null ? const SizedBox.shrink() : _thumbnail(slots[slot]!, slot, selected, wide),
              ),
            ],
          ],
        ),
      ],
    );
  }

  Widget _thumbnail(MediaItem item, int slot, int selected, bool wide) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final active = selected == slot;
    final runtime = _runtime(item);
    final titleStyle = theme.textTheme.titleSmall!;
    final titleLineHeight = MediaQuery.textScalerOf(context).scale(titleStyle.fontSize!) * 1.35;
    final label = Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(minHeight: wide ? 0 : titleLineHeight * 2),
            child: Text(
              item.displayTitle,
              maxLines: wide ? 1 : 2,
              overflow: TextOverflow.ellipsis,
              style: titleStyle.copyWith(height: 1.35),
            ),
          ),
          if (runtime != null) Text(runtime, style: theme.textTheme.bodySmall),
        ],
      ),
    );
    final art = AspectRatio(
      aspectRatio: 16 / 9,
      child: LayoutBuilder(
        builder: (_, bounds) => OptimizedMediaImage(
          client: widget.resolveClient(item),
          imagePath: item.resolvedBackdropPaths.firstOrNull ?? item.thumbPath,
          width: bounds.maxWidth,
          height: bounds.maxHeight,
          imageType: ImageType.thumb,
          fit: BoxFit.cover,
          fadeInDuration: Duration.zero,
        ),
      ),
    );
    return _control(
      onFocus: (focused) {
        if (focused && mounted) _featured.value = slot;
      },
      onPress: () => _featured.value = slot,
      checked: active,
      color: active ? scheme.primaryContainer : scheme.surfaceContainerHigh,
      border: active ? BorderSide(color: scheme.primary.withValues(alpha: .75), width: 1.5) : BorderSide.none,
      child: wide
          ? Row(
              children: [
                SizedBox(width: 90, child: art),
                Expanded(child: label),
              ],
            )
          : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [art, label]),
    );
  }

  Widget _action(
    String label,
    IconData? icon,
    VoidCallback run, {
    bool primary = false,
    bool onHero = false,
    bool menu = false,
    bool? checked,
    Key? key,
  }) {
    final scheme = Theme.of(context).colorScheme;
    final color = onHero
        ? (primary ? _paper : const Color(0xFF272434))
        : (checked == true ? scheme.primaryContainer : scheme.surfaceContainerHigh);
    final ink = onHero ? (primary ? _ink : _paper) : (checked == true ? scheme.onPrimaryContainer : scheme.onSurface);
    return _control(
      key: key,
      onPress: run,
      checked: checked,
      color: color,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 44),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: menu ? 9 : 11, vertical: 9),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[Icon(icon, size: 17, color: ink), const SizedBox(width: 6)],
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: ink, fontWeight: FontWeight.w600),
                ),
              ),
              if (menu) ...[const SizedBox(width: 4), Icon(Icons.expand_more_rounded, size: 16, color: ink)],
            ],
          ),
        ),
      ),
    );
  }

  Widget _control({
    required Widget child,
    required VoidCallback onPress,
    required Color color,
    ValueChanged<bool>? onFocus,
    bool? checked,
    BorderSide border = BorderSide.none,
    Key? key,
  }) => FocusableWrapper(
    key: key,
    borderRadius: 8,
    disableScale: true,
    descendantsAreFocusable: false,
    onFocusChange: onFocus,
    onSelect: onPress,
    checked: checked,
    child: Material(
      color: color,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8), side: border),
      clipBehavior: Clip.antiAlias,
      child: InkWell(onTap: onPress, canRequestFocus: false, child: child),
    ),
  );
}

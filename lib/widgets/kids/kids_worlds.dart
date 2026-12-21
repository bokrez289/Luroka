import '../../i18n/kids_labels.dart';
import 'dart:math' show Random;
import '../../utils/media_server_http_client.dart' show AbortController;
import 'package:provider/provider.dart';
import '../../focus/card_focus_scope.dart';
import '../../screens/libraries/tv_library_posters.dart';
import '../../watch_together/providers/watch_together_provider.dart';
import '../../watch_together/widgets/join_session_dialog.dart';
import '../../providers/offline_mode_provider.dart';
import '../../screens/profile/parent_access.dart';
import 'family_choice.dart';
import '../../focus/key_event_utils.dart';
import '../optimized_media_image.dart';
import '../tv_poster_title.dart';
import '../options_chips_bar.dart';
import 'package:flutter/material.dart';
import 'storybook_sky.dart';
import 'kids_atmosphere_picker.dart' show sceneAsset;
import '../../media/media_item.dart';
import '../../media/media_item_types.dart';
import '../../media/media_server_client.dart';
import '../../utils/media_image_helper.dart';
import '../../i18n/strings.g.dart';
import '../../services/kids_profile_service.dart';
import '../../services/kids_world_catalog.dart';
import '../../theme/kids_style.dart';
import '../../utils/platform_detector.dart';

import 'kids_artwork.dart';

Widget _illustration(BuildContext context, String title, int number) {
  final art = Image.asset(worldAsset(number, world: title), fit: BoxFit.cover, excludeFromSemantics: true);
  return KidsStyle.reduceMotion(context) ? art : Hero(tag: 'kids-world:$title', child: art);
}

const _night = Color(0xff081529);

// Remember only the previous opening pick, never a playable item or its metadata.
final _lastPick = <(String?, String), String>{};
int kidsOpeningPick(String section, List<MediaItem> items) {
  final key = (KidsProfileService.instance.activeId, section);
  final previous = items.indexWhere((item) => item.globalKey == _lastPick[key]);
  final skip = previous >= 0 && items.length > 1;
  var index = Random().nextInt(items.length - (skip ? 1 : 0));
  if (skip && index >= previous) index++;
  _lastPick[key] = items[index].globalKey;
  return index;
}

class KidsChoicePoster extends StatelessWidget {
  const KidsChoicePoster({super.key, required this.item, required this.image});
  final MediaItem item;
  final Widget image;
  @override
  Widget build(BuildContext context) {
    final focused = Focus.of(context).hasFocus;
    return Stack(
      fit: StackFit.expand,
      children: [
        image,
        if (item.isShow) Semantics(label: t.kidsUi.labelShow),
        Align(
          alignment: Alignment.bottomCenter,
          child: CardFocusScope(
            showFocus: focused,
            child: TvLibraryCaption(
              item: item,
              kidsTouch: PlatformDetector.isMobile(context),
              fields: const (title: true, year: false, runtime: false, imdb: false),
            ),
          ),
        ),
        if (focused)
          DecoratedBox(
            decoration: BoxDecoration(border: Border.fromBorderSide(BorderSide(color: cinemaAccent, width: 3))),
          ),
      ],
    );
  }
}

class QuickWatch extends StatefulWidget {
  const QuickWatch({
    super.key,
    required this.onMinutes,
    required this.next,
    required this.items,
    required this.loading,
    required this.owner,
    required this.resolve,
    required this.active,
    required this.screen,
  });
  final List<MediaItem> items;
  final bool loading;
  final String owner;
  final MediaServerClient? Function(MediaItem) resolve;
  final bool Function() active;
  final Widget Function(List<MediaItem>, Widget?, bool) screen;
  final ValueChanged<int> onMinutes;
  final Map<String, MediaItem> next;
  @override
  State<QuickWatch> createState() => _QuickWatchState();
}

class _QuickWatchState extends State<QuickWatch> {
  final abort = AbortController();
  final seed = Random().nextInt(1 << 30);
  final pages = <String, (List<MediaItem>, bool)>{};
  final checked = <String>{};
  int minutes = 15, limit = 16;
  String section = 'All';
  bool scanning = false;
  bool get live => mounted && !abort.isAborted && widget.active();
  @override
  void initState() {
    super.initState();
    scan();
  }

  @override
  void didUpdateWidget(QuickWatch old) {
    super.didUpdateWidget(old);
    scan();
  }

  @override
  void dispose() {
    abort.abort();
    super.dispose();
  }

  Future<void> scan() async {
    if (scanning) return;
    scanning = true;
    final kids = KidsProfileService.instance;
    final likes = kids.favoriteKeys(widget.owner).toSet();
    int rank(MediaItem m) => likes.contains(m.globalKey)
        ? 0
        : (m.viewedLeafCount ?? 0) > 0
        ? 1
        : 2;
    while (live && checked.length < limit) {
      final shows = widget.items.where((m) => m.isShow && !checked.contains(m.globalKey)).toList()
        ..sort((a, b) => rank(a).compareTo(rank(b)));
      if (shows.isEmpty) break;
      final show = shows.first;
      checked.add(show.globalKey);
      try {
        final client = widget.resolve(show);
        if (client == null) continue;
        await for (final result in quickEpisodes(client, show, widget.owner, abort, () => live)) {
          if (!live) return;
          setState(() => pages[show.globalKey] = result);
        }
      } catch (_) {
        /* Other series can still provide a short episode. */
      }
    }
    scanning = false;
    if (live) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (!live) return const SizedBox.shrink();
    final selections = <String, MediaItem>{};
    final series = {
      for (final m in widget.items)
        if (m.isShow) m.globalKey,
    };
    for (final m in widget.items) {
      if (m.isShow || !quickFits(m, minutes)) continue;
      final key = m.isEpisode && m.grandparentId != null ? '${m.serverId}:${m.grandparentId}' : m.globalKey;
      if (m.isEpisode && series.contains(key) && !m.hasActiveProgress) continue;
      if (!selections.containsKey(key) || m.hasActiveProgress) selections[key] = m;
    }
    for (final e in pages.entries) {
      if (!series.contains(e.key) || selections[e.key]?.hasActiveProgress == true) continue;
      final next = nextShortEpisode(e.value.$1, minutes, complete: e.value.$2, seed: seed ^ e.key.hashCode);
      selections.remove(e.key);
      if (next != null) selections[e.key] = next;
    }
    for (final e in widget.next.entries) {
      if (selections[e.key]?.hasActiveProgress == true) continue;
      selections.remove(e.key);
      if (quickFits(e.value, minutes)) selections[e.key] = e.value;
    }
    final all = selections.values.toList()
      ..sort((a, b) => (b.hasActiveProgress ? 1 : 0) - (a.hasActiveProgress ? 1 : 0));
    final sections = {
      'All': all,
      'Continue watching': all.where((m) => m.hasActiveProgress),
      'Short adventures': all.where((m) => m.isEpisode),
      'Mini movies': all.where((m) => m.isMovie),
      'Something new': all.where((m) => !m.hasActiveProgress && !m.isWatched),
    };
    final more = series.any((k) => !checked.contains(k));
    return widget.screen(
      sections[section]!.toList(),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 6,
            children: [
              for (final n in [5, 10, 15, 30])
                ChoiceChip(
                  label: Text(t.kidsUi.minutesShort(count: n)),
                  selected: n == minutes,
                  onSelected: (_) => setState(() {
                    minutes = n;
                    widget.onMinutes(n);
                    section = 'All';
                  }),
                ),
            ],
          ),
          Wrap(
            spacing: 6,
            children: [
              for (final e in sections.entries)
                if (e.key == section || e.value.isNotEmpty)
                  ChoiceChip(
                    label: Text(kidsLabel(e.key)),
                    selected: e.key == section,
                    onSelected: (_) => setState(() => section = e.key),
                  ),
              if (more && !scanning)
                TextButton(
                  onPressed: () {
                    setState(() => limit += 16);
                    scan();
                  },
                  child: Text(t.kidsUi.labelFindMoreShows),
                ),
            ],
          ),
          if (scanning) const LinearProgressIndicator(),
          const SizedBox(height: 12),
        ],
      ),
      widget.loading || scanning,
    );
  }
}

class WorldScreen extends StatefulWidget {
  const WorldScreen({
    super.key,
    required this.title,
    required this.items,
    required this.resolveClient,
    required this.hideSpoiler,
    required this.onAction,
    required this.replay,
    this.loading = false,
    this.onAdd,
    this.onShuffle,
    this.filters,
    this.nextEpisodes = const {},
    this.quick = false,
  });
  final VoidCallback? onAdd;
  final VoidCallback? onShuffle;
  final Widget? filters;
  final Map<String, MediaItem> nextEpisodes;
  final bool quick;
  final String title;
  final List<MediaItem> items;
  final MediaServerClient? Function(MediaItem) resolveClient;
  final bool Function(MediaItem) hideSpoiler;
  final void Function(MediaItem, String) onAction;
  final bool replay;
  final bool loading;
  @override
  State<WorldScreen> createState() => _WorldScreenState();
}

class _WorldScreenState extends State<WorldScreen> {
  int index = 0;
  String filter = 'All';
  bool unwatched = false, searching = false;
  String query = '';
  List<MediaItem> get filtered {
    if (filter == 'All' && !unwatched && query.isEmpty) return widget.items;
    return widget.items
        .where(
          (m) =>
              (filter == 'All' || (filter == 'Movies' ? m.isMovie : m.isShow || m.isEpisode)) &&
              (!unwatched || !m.isWatched) &&
              (query.isEmpty ||
                  (!widget.hideSpoiler(m) ? m.displayTitle : m.grandparentTitle ?? '').toLowerCase().contains(query)),
        )
        .toList();
  }

  void _refine(VoidCallback change) {
    setState(() {
      interacted = true;
      change();
      _selectOpening();
    });
    if (scroll.hasClients) scroll.jumpTo(0);
  }

  Widget _controls(BuildContext context) {
    if (searching) {
      return TextField(
        autofocus: true,
        decoration: InputDecoration(
          hintText: '${t.common.search} · ${kidsLabel(widget.title)}',
          prefixIcon: const Icon(Icons.search),
          suffixIcon: IconButton(
            icon: const Icon(Icons.close),
            tooltip: t.common.close,
            onPressed: () => _refine(() {
              searching = false;
              query = '';
            }),
          ),
        ),
        onChanged: (value) => _refine(() => query = value.trim().toLowerCase()),
      );
    }
    final list = filtered;
    return Row(
      children: [
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final name in ['All', 'Movies', 'Shows'])
                  Padding(
                    padding: const EdgeInsetsDirectional.only(end: 8),
                    child: ChoiceChip(
                      label: Text(kidsLabel(name)),
                      selected: filter == name,
                      onSelected: (_) => _refine(() => filter = name),
                    ),
                  ),
                FilterChip(
                  label: Text(t.libraries.filterCategories.unwatched),
                  selected: unwatched,
                  onSelected: (value) => _refine(() => unwatched = value),
                ),
              ],
            ),
          ),
        ),
        IconButton(
          tooltip: t.common.search,
          icon: const Icon(Icons.search),
          onPressed: () => setState(() => searching = true),
        ),
        IconButton(
          tooltip: t.kidsUi.labelPickAStory,
          icon: const Icon(Icons.shuffle_rounded),
          onPressed: list.length < 2
              ? null
              : () {
                  choose(index + 1 + Random().nextInt(list.length - 1));
                  if (KidsStyle.reduceMotion(context)) {
                    scroll.jumpTo(0);
                  } else {
                    scroll.animateTo(0, duration: const Duration(milliseconds: 300), curve: Curves.easeOutCubic);
                  }
                },
        ),
      ],
    );
  }

  String playLabel(MediaItem m) {
    if (widget.quick && m.hasActiveProgress) return t.kidsUi.labelResume;
    if (!m.isShow) return t.kidsUi.labelPlay;
    final next = widget.nextEpisodes[m.globalKey];
    if (next != null && next.parentIndex != null && next.index != null) {
      return t.kidsUi.continueShow(season: next.parentIndex!, episode: next.index!);
    }
    return m.isWatched
        ? t.kidsUi.labelWatchAgain
        : (m.viewedLeafCount ?? 0) > 0
        ? t.kidsUi.labelContinue
        : t.kidsUi.labelStartWatching;
  }

  String? selectedKey;
  bool interacted = false;
  String? expandedSummary;
  void choose(int next) {
    setState(() {
      interacted = true;
      final list = filtered;
      index = next % list.length;
      selectedKey = list[index].globalKey;
    });
  }

  @override
  void initState() {
    super.initState();
    _selectOpening();
  }

  @override
  void didUpdateWidget(WorldScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.loading && !widget.loading && !interacted) selectedKey = null;
    _selectOpening();
  }

  void _selectOpening() {
    final items = filtered;
    if (items.isEmpty) {
      selectedKey = null;
      index = 0;
      return;
    }
    index = items.indexWhere((item) => item.globalKey == selectedKey);
    if (index < 0) {
      index = widget.quick || widget.title == 'Watch again'
          ? 0
          : widget.loading
          ? Random().nextInt(items.length)
          : kidsOpeningPick('world:${widget.title}', items);
    }
    selectedKey = items[index].globalKey;
  }

  final scroll = ScrollController();
  final play = FocusNode();
  @override
  void dispose() {
    scroll.dispose();
    play.dispose();
    super.dispose();
  }

  Widget art(MediaItem item, {bool poster = false, double aspect = 16 / 9}) {
    final hidden = widget.hideSpoiler(item);
    final thumb = hidden ? item.grandparentThumbPath : item.thumbPath;
    final backdrop = hidden
        ? item.grandparentArtPath
        : item.heroArtCandidates(containerAspectRatio: aspect).firstOrNull;
    final client = widget.resolveClient(item);
    Widget fallback() => Image.asset(
      worldArt[widget.title] != null
          ? worldAsset(worldArt[widget.title]!, world: widget.title)
          : KidsProfileService.instance.usesAfterglow
          ? worldAsset(0)
          : 'assets/branding/worlds/moonboat.webp',
      fit: BoxFit.cover,
      alignment: const Alignment(0, -.55),
    );
    Widget portrait() {
      if (client == null || thumb == null || thumb.isEmpty) return fallback();
      final image = OptimizedMediaImage(
        client: client,
        imagePath: thumb,
        imageType: ImageType.poster,
        fit: BoxFit.cover,
        placeholder: (_, _) => fallback(),
        errorWidget: (_, _, _) => fallback(),
        fadeInDuration: KidsStyle.motion(context),
      );
      if (poster) return image;
      return ColoredBox(
        color: cinemaBackground,
        child: Padding(
          padding: const EdgeInsets.only(top: 60, bottom: 24),
          child: Center(
            child: AspectRatio(
              aspectRatio: 2 / 3,
              child: ClipRRect(borderRadius: BorderRadius.circular(12), child: image),
            ),
          ),
        ),
      );
    }

    if (poster && thumb != null || client == null || backdrop == null || backdrop.isEmpty) return portrait();
    return OptimizedMediaImage(
      client: client,
      imagePath: backdrop,
      imageType: ImageType.featureArt,
      fit: BoxFit.cover,
      fadeInDuration: KidsStyle.motion(context),
      placeholder: (_, _) => fallback(),
      errorWidget: (_, _, _) => portrait(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final wide = size.width >= 700 && size.aspectRatio > 1.15;
    final tv = PlatformDetector.isTV();
    final touch = PlatformDetector.isMobile(context);
    final tablet = touch && size.shortestSide >= 600;
    final kids = KidsProfileService.instance;
    final owner = kids.activeId;
    final backdrop = touch && owner != null && kids.isActiveKids
        ? kids.atmosphereFor(owner).backgroundFor(kids.sceneFor(owner))
        : cinemaBackground;
    final controls =
        touch &&
        !widget.quick &&
        widget.filters == null &&
        (widget.items.length > 1 || searching || unwatched || filter != 'All');
    final summaryStyle = TextStyle(color: const Color(0xffcbd9ee), height: 1.4, fontSize: tablet ? 17 : 15);
    final compact = size.width < 480 || MediaQuery.textScalerOf(context).scale(16) > 19;
    final entries = filtered;
    final single = tablet && entries.length <= 1 && !controls && !widget.quick;
    final artHeight = single && !wide ? size.height * .56 : (size.width * .72).clamp(235.0, 420.0);
    final item = entries.isEmpty ? null : entries[index];
    final inset = wide
        ? 36.0
        : size.width <= 340
        ? 8.0
        : 20.0;
    final summary = item == null || widget.hideSpoiler(item) ? '' : item.summary?.trim() ?? '';
    final duration = item?.durationMs ?? 0;
    final meta = [
      if (item?.year != null) '${item!.year}',
      if (item?.contentRating?.isNotEmpty == true) item!.contentRating!,
      if (item != null && item.isEpisode)
        t.kidsUi.seasonEpisode(season: item.parentIndex ?? 1, episode: item.index ?? 1),
      if (widget.quick && item != null && item.hasActiveProgress)
        t.kidsUi.minutesLeft(count: (quickDuration(item) / 60000).ceil())
      else if (duration > 0)
        t.kidsUi.minutesShort(count: (duration / 60000).ceil()),
    ].join('   •   ');
    // Keep remote Back inside this route even when the last title disappears.
    return FocusScope(
      autofocus: tv,
      onKeyEvent: (_, event) {
        interacted = true;
        return handleBackKeyNavigation(context, event);
      },
      child: Listener(
        onPointerDown: (_) => interacted = true,
        child: Scaffold(
          backgroundColor: backdrop,
          body: SafeArea(
            child: CustomScrollView(
              controller: scroll,
              slivers: [
                SliverToBoxAdapter(
                  child: GestureDetector(
                    onHorizontalDragEnd: entries.length < 2
                        ? null
                        : (d) {
                            final speed = d.primaryVelocity ?? 0;
                            if (speed.abs() > 120) choose(index + (speed < 0 ? 1 : -1));
                          },
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: Align(
                            alignment: Alignment.topRight,
                            child: FractionallySizedBox(
                              widthFactor: wide ? (tablet ? .77 : .69) : 1,
                              child: SizedBox(
                                height: wide
                                    ? (single ? size.height : (size.width * .42).clamp(370.0, 720.0))
                                    : artHeight,
                                width: double.infinity,
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    if (worldArt[widget.title] case final int number)
                                      _illustration(context, widget.title, number)
                                    else
                                      Image.asset(
                                        KidsProfileService.instance.usesAfterglow
                                            ? worldAsset(0)
                                            : 'assets/branding/worlds/moonboat.webp',
                                        fit: BoxFit.cover,
                                      ),
                                    if (item != null)
                                      TweenAnimationBuilder<double>(
                                        key: ValueKey(item.globalKey),
                                        tween: Tween(begin: widget.title == 'Pick a story' ? 1.08 : 1.025, end: 1),
                                        duration: KidsStyle.motion(context, widget.title == 'Pick a story' ? 720 : 360),
                                        curve: Curves.easeOutCubic,
                                        builder: (_, scale, child) => ClipRect(
                                          child: Transform.scale(scale: scale, child: child),
                                        ),
                                        child: art(item, aspect: wide ? 16 / 9 : size.width / artHeight),
                                      ),
                                    DecoratedBox(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          begin: wide ? Alignment.centerLeft : Alignment.topCenter,
                                          end: wide ? Alignment.centerRight : Alignment.bottomCenter,
                                          colors: wide
                                              ? [backdrop, backdrop.withValues(alpha: .88), Colors.transparent]
                                              : [
                                                  const Color(0xb8000817),
                                                  Colors.transparent,
                                                  backdrop.withValues(alpha: 0),
                                                  backdrop,
                                                ],
                                          stops: wide ? const [0, .25, .76] : const [0, .32, .58, 1],
                                        ),
                                      ),
                                    ),
                                    if (wide)
                                      DecoratedBox(
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            begin: Alignment.topCenter,
                                            end: Alignment.bottomCenter,
                                            colors: [Colors.transparent, backdrop],
                                            stops: const [.55, 1],
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: inset),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  if (tv && item == null)
                                    IconButton(
                                      autofocus: true,
                                      tooltip: t.common.back,
                                      onPressed: () => Navigator.maybePop(context),
                                      icon: const Icon(Icons.arrow_back_rounded),
                                      style: IconButton.styleFrom(
                                        foregroundColor: Colors.white,
                                        backgroundColor: Colors.black38,
                                        focusColor: cinemaAccent.withValues(alpha: .55),
                                      ),
                                    )
                                  else
                                    const BackButton(
                                      color: Colors.white,
                                      style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(Colors.black38)),
                                    ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      kidsLabel(widget.title),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 19,
                                        fontWeight: FontWeight.w800,
                                        shadows: [Shadow(color: Colors.black, blurRadius: 6)],
                                      ),
                                    ),
                                  ),
                                  if (entries.length > 1)
                                    for (final delta in [-1, 1])
                                      IconButton.filledTonal(
                                        tooltip: delta < 0 ? t.kidsUi.labelPreviousTitle : t.kidsUi.labelNextTitle,
                                        style: IconButton.styleFrom(
                                          backgroundColor: Colors.black54,
                                          foregroundColor: Colors.white,
                                        ),
                                        onPressed: () => choose(index + delta),
                                        icon: Icon(
                                          delta < 0 ? Icons.chevron_left_rounded : Icons.chevron_right_rounded,
                                        ),
                                      ),
                                ],
                              ),
                              SizedBox(
                                height: tv
                                    ? 6
                                    : wide
                                    ? single
                                          ? (size.height * .43 - 120).clamp(30.0, 420.0)
                                          : 30
                                    : artHeight - 88,
                              ),
                              if (widget.filters != null)
                                widget.filters!
                              else if (!controls &&
                                  (filter != 'All' ||
                                      widget.items.any((m) => m.isMovie) &&
                                          widget.items.any((m) => m.isShow || m.isEpisode)))
                                Wrap(
                                  spacing: 8,
                                  children: [
                                    for (final f in ['All', 'Movies', 'Shows'])
                                      ChoiceChip(
                                        label: Text(kidsLabel(f)),
                                        selected: filter == f,
                                        onSelected: (_) => setState(() {
                                          filter = f;
                                          interacted = true;
                                          _selectOpening();
                                        }),
                                      ),
                                  ],
                                ),
                              if (item != null) ...[
                                if (touch && !widget.hideSpoiler(item) && item.clearLogoPath?.isNotEmpty == true)
                                  ClearLogoImage(
                                    client: widget.resolveClient(item),
                                    logoPath: item.clearLogoPath,
                                    width: size.width * (wide ? .38 : .68),
                                    fallbackWidth: size.width * (wide ? .48 : .78),
                                    height: tablet ? 90 : 68,
                                    showFallbackWhileLoading: true,
                                    fallbackBuilder: (_) => Text(
                                      item.displayTitle,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: Theme.of(context).textTheme.headlineSmall,
                                    ),
                                  )
                                else
                                  SizedBox(
                                    width: wide ? size.width * .48 : null,
                                    child: Text(
                                      widget.hideSpoiler(item)
                                          ? item.grandparentTitle ?? t.kidsUi.labelShow
                                          : item.displayTitle,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: tablet
                                            ? 38
                                            : wide
                                            ? 35
                                            : 29,
                                        height: 1.08,
                                        fontWeight: FontWeight.w900,
                                        letterSpacing: -.65,
                                        shadows: const [Shadow(color: Colors.black, blurRadius: 9)],
                                      ),
                                    ),
                                  ),
                                if (meta.isNotEmpty)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 10),
                                    child: Text(
                                      meta,
                                      style: TextStyle(color: cinemaAccent, fontWeight: FontWeight.w700),
                                    ),
                                  ),
                                if (summary.isNotEmpty)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 12),
                                    child: SizedBox(
                                      width: wide ? size.width * .45 : null,
                                      child: InkWell(
                                        onTap: () => setState(
                                          () => expandedSummary = expandedSummary == item.globalKey
                                              ? null
                                              : item.globalKey,
                                        ),
                                        child: tv && expandedSummary != item.globalKey
                                            ? TvSynopsis(
                                                summary,
                                                key: ValueKey(item.globalKey),
                                                maxLines: 2,
                                                enabled: !KidsStyle.reduceMotion(context),
                                                style: summaryStyle,
                                              )
                                            : Text(
                                                summary,
                                                maxLines: expandedSummary == item.globalKey
                                                    ? null
                                                    : wide && !touch
                                                    ? 2
                                                    : 3,
                                                overflow: expandedSummary == item.globalKey
                                                    ? TextOverflow.visible
                                                    : TextOverflow.ellipsis,
                                                style: summaryStyle,
                                              ),
                                      ),
                                    ),
                                  ),
                                const SizedBox(height: 18),
                                Wrap(
                                  spacing: size.width <= 340
                                      ? 0
                                      : compact
                                      ? 4
                                      : 10,
                                  runSpacing: 8,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    FilledButton.icon(
                                      focusNode: play,
                                      autofocus: PlatformDetector.isTV(),
                                      style: FilledButton.styleFrom(
                                        backgroundColor: cinemaAccent,
                                        foregroundColor: _night,
                                        padding: EdgeInsets.symmetric(
                                          horizontal: size.width <= 340
                                              ? 8
                                              : compact
                                              ? 14
                                              : 22,
                                        ),
                                        minimumSize: Size(compact ? 84 : 124, tablet ? 54 : 48),
                                      ),
                                      onPressed: () => widget.onAction(item, 'play'),
                                      icon: const Icon(Icons.play_arrow_rounded),
                                      label: Text(playLabel(item), style: const TextStyle(fontWeight: FontWeight.w900)),
                                    ),
                                    if (compact)
                                      IconButton.filledTonal(
                                        tooltip: t.kidsUi.labelDetails,
                                        onPressed: () => widget.onAction(item, 'details'),
                                        icon: const Icon(Icons.info_outline_rounded),
                                      )
                                    else
                                      FilledButton.tonalIcon(
                                        onPressed: () => widget.onAction(item, 'details'),
                                        icon: const Icon(Icons.info_outline_rounded),
                                        label: Text(t.kidsUi.labelDetails),
                                        style: FilledButton.styleFrom(minimumSize: const Size(0, 48)),
                                      ),
                                    if (item.isMovie || item.isShow)
                                      IconButton.filledTonal(
                                        tooltip: KidsProfileService.instance.isFavorite(item)
                                            ? t.kidsUi.labelRemoveFavourite
                                            : t.kidsUi.labelAddFavourite,
                                        onPressed: () => widget.onAction(item, 'favorite'),
                                        icon: Icon(
                                          KidsProfileService.instance.isFavorite(item)
                                              ? Icons.favorite
                                              : Icons.favorite_border,
                                        ),
                                      ),
                                    if (item.isMovie || item.isShow)
                                      Builder(
                                        builder: (_) {
                                          final kids = KidsProfileService.instance;
                                          final saved =
                                              kids.activeId != null &&
                                              kids
                                                  .collectionKeys(kids.activeId!, 'Watch later')
                                                  .contains(item.globalKey);
                                          return IconButton.filledTonal(
                                            tooltip: saved
                                                ? t.kidsUi.labelRemoveFromWatchLater
                                                : t.kidsUi.labelAddToWatchLater,
                                            onPressed: () => widget.onAction(item, 'bookmark'),
                                            icon: Icon(saved ? Icons.bookmark : Icons.bookmark_border),
                                          );
                                        },
                                      ),
                                    if (!widget.quick && widget.title != 'Watch again' && widget.replay && !item.isShow)
                                      IconButton.filledTonal(
                                        tooltip: t.kidsUi.labelPlayAgain,
                                        onPressed: () => widget.onAction(item, 'again'),
                                        icon: const Icon(Icons.replay_rounded),
                                      ),
                                    if (widget.quick && item.isEpisode)
                                      TextButton(
                                        onPressed: () => widget.onAction(item, 'episodes'),
                                        child: Text(t.kidsUi.labelMoreEpisodes),
                                      )
                                    else if (item.isEpisode)
                                      TextButton(
                                        onPressed: () => widget.onAction(item, 'one'),
                                        child: Text(t.kidsUi.labelJustOneEpisode),
                                      ),
                                  ],
                                ),
                              ] else if (widget.loading)
                                LinearProgressIndicator(color: cinemaAccent)
                              else if (controls)
                                Text(t.messages.noResultsFound)
                              else
                                Text(
                                  widget.title == 'Watch again'
                                      ? (KidsProfileService.instance
                                                .replayKeys(KidsProfileService.instance.activeId ?? '')
                                                .isEmpty
                                            ? t.kidsUi.labelFinishAMovieOrEpisodeAndItWill
                                            : t.kidsUi.labelYourFinishedStoriesArentAvailableRightNow)
                                      : KidsProfileService.collections.contains(widget.title)
                                      ? t.kidsUi.labelChooseYourFirstStoryForThisCollection
                                      : widget.quick
                                      ? t.kidsUi.labelNoStoriesFitThisTimeTryALonger
                                      : t.kids.emptyHint,
                                  style: const TextStyle(color: Colors.white, fontSize: 18),
                                ),
                              if (widget.onShuffle != null)
                                TextButton.icon(
                                  onPressed: widget.onShuffle,
                                  icon: const Icon(Icons.shuffle),
                                  label: Text(t.kidsUi.labelPickAnotherStory),
                                ),
                              if (widget.onAdd != null)
                                Padding(
                                  padding: const EdgeInsets.only(top: 12),
                                  child: FilledButton.tonalIcon(
                                    icon: const Icon(Icons.add_rounded),
                                    onPressed: widget.onAdd,
                                    label: Text(t.kidsUi.labelAddTitles),
                                  ),
                                ),
                              SizedBox(height: tv ? 8 : 20),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (controls)
                  SliverPersistentHeader(
                    pinned: true,
                    delegate: OptionsChipsBarDelegate(
                      height: MediaQuery.textScalerOf(context).scale(16).clamp(16, 48) + 48,
                      builder: (context) => ColoredBox(
                        color: backdrop,
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: inset),
                          child: _controls(context),
                        ),
                      ),
                    ),
                  ),
                if (entries.length > 1) ...[
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(inset, tv ? 4 : 8, inset, tv ? 6 : 12),
                      child: Text(
                        '${t.kidsUi.labelChooseATitle}  ·  ${entries.length}',
                        style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800),
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(inset, 0, inset, 24),
                    sliver: SliverLayoutBuilder(
                      builder: (context, bounds) {
                        final columns = (bounds.crossAxisExtent / (tablet ? 112 : 110)).floor().clamp(
                          2,
                          tablet ? (wide ? (size.width >= 1250 ? 7 : 6) : 5) : 7,
                        );
                        final width = (bounds.crossAxisExtent - 12 * (columns - 1)) / columns;
                        return SliverGrid.builder(
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: columns,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 14,
                            mainAxisExtent: (width - 8) * 1.5 + 8,
                          ),
                          itemCount: entries.length,
                          itemBuilder: (context, i) {
                            final entry = (i, entries[i]);
                            return SizedBox(
                              child: TextButton(
                                style: TextButton.styleFrom(
                                  padding: const EdgeInsets.all(4),
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                                  side: BorderSide(
                                    color: index == entry.$1 ? cinemaAccent : Colors.transparent,
                                    width: 2,
                                  ),
                                ),
                                onPressed: () {
                                  if (touch) {
                                    widget.onAction(entry.$2, 'details');
                                    return;
                                  }
                                  choose(entry.$1);
                                  play.requestFocus();
                                  scroll.jumpTo(0);
                                },
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: KidsChoicePoster(
                                    item: widget.hideSpoiler(entry.$2)
                                        ? entry.$2.copyWith(title: entry.$2.grandparentTitle ?? t.kidsUi.labelShow)
                                        : entry.$2,
                                    image: art(entry.$2, poster: true),
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class KidsWorlds extends StatelessWidget {
  const KidsWorlds({
    super.key,
    required this.groups,
    required this.onChoose,
    required this.travel,
    required this.radio,
    required this.characters,
    this.loading = false,
    this.failed = false,
    this.total,
  });
  final ValueChanged<String> onChoose;
  final Map<String, int> groups;
  final bool travel, radio, characters, loading, failed;
  final int? total;

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 700;
    final scale = MediaQuery.textScalerOf(context).scale(16) / 16;
    final collections = KidsProfileService.collections;
    final themes = exploreWorlds(groups, characters);
    final kids = KidsProfileService.instance;
    final older = kids.usesAfterglow;
    final tv = PlatformDetector.isTV();
    final cinemaTv = older && tv;
    final tvHeight = MediaQuery.sizeOf(context).height;
    final scene = kids.sceneFor(kids.activeId ?? '');
    final palette = kids.atmosphereFor(kids.activeId ?? '');
    final accent = palette.accentFor(scene);
    final background = palette.backgroundFor(scene);
    final room = context.watch<WatchTogetherProvider?>();
    final offline = context.watch<OfflineModeProvider?>()?.isOffline ?? false;
    final showRoom = room != null && (!offline || room.isInSession);
    final theatre = switch (scene) {
      'Moonrise' => cinemaAsset('theatre-0'),
      'Sunlit Coast' => cinemaAsset('theatre-5'),
      _ => 'assets/branding/worlds/after-night.webp',
    };
    String label(String key) => switch (key) {
      'room' => t.kidsUi.labelWatchTogether,
      'cast' => t.kidsUi.labelCharacters,
      'night' => t.kidsUi.labelMovieNight,
      'radio' => t.kidsUi.labelKidsRadio,
      _ => kidsLabel(collections.skip(1).contains(key) ? key.split(' ').last : key),
    };
    void choose(String name) => onChoose(name);
    Widget heading(String title) => Padding(
      padding: EdgeInsets.only(top: cinemaTv ? 14 : 26, bottom: 12),
      child: Text(
        title,
        style: const TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.w800),
      ),
    );
    Widget grid(Map<String, int> tiles, int columns, {bool worldGrid = false}) => LayoutBuilder(
      builder: (context, bounds) {
        final minWidth = tv && worldGrid
            ? 172
            : older
            ? 90
            : 99;
        final count = (bounds.maxWidth / (minWidth * scale)).floor().clamp(1, columns);
        final width = ((bounds.maxWidth - 12 * (count - 1)) / count).floorToDouble();
        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            for (final tile in tiles.entries)
              SizedBox(
                width: width,
                height: tv
                    ? (width *
                                  (cinemaTv
                                      ? .64
                                      : worldGrid
                                      ? .60
                                      : .68))
                              .clamp(
                                98.0,
                                worldGrid || cinemaTv
                                    ? 148.0
                                    : older
                                    ? 114.0
                                    : 158.0,
                              ) +
                          36 * (scale - 1)
                    : older
                    ? (width * .59).clamp(94.0, 165.0) + 24 * (scale - 1)
                    : (width * .76).clamp(72.0, wide && !PlatformDetector.isTV() ? 148.0 : 190.0) + 36 * scale,
                child: older
                    ? CinemaTile(
                        compact: width < 155 * scale,
                        label: label(tile.key),
                        subtitle: tile.key == 'room'
                            ? room!.isInSession
                                  ? t.watchTogether.participantCount(n: room.participantCount)
                                  : t.watchTogether.joinRoom
                            : null,
                        art: Image.asset(switch (tile.key) {
                          'night' => theatre,
                          'room' => cinemaAsset('theatre-3'),
                          _ => worldAsset(tile.value, world: tile.key),
                        }, fit: BoxFit.cover),
                        onTap: () => tile.key == 'room' ? openKidsRoom(context) : choose(tile.key),
                      )
                    : _WorldTile(
                        name: tile.key,
                        art: tile.value,
                        count: tile.key == 'Quick Watch' ? null : groups[tile.key],
                        label: label(tile.key),
                        onTap: () => choose(tile.key),
                      ),
              ),
          ],
        );
      },
    );
    final actions = {
      if (!older || cinemaTv) 'night': 1,
      'Watch later': 29,
      'My favourites': 26,
      'Watch again': 28,
      if (cinemaTv && showRoom) 'room': 0,
    };
    final inset = wide ? 36.0 : 18.0;
    return FocusScope(
      autofocus: tv,
      onKeyEvent: (_, event) => handleBackKeyNavigation(context, event),
      child: Scaffold(
        backgroundColor: background,
        body: SafeArea(
          child: SingleChildScrollView(
            key: const PageStorageKey('kids-worlds-overview'),
            child: Column(
              children: [
                SizedBox(
                  height: cinemaTv
                      ? (tvHeight * .46).clamp(182.0, 420.0)
                      : wide
                      ? 184
                      : 180,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      if (older)
                        Image.asset(
                          sceneAsset(scene),
                          fit: BoxFit.cover,
                          alignment: Alignment(.55, cinemaTv ? -.52 : -.35),
                        )
                      else
                        const StorybookSky(followSun: false),
                      if (cinemaTv)
                        DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [background, background.withValues(alpha: .65), Colors.transparent],
                              stops: const [0, .23, .62],
                            ),
                          ),
                        ),
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Colors.transparent, background],
                            stops: const [.62, 1],
                          ),
                        ),
                      ),
                      Positioned(
                        top: 8,
                        left: inset - 6,
                        child: const BackButton(color: Colors.white),
                      ),
                      Positioned(
                        left: inset,
                        right: inset,
                        bottom: 26,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              t.kidsUi.labelWorlds,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 38,
                                fontWeight: FontWeight.w900,
                                letterSpacing: -1.3,
                                shadows: [Shadow(color: _night, blurRadius: 10)],
                              ),
                            ),
                            FilledButton.icon(
                              autofocus: PlatformDetector.isTV(),
                              style: FilledButton.styleFrom(
                                backgroundColor: accent,
                                foregroundColor: _night,
                                minimumSize: const Size(0, 44),
                              ),
                              onPressed: () => choose('random'),
                              icon: const Icon(Icons.shuffle_rounded, size: 21),
                              label: Text(t.kidsUi.labelPickAStory, style: TextStyle(fontWeight: FontWeight.w800)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(inset, 0, inset, 32),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1120),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (older && !cinemaTv) ...[
                          SizedBox(
                            height: wide ? 212 : 140,
                            child: CinemaTile(
                              label: t.kidsUi.labelMovieNight,
                              art: Image.asset(theatre, fit: BoxFit.cover),
                              onTap: () => choose('night'),
                            ),
                          ),
                          const SizedBox(height: 12),
                        ],
                        grid(
                          actions,
                          cinemaTv
                              ? actions.length
                              : older
                              ? 3
                              : wide
                              ? 4
                              : 2,
                        ),
                        if (!cinemaTv) const SizedBox(height: 14),
                        if (total != null && failed)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 14),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    t.kidsUi.labelSomeStoriesAreUnavailable,
                                    style: TextStyle(color: Colors.white70),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        if (!cinemaTv && showRoom)
                          Padding(
                            padding: EdgeInsets.zero,
                            child: SizedBox(
                              height:
                                  (tv
                                      ? (tvHeight * .185).clamp(96.0, 128.0)
                                      : wide
                                      ? 172
                                      : older
                                      ? 114
                                      : 148) +
                                  (scale - 1).clamp(0, 2) * 58,
                              child: CinemaTile(
                                label: t.kidsUi.labelWatchTogether,
                                subtitle: room.isInSession
                                    ? t.watchTogether.participantCount(n: room.participantCount)
                                    : t.watchTogether.joinRoom,
                                art: Image.asset(cinemaAsset('theatre-3'), fit: BoxFit.cover),
                                onTap: () => openKidsRoom(context),
                              ),
                            ),
                          ),
                        if (themes.isNotEmpty || (total ?? 0) > 0) ...[
                          Row(
                            children: [
                              Flexible(
                                fit: tv ? FlexFit.tight : FlexFit.loose,
                                child: heading(t.kidsUi.labelExploreWorlds),
                              ),
                              if ((total ?? 0) > 0)
                                Padding(
                                  padding: const EdgeInsetsDirectional.only(start: 8, top: 14),
                                  child: TextButton(
                                    onPressed: () => choose('All titles'),
                                    child: Text(t.kidsUi.labelSeeAll, style: TextStyle(color: accent)),
                                  ),
                                ),
                            ],
                          ),
                          if (themes.isNotEmpty)
                            grid(
                              themes,
                              tv
                                  ? 5
                                  : older
                                  ? (wide ? 4 : 2)
                                  : wide
                                  ? 5
                                  : 3,
                              worldGrid: true,
                            ),
                        ],
                        Row(
                          children: [
                            Expanded(child: heading(t.kidsUi.labelMyCollections)),
                            IconButton(
                              tooltip: t.kidsUi.labelEditCollections,
                              onPressed: () => choose('save'),
                              icon: Icon(Icons.edit_rounded, color: accent),
                            ),
                          ],
                        ),
                        grid({
                          for (final e in collections.indexed.skip(1)) e.$2: [14, 11, 10, 13][e.$1],
                          if (radio) 'radio': 3,
                          for (final label in ['Travel'])
                            if ((groups[label] ?? 0) > 0) label: worldArt[label]!,
                        }, wide ? 5 : 2),
                        if (travel)
                          Padding(
                            padding: const EdgeInsets.only(top: 22),
                            child: SizedBox(
                              height: wide ? 190 : 136,
                              child: CinemaTile(
                                art: Image.asset(worldAsset(27), fit: BoxFit.cover, alignment: const Alignment(0, -.3)),
                                label: t.kidsUi.labelPrepareForTravelParentPin,
                                onTap: () => choose('travel'),
                              ),
                            ),
                          ),
                      ],
                    ),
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

class _WorldTile extends StatefulWidget {
  const _WorldTile({required this.name, required this.art, required this.label, required this.onTap, this.count});
  final String name;
  final int? count;
  final int art;
  final String label;
  final VoidCallback onTap;

  @override
  State<_WorldTile> createState() => _WorldTileState();
}

class _WorldTileState extends State<_WorldTile> {
  bool focused = false;
  @override
  Widget build(BuildContext context) {
    final art = _illustration(context, widget.name, widget.art);
    return AnimatedScale(
      scale: focused && !KidsStyle.reduceMotion(context) ? 1.035 : 1,
      curve: Curves.easeOutCubic,
      duration: KidsStyle.motion(context),
      child: AnimatedContainer(
        duration: KidsStyle.motion(context),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: cinemaAccent.withValues(alpha: focused ? .34 : 0), blurRadius: 15)],
        ),
        foregroundDecoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: focused ? cinemaAccent : Colors.white24,
            width: focused ? (PlatformDetector.isTV() ? 5 : 4) : 1,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            fit: StackFit.expand,
            children: [
              art,
              if ((widget.count ?? 0) > 0)
                PositionedDirectional(
                  top: 7,
                  end: 7,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: .72),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      '${widget.count}',
                      style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Color(0xf2071125)],
                    stops: [.28, 1],
                  ),
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(5, 0, 5, 12),
                  child: Text(
                    widget.label,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: widget.art <= 3 ? 17 : 15,
                      fontWeight: FontWeight.w800,
                      height: 1.1,
                      shadows: const [Shadow(blurRadius: 6, color: Colors.black)],
                    ),
                  ),
                ),
              ),
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onFocusChange: (v) => setState(
                    () => focused = v && FocusManager.instance.highlightMode == FocusHighlightMode.traditional,
                  ),
                  onTap: widget.onTap,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Future<void> openKidsRoom(BuildContext context) =>
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const _KidsRoom()));

class _KidsRoom extends StatelessWidget {
  const _KidsRoom();
  @override
  Widget build(BuildContext context) {
    final room = context.watch<WatchTogetherProvider>();
    final kids = KidsProfileService.instance;
    final owner = kids.activeId;
    return CinemaPage(
      title: t.watchTogether.title,
      art: 'theatre-3',
      subtitle: room.isInSession
          ? t.watchTogether.participantCount(n: room.participantCount)
          : t.watchTogether.enterRoomCode,
      child: Column(
        children: [
          if (!room.isInSession)
            FilledButton.icon(
              autofocus: true,
              style: FilledButton.styleFrom(
                backgroundColor: cinemaAccent,
                foregroundColor: _night,
                minimumSize: const Size(220, 54),
              ),
              icon: Icon(kids.hasParentPin ? Icons.lock_rounded : Icons.meeting_room_rounded),
              label: Text(t.watchTogether.joinRoom),
              onPressed: () async {
                if (!kids.isActiveKids || (!kids.parentPinOptedOut && !await ensureParentAccess(context))) return;
                if (!context.mounted || kids.activeId != owner || room.isInSession) return;
                await showJoinRoomDialog(context);
              },
            )
          else ...[
            if (room.canJoinPlayback)
              FilledButton.icon(
                autofocus: true,
                onPressed: () async {
                  if (!await room.openRoomCopy() && context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t.kids.blocked)));
                  }
                },
                icon: const Icon(Icons.play_arrow_rounded),
                label: Text(t.watchTogether.joinCurrentPlayback),
              )
            else
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  !room.isConnected
                      ? t.watchTogether.connecting
                      : room.hasMedia
                      ? t.kidsUi.labelWaitingForAnAvailableCopy
                      : t.kidsUi.labelWaitingForTheHostToPickAMovie,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white, fontSize: 19),
                ),
              ),
            const SizedBox(height: 16),
            FilledButton.tonalIcon(
              autofocus: !room.canJoinPlayback,
              onPressed: room.leave,
              icon: const Icon(Icons.logout_rounded),
              label: Text(t.watchTogether.leaveRoom),
            ),
          ],
        ],
      ),
    );
  }
}

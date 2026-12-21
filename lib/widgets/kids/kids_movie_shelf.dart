import '../../i18n/kids_labels.dart';
import '../../services/kids_world_catalog.dart';
import '../../services/kids_home_shelves.dart';
import '../../providers/multi_server_provider.dart';
import '../../providers/libraries_provider.dart';
import '../../providers/hidden_libraries_provider.dart';
import '../../utils/media_server_http_client.dart' show AbortController;
import '../../utils/provider_extensions.dart';
import 'kids_worlds.dart';
import 'kids_artwork.dart';
import 'kids_atmosphere_picker.dart' show sceneAsset;
import '../../models/kids_avatar.dart';
import 'movie_night.dart';
import '../../profiles/active_profile_provider.dart';
import 'family_choice.dart';
import '../../screens/profile/kids_radio.dart';
import 'package:provider/provider.dart';
import '../../providers/download_provider.dart';
import '../../screens/profile/parent_access.dart';
import 'kids_travel.dart';
import '../../screens/downloads/downloads_screen.dart';
import 'dart:io';
import 'dart:ui' show ImageFilter;
import '../../utils/video_player_navigation.dart';
import '../tv_poster_title.dart';
import '../touch_poster_title.dart';
import 'package:flutter/services.dart';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show ScrollCacheExtent;
import '../../focus/focusable_button.dart';
import '../../focus/focusable_wrapper.dart';
import '../../i18n/strings.g.dart';
import '../../media/media_hub.dart';
import '../../media/media_item.dart';
import '../../media/media_kind.dart';
import '../../media/movie_copy_groups.dart';
import '../../media/media_server_client.dart';
import '../../services/kids_profile_service.dart';
import '../../services/settings_service.dart' hide ThemeMode;
import '../../models/kids_atmosphere.dart';
import '../../utils/platform_detector.dart';
import '../../focus/key_event_utils.dart';
import '../../utils/media_image_helper.dart';
import '../../utils/error_dialog.dart';
import '../../theme/kids_style.dart';
import '../app_menu.dart';
import 'kids_avatar.dart';
import 'kids_shelf_spotlight.dart';
import '../../media/media_item_types.dart';
import '../optimized_media_image.dart';

part 'kids_carousel.dart';

/// Illustrated landing with independent, horizontally browsable rows. Artwork
/// is bundled; media and progress always belong to the active child's library.
class KidsMovieShelf extends StatefulWidget {
  const KidsMovieShelf({
    super.key,
    required this.rows,
    required this.onDeck,
    required this.name,
    required this.toolbar,
    required this.showToolbar,
    required this.resolveClient,
    required this.onPlay,
    required this.onDetails,
    required this.onResume,
    required this.onSidebar,
    required this.onToolbar,
    this.onBrowse,
    this.worldsShell,
    this.onReplay,
    this.onMovieNight,
    this.loading = false,
    this.error,
    this.onRetry,
  });
  final List<MediaHub> rows;
  final List<MediaItem> onDeck;
  final String name;
  final Widget toolbar;
  final bool showToolbar;
  final MediaServerClient? Function(MediaItem) resolveClient;
  final ValueChanged<MediaItem> onPlay, onDetails, onResume;
  final VoidCallback onSidebar, onToolbar;
  final ValueChanged<MediaKind>? onBrowse;
  final Widget Function(BuildContext, Widget)? worldsShell;
  final ValueChanged<MediaItem>? onReplay;
  final Future<void> Function(MediaItem, MovieTicket)? onMovieNight;
  final bool loading;
  final String? error;
  final VoidCallback? onRetry;
  @override
  State<KidsMovieShelf> createState() => KidsMovieShelfState();
}

Future<void> _bookmark(BuildContext context, String owner, MediaItem item) async {
  final kids = KidsProfileService.instance;
  await kids.toggleCollection(owner, 'Watch later', item);
  if (!context.mounted || kids.activeId != owner) return;
  final saved = kids.collectionKeys(owner, 'Watch later').contains(item.globalKey);
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(saved ? t.kidsUi.labelSavedToWatchLater : t.kidsUi.labelRemovedFromWatchLater),
        duration: const Duration(seconds: 2),
      ),
    );
}

class _WorldSession {
  final early = <MediaItem>[];
  _WorldSession(String owner, this.scope) : catalog = KidsWorldCatalog(owner);
  final int scope;
  final KidsWorldCatalog catalog;
  final changes = ValueNotifier(0);
  final abort = AbortController();
  bool loading = true, failed = false, started = false;
  int references = 1;
  void release() {
    if (--references != 0) return;
    abort.abort();
    WidgetsBinding.instance.addPostFrameCallback((_) => changes.dispose());
  }
}

class KidsMovieShelfState extends State<KidsMovieShelf> {
  KidsAtmosphere get _atmosphere {
    final kids = KidsProfileService.instance;
    if (kids.windingDown) return KidsAtmosphere.sky;
    return kids.activeId == null ? KidsAtmosphere.sunshine : kids.atmosphereFor(kids.activeId!);
  }

  String get _scene {
    final kids = KidsProfileService.instance;
    return kids.sceneFor(kids.activeId ?? '');
  }

  bool get _carousel => _scene == 'Carousel';
  Color get _ink => _carousel && PlatformDetector.isTV() && _atmosphere == KidsAtmosphere.sunshine
      ? const Color(0xff10111d)
      : _atmosphere.backgroundFor(_scene);
  Color get _yellow => _atmosphere.accentFor(_scene);

  final _filters = List.generate(3, (i) => FocusNode(debugLabel: 'kids-shelf-filter-$i'));
  final _cards = <String, FocusNode>{};
  final _rowAnchors = <String, GlobalKey>{};
  final _remembered = <String, String>{};
  final _scroll = ScrollController();
  final _worldScroll = ScrollController(keepScrollOffset: false);
  int _shortcut = 0;
  final _storyPlay = FocusNode(debugLabel: 'kids-story-play');
  final _storySave = FocusNode(debugLabel: 'kids-story-save');
  _WorldSession? _session;
  final _worldNodes = List.generate(worldArt.length + 3, (i) => FocusNode(debugLabel: 'kids-world-$i'));
  String? _lastCard;
  String? _spotlightCard;
  Timer? _settle;
  final _stage = GlobalKey();
  int _previewRequest = 0;

  bool _hideSpoiler(MediaItem item) =>
      item.isEpisode &&
      item.shouldHideSpoiler &&
      (SettingsService.instanceOrNull?.read(SettingsService.hideSpoilers) ?? false);

  Future<void> _read(String? text) async {
    final kids = KidsProfileService.instance;
    if (!Platform.isAndroid || !kids.narrateFor(kids.activeId ?? '')) return;
    try {
      await const MethodChannel('com.luroka/kids_voice').invokeMethod<void>('read', text);
    } on MissingPluginException {
      return;
    } on PlatformException {
      return;
    }
  }

  void _cardFocus(String id, MediaItem item, bool focused) {
    if (focused) {
      _lastCard = id;
      unawaited(_read(_hideSpoiler(item) ? item.grandparentTitle : item.displayTitle));
      if (!PlatformDetector.isTV()) return;
      _settle?.cancel();
      final request = ++_previewRequest;
      _settle = Timer(const Duration(milliseconds: 220), () async {
        if (!mounted || _cards[id]?.hasPrimaryFocus != true || !KidsProfileService.instance.allows(item)) return;
        final size = _stage.currentContext?.size;
        final path = KidsShelfSpotlight.backdrop(item, _hideSpoiler(item));
        if (size != null && path != null) {
          final image = OptimizedMediaImage(
            client: widget.resolveClient(item),
            imagePath: path,
            imageType: ImageType.featureArt,
          );
          final (_, provider) = image.resolveNetworkImage(
            context,
            size.width * KidsShelfSpotlight.artFraction,
            size.height,
          );
          if (provider != null) {
            // Keep the current scene while artwork decodes. A stalled server
            // mustn't keep the new title and its fallback off-screen indefinitely.
            await precacheImage(
              provider,
              context,
              onError: (_, _) {},
            ).timeout(const Duration(milliseconds: 900), onTimeout: () {});
          }
        }
        if (mounted && request == _previewRequest && _cards[id]?.hasPrimaryFocus == true) {
          setState(() => _spotlightCard = id);
        }
      });
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || _cards[_lastCard]?.hasFocus == true) return;
        _settle?.cancel();
        if (_spotlightCard != null) setState(() => _spotlightCard = null);
      });
    }
  }

  final Map<String, List<MediaItem>> _copies = {};

  @override
  void initState() {
    super.initState();
    KidsProfileService.instance.addListener(_policyChanged);
    _bedtimeClock = Timer.periodic(const Duration(minutes: 1), (_) {
      final kids = KidsProfileService.instance;
      if (mounted &&
          kids.activeId != null &&
          (kids.bedtimeStartFor(kids.activeId!) != null || kids.learningStartFor(kids.activeId!) != null)) {
        setState(() {});
      }
    });
  }

  Timer? _bedtimeClock;
  void _policyChanged() {
    if (mounted) {
      _lastCard = null;
      _previewRequest++;
      _settle?.cancel();
      _spotlightCard = null;
      setState(() {});
    }
  }

  FocusNode _card(String id) => _cards.putIfAbsent(id, () => FocusNode(debugLabel: 'kids-shelf:$id'));
  void openWorlds() => unawaited(_worlds());

  void scrollToTop() {
    if (!_scroll.hasClients) return;
    if (KidsStyle.reduceMotion(context)) {
      _scroll.jumpTo(0);
    } else {
      unawaited(_scroll.animateTo(0, duration: const Duration(milliseconds: 280), curve: Curves.easeOutCubic));
    }
  }

  void requestContentFocus() {
    final previous = _cards[_lastCard];
    if (previous?.context != null && previous!.canRequestFocus) {
      previous.requestFocus();
    } else if (PlatformDetector.isTV()) {
      if (_storyPlay.context != null) {
        _storyPlay.requestFocus();
      } else if (_worldNodes.first.context != null) {
        _worldNodes.first.requestFocus();
      } else if (_rows().firstOrNull case final row?) {
        _focusRow(row);
      }
    } else {
      _filters[_shortcut].requestFocus();
    }
  }

  @override
  void dispose() {
    _session?.release();
    _bedtimeClock?.cancel();
    unawaited(_read(null));
    KidsProfileService.instance.removeListener(_policyChanged);
    for (final node in [_storyPlay, _storySave, ..._worldNodes, ..._filters, ..._cards.values]) {
      node.dispose();
    }
    _settle?.cancel();
    _scroll.dispose();
    _worldScroll.dispose();
    super.dispose();
  }

  void _focusRow(_KidsRow row) {
    final remembered = _remembered[row.id];
    final key = row.items.any((item) => '${row.id}:${item.globalKey}' == remembered)
        ? remembered!
        : '${row.id}:${row.items.first.globalKey}';
    final anchor = _rowAnchors[row.id]?.currentContext;
    if (anchor != null) Scrollable.ensureVisible(anchor, alignment: 0);
    final target = _cards[key];
    if (target?.context != null) {
      target!.requestFocus();
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final node = _cards[key];
      if (node?.context != null) node!.requestFocus();
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  List<_KidsRow> _rows() {
    final kids = KidsProfileService.instance;
    final safeHubs = kids.filterHubs(widget.rows);
    final special = safeHubs.where((row) => row.id.startsWith('kids.')).toList();
    final seen = <String>{};
    final rawTitles = safeHubs
        .where((row) => !row.id.startsWith('kids.'))
        .expand((row) => row.items)
        .where((item) => (item.kind == MediaKind.movie || item.kind == MediaKind.show) && seen.add(item.globalKey))
        .toList();
    final grouped = MovieCopyGroups(rawTitles);
    _copies
      ..clear()
      ..addEntries(grouped.items.map((item) => MapEntry(item.globalKey, grouped.copiesFor(item))));
    final titles = grouped.items;
    final resumeSeen = <String>{};
    final count = (SettingsService.instanceOrNull?.read(SettingsService.homeShelfItemCount) ?? 16).clamp(16, 48);
    final resume = kids
        .filter(widget.onDeck, continueWatching: true)
        .where((item) => resumeSeen.add(item.globalKey))
        .take(count)
        .toList();
    final bedtime = kids.windingDown ? kids.collectionKeys(kids.activeId!, '☾ Bedtime') : const <String>[];
    final short = kids.windingDown
        ? titles
              .where(
                (item) =>
                    item.isMovie &&
                    kids.fitsBedtime(item, DateTime.now()) &&
                    (bedtime.contains(item.globalKey) ||
                        ((item.durationMs ?? 0) > 0 &&
                            item.durationMs! <= 900000 &&
                            !RegExp(
                              'horror|scary|violence|nightmare|thriller',
                              caseSensitive: false,
                            ).hasMatch('${item.title} ${item.genres} ${item.summary}'))),
              )
              .toList()
        : const <MediaItem>[];
    final seed =
        resume.firstOrNull ?? special.where((row) => row.id == 'kids.replay').expand((row) => row.items).firstOrNull;
    final preferred = seed?.genres?.toSet() ?? <String>{};
    final recent = <_KidsRow>[];
    final featured = <String>{};
    final catalog = _session?.catalog;
    if (catalog != null && kids.isActiveKids && catalog.owner == kids.activeId && !kids.windingDown) {
      for (final id in kids.recentRowsFor(catalog.owner)) {
        final movie = id == 'recentMovies';
        final items = (movie ? catalog.recentMovies : catalog.recentShows).where(kids.allows).take(count).toList();
        if (items.isEmpty) continue;
        for (final item in items) {
          final copies = catalog.copiesFor(item);
          _copies[item.globalKey] = copies;
          featured.addAll(copies.map((copy) => copy.globalKey));
        }
        recent.add(_KidsRow(id, kidsLabel(id), movie ? Icons.movie_rounded : Icons.tv_rounded, items));
      }
    }
    final other = titles.where((item) => !featured.contains(item.globalKey));
    final movies = other.where((item) => item.isMovie).take(count).toList();
    final shows = other.where((item) => item.isShow).take(count).toList();
    final fresh = other.where((i) => !i.isWatched && !i.hasActiveProgress && i.addedAt != null).toList()
      ..sort((a, b) => b.addedAt!.compareTo(a.addedAt!));
    final similar = titles
        .where(
          (i) =>
              !i.isWatched &&
              !i.hasActiveProgress &&
              i.globalKey != seed?.globalKey &&
              (i.genres?.any(preferred.contains) ?? false),
        )
        .take(12)
        .toList();
    final rows = [
      if (short.isNotEmpty) _KidsRow('bedtime', t.kidsUi.labelBeforeBed, Icons.bedtime_rounded, short),
      if (resume.isNotEmpty)
        _KidsRow('resume', t.kidsHome.keepWatching, Icons.play_circle_fill_rounded, resume, resume: true),
      ...recent,
      for (final row in special)
        _KidsRow(row.id, row.title, switch (row.id) {
          'kids.replay' => Icons.replay_rounded,
          'kids.favorites' => Icons.favorite_rounded,
          'kids.newEpisodes' => Icons.new_releases_outlined,
          _ => Icons.playlist_play_rounded,
        }, row.items),
      if (movies.isNotEmpty) _KidsRow('movies', t.kidsShelf.movieShelf, Icons.movie_rounded, movies),
      if (shows.isNotEmpty) _KidsRow('shows', t.kidsShelf.showShelf, Icons.tv_rounded, shows),
      if (seed != null && similar.isNotEmpty && !kids.windingDown)
        _KidsRow(
          'because',
          t.kidsUi.becauseTitle(name: seed.grandparentTitle ?? seed.displayTitle),
          seed.isMovie ? Icons.movie_rounded : Icons.tv_rounded,
          similar,
        ),
      if (fresh.isNotEmpty && !kids.windingDown)
        _KidsRow('new', t.kidsUi.labelNewForYou, Icons.new_releases_rounded, fresh.take(12).toList()),
    ];
    final order = _homeOrder;
    if (order != null) rows.sort((a, b) => order.indexOf(a.id).compareTo(order.indexOf(b.id)));
    return rows;
  }

  List<String>? get _homeOrder {
    final kids = KidsProfileService.instance;
    final owner = kids.activeId;
    return owner != null && kids.isActiveKids && kids.hasHomeOrder(owner) ? kids.homeRowsFor(owner) : null;
  }

  int _worldPosition(bool tv, List<_KidsRow> rows) {
    final order = _homeOrder;
    if (order == null) return rows.isNotEmpty && _mediaFirst(tv, rows.first) ? 1 : 0;
    final worlds = order.indexOf('worlds');
    return rows.takeWhile((row) => order.indexOf(row.id) < worlds).length;
  }

  @override
  Widget build(BuildContext context) {
    final libraries = context.watch<LibrariesProvider?>();
    final hidden = context.watch<HiddenLibrariesProvider?>();
    final kids = KidsProfileService.instance;
    final owner = kids.activeId;
    if (owner != null && kids.isActiveKids) {
      final profiles = context.watch<ActiveProfileProvider?>();
      final scope = Object.hash(
        owner,
        profiles?.committedIdentityGeneration,
        profiles?.isBinding,
        hidden?.isInitialized,
        Object.hashAll(hidden?.hiddenLibraryKeys ?? const <String>[]),
        Object.hashAll([
          for (final lib in libraries?.libraries ?? [])
            (lib.globalKey, libraries?.libraryContentEpoch(lib.globalKey), kids.allowsLibrary(lib)),
        ]),
      );
      if (_session?.scope != scope) {
        _session?.release();
        _session = _WorldSession(owner, scope);
        final session = _session!;
        session.changes.addListener(() {
          if (mounted && _session == session) setState(() {});
        });
        if (profiles?.isBinding != true &&
            libraries != null &&
            hidden != null &&
            hidden.isInitialized &&
            libraries.libraries.isNotEmpty) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted && _session == session && kids.activeId == owner) unawaited(_worlds('_home'));
          });
        }
      }
      final catalog = _session!.catalog;
      final newItems = [...widget.onDeck, for (final row in widget.rows) ...row.items]
          .where(
            (m) => !catalog.contains(m.globalKey) && (hidden == null || hidden.isInitialized && hidden.allowsItem(m)),
          )
          .toList();
      if (newItems.isNotEmpty) catalog.add(newItems);
    }
    final rows = _rows();
    final tv = PlatformDetector.isTV();
    final railIndex = _worldPosition(tv, rows);
    final tablet = !tv && PlatformDetector.isMobile(context) && MediaQuery.sizeOf(context).shortestSide >= 600;
    final width = MediaQuery.sizeOf(context).width;
    final inset = tv ? (width * .045).clamp(24.0, 70.0) : 18.0;
    final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
    final shelf = CustomScrollView(
      key: const ValueKey('kids-movie-shelf'),
      controller: _scroll,
      scrollCacheExtent: ScrollCacheExtent.pixels(tv ? 720 : 240),
      slivers: [
        if (!tv)
          SliverToBoxAdapter(
            child: _header(context, tv: false, tablet: tablet, inset: inset, rows: rows),
          ),
        if (widget.loading && rows.isEmpty)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: LinearProgressIndicator(color: _yellow),
            ),
          ),
        if (rows.isEmpty && !widget.loading)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Icon(
                    widget.error == null ? Icons.local_movies_outlined : Icons.cloud_off_outlined,
                    size: 48,
                    color: _yellow,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    widget.error ?? t.kids.emptyHint,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white70),
                  ),
                  if (widget.error != null && widget.onRetry != null)
                    TextButton(onPressed: widget.onRetry, child: Text(t.common.retry)),
                ],
              ),
            ),
          ),
        for (var r = 0; r <= rows.length; r++) ...[
          if (r == railIndex && (tv || !_carousel || _homeOrder != null))
            SliverToBoxAdapter(
              child: _worldRail(
                context,
                inset,
                tv,
                tablet,
                r > 0
                    ? () => _focusRow(rows[r - 1])
                    : () => _storyPlay.context != null
                          ? _storyPlay.requestFocus()
                          : tv
                          ? widget.onToolbar()
                          : _filters[_shortcut].requestFocus(),
                r < rows.length ? () => _focusRow(rows[r]) : null,
              ),
            ),
          if (r < rows.length)
            SliverLayoutBuilder(
              builder: (context, viewport) {
                final portrait =
                    !_carousel && !rows[r].resume && rows[r].items.every((item) => item.isMovie || item.isShow);
                final fill = tv && portrait;
                return SliverToBoxAdapter(
                  child: ConstrainedBox(
                    key: _rowAnchors.putIfAbsent(rows[r].id, GlobalKey.new),
                    constraints: BoxConstraints(minHeight: fill ? viewport.viewportMainAxisExtent : 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.fromLTRB(
                            inset,
                            r == 0 ? (tv && _carousel ? 4 : 0) : 8,
                            inset,
                            tv ? 6 : 12,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  rows[r].title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: tv ? 20 : 18,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        LayoutBuilder(
                          builder: (context, bounds) {
                            final layout = KidsProfileService.instance.layoutFor(
                              KidsProfileService.instance.activeId ?? '',
                            );
                            final columns = tv
                                ? 6
                                : tablet
                                ? (bounds.maxWidth >= 900 ? 6 : 5)
                                : 3;
                            final maxWidth = fill
                                ? ((viewport.viewportMainAxisExtent - 28 - 30 * scale) / 1.5).clamp(78.0, 360.0)
                                : 250.0;
                            final cardWidth = portrait
                                ? ((bounds.maxWidth - inset * 2 - 14 * (columns - 1)) / columns).clamp(78.0, maxWidth)
                                : rows[r].resume && !tv && PlatformDetector.isMobile(context)
                                ? (bounds.maxWidth * (tablet ? .32 : .68)).clamp(190.0, 390.0)
                                : layout == 'Little kids' && !tv
                                ? (bounds.maxWidth * (tv || tablet ? .30 : .65)).clamp(150.0, 380.0)
                                : tv
                                ? ((bounds.maxWidth - inset * 2 - 56) / (layout == 'Little kids' ? 4 : 5)).clamp(
                                    115.0,
                                    310.0,
                                  )
                                : tablet
                                ? ((bounds.maxWidth - inset * 2 - 42) /
                                          (MediaQuery.orientationOf(context) == Orientation.landscape ? 4 : 3))
                                      .clamp(160.0, 300.0)
                                : (bounds.maxWidth * (rows[r].resume ? .56 : .42)).clamp(130.0, 220.0);
                            final cardHeight = portrait
                                ? cardWidth * 1.5 + (tv ? 0 : 48 * scale)
                                : tv
                                ? cardWidth / (16 / 9)
                                : _carousel
                                ? cardWidth / 1.56 + 16
                                : cardWidth / (tablet || rows[r].resume ? 16 / 9 : 1.25) + 48 * scale;
                            final bottom = tv && !_carousel ? 8.0 : 16.0;
                            return SizedBox(
                              height: cardHeight + bottom + 4,
                              child: ListView.separated(
                                key: PageStorageKey('kids-row-${rows[r].id}'),
                                padding: EdgeInsets.fromLTRB(inset, 4, inset, bottom),
                                scrollDirection: Axis.horizontal,
                                itemCount: rows[r].items.length,
                                separatorBuilder: (_, _) => const SizedBox(width: 14),
                                itemBuilder: (context, index) => _tile(
                                  context,
                                  rows[r],
                                  rows[r].items[index],
                                  cardWidth,
                                  portrait: portrait,
                                  tablet: tablet,
                                  onUp: r == 0
                                      ? () {
                                          if (railIndex == 0 && _worldNodes.first.context != null) {
                                            _worldNodes.first.requestFocus();
                                          } else if (_storyPlay.context != null) {
                                            _storyPlay.requestFocus();
                                          } else if (tv) {
                                            widget.onToolbar();
                                          } else {
                                            _filters[_shortcut].requestFocus();
                                          }
                                        }
                                      : () => r == railIndex && _worldNodes.first.context != null
                                            ? _worldNodes.first.requestFocus()
                                            : _focusRow(rows[r - 1]),
                                  onDown: r + 1 == railIndex
                                      ? () {
                                          if (_worldNodes.first.context != null) {
                                            _worldNodes.first.requestFocus();
                                          } else if (r + 1 < rows.length) {
                                            _focusRow(rows[r + 1]);
                                          }
                                        }
                                      : r + 1 < rows.length
                                      ? () => _focusRow(rows[r + 1])
                                      : null,
                                  first: index == 0,
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
        ],
        if (tv && rows.isNotEmpty)
          // Leave enough scroll range to align even the shortest final row.
          SliverLayoutBuilder(
            builder: (_, bounds) => SliverToBoxAdapter(
              child: SizedBox(height: (bounds.viewportMainAxisExtent - 110).clamp(24.0, double.infinity)),
            ),
          )
        else
          SliverToBoxAdapter(child: SizedBox(height: 24 + MediaQuery.paddingOf(context).bottom)),
      ],
    );
    // The welcome and the spotlight occupy exactly the same stage. Only the
    // rails scroll, so changing focus never moves the selected poster.
    MediaItem? selected;
    bool resume = false;
    if (tv && _spotlightCard != null) {
      for (final row in rows) {
        final match = row.items.where((i) => '${row.id}:${i.globalKey}' == _spotlightCard).firstOrNull;
        if (match != null) {
          selected = match;
          resume = row.resume;
          break;
        }
      }
    }
    return Material(
      color: _ink,
      child: SafeArea(
        bottom: false,
        child: !tv
            ? shelf
            : Column(
                children: [
                  Stack(
                    key: _stage,
                    children: [
                      IgnorePointer(
                        ignoring: selected != null,
                        child: ExcludeSemantics(
                          excluding: selected != null,
                          child: Opacity(
                            opacity: selected == null ? 1 : 0,
                            child: _header(context, tv: true, inset: inset, rows: rows),
                          ),
                        ),
                      ),
                      if (selected != null)
                        Positioned.fill(
                          child: IgnorePointer(
                            child: KidsShelfSpotlight(
                              key: ValueKey('spotlight:${selected.globalKey}'),
                              item: selected,
                              client: widget.resolveClient(selected),
                              quiet: !_carousel || kids.windingDown,
                              scene: !_carousel && !kids.windingDown ? _scene : null,
                              background: _ink,
                              accent: _yellow,
                              inset: inset,
                              resume: resume,
                              spoiler: _hideSpoiler(selected),
                            ),
                          ),
                        ),
                    ],
                  ),
                  Expanded(child: shelf),
                ],
              ),
      ),
    );
  }

  bool _mediaFirst(bool tv, _KidsRow first) => tv ? !_carousel || first.resume : !_carousel && first.resume;

  Widget _storyHeader(
    BuildContext context,
    List<_KidsRow> rows,
    Size size,
    double inset,
    bool tv,
    bool tablet,
    double scale,
  ) {
    final kids = KidsProfileService.instance;
    final owner = kids.activeId ?? '';
    final wide = size.width >= 720 && scale <= 1.4;
    final showShortcuts =
        !(tablet && widget.onBrowse != null) && !(PlatformDetector.isMobile(context) && widget.worldsShell != null);
    final welcome = widget.name.isEmpty ? t.kids.title : t.kids.welcome(name: widget.name);
    final companion = KidsAvatarKind.fromId(kids.companionFor(owner).toLowerCase());
    final nav = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < 3; i++)
          Flexible(
            child: FocusableButton(
              focusNode: _filters[i],
              borderRadius: 22,
              unfocusedOpacity: 1,
              onNavigateUp: widget.onToolbar,
              onNavigateLeft: i == 0 ? widget.onSidebar : _filters[i - 1].requestFocus,
              onNavigateRight: i < 2 ? _filters[i + 1].requestFocus : _storyPlay.requestFocus,
              onNavigateDown: () =>
                  _storyPlay.context != null ? _storyPlay.requestFocus() : _worldNodes.first.requestFocus(),
              onPressed: () => _browse(i),
              child: TextButton(
                key: ValueKey('kids-shelf-filter-$i'),
                onPressed: () => _browse(i),
                style: TextButton.styleFrom(
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(horizontal: wide ? 15 : 8),
                ),
                child: Text(
                  [t.kids.movies, t.kids.shows, t.kidsUi.labelWorlds][i],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: wide ? 17 : 14),
                ),
              ),
            ),
          ),
      ],
    );
    final seen = <String>{};
    final items = <MediaItem>[
      for (var i = 0; i < 16; i++)
        for (final row in rows)
          if (i < row.items.length &&
              (row.items[i].isMovie || row.items[i].isShow) &&
              kids.fitsBedtime(row.items[i], DateTime.now()) &&
              seen.add(row.items[i].globalKey))
            row.items[i],
    ].take(16).toList();
    final large = tv || tablet;
    final height = tv
        ? (size.height * .375).clamp(112.0, 480.0)
        : tablet
        ? (size.shortestSide * .38).clamp(225.0, 420.0)
        : (size.width * .76).clamp(210.0, 370.0);
    final top = Row(
      children: [
        if (size.width >= 300) ...[
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: size.width * .38),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'luroka',
                    style: TextStyle(color: Colors.white, fontSize: large ? 23 : 19, fontWeight: FontWeight.w900),
                  ),
                  if (_carousel)
                    Text(
                      ' kids',
                      style: TextStyle(color: _yellow, fontSize: large ? 21 : 18, fontWeight: FontWeight.w900),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
        ],
        if (wide && showShortcuts) Expanded(flex: 3, child: Center(child: nav)),
        Expanded(
          child: Text(
            welcome,
            maxLines: 1,
            textAlign: TextAlign.end,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(width: 8),
        if (tablet && PlatformDetector.isLandscapeTablet(context) && widget.showToolbar)
          const SizedBox.shrink()
        else if (widget.showToolbar)
          SizedBox(width: 48, height: 44, child: widget.toolbar)
        else
          KidsAvatar(avatar: _carousel ? companion : kids.avatarFor(owner), older: !_carousel, size: 34),
      ],
    );
    return Column(
      key: const ValueKey('kids-illustrated-header'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!tv)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: inset),
            child: SizedBox(height: large ? 56 : 44, child: top),
          ),
        if (!tv && !wide && showShortcuts) Center(child: nav),
        if (items.isNotEmpty)
          _KidsCarousel(
            key: ValueKey((owner, items.length, _scene)),
            scene: _scene,
            accent: _yellow,
            background: _ink,
            items: items,
            owner: owner,
            height: _carousel
                ? height
                : tv
                ? (size.height * .40).clamp(180.0, 480.0)
                : tablet
                ? (size.width * .46).clamp(310.0, 490.0)
                : (size.width * .96).clamp(300.0, 440.0),
            wide: large,
            play: _storyPlay,
            save: _storySave,
            resolve: widget.resolveClient,
            onPlay: widget.onPlay,
            onDetails: widget.onDetails,
            up: tv ? widget.onToolbar : _filters[_shortcut].requestFocus,
            down: () {
              if (_worldPosition(tv, rows) > 0 || _worldNodes.first.context == null) {
                _focusRow(rows.first);
              } else {
                _worldNodes.first.requestFocus();
              }
            },
          ),
        if (_carousel && !tv && _homeOrder == null)
          _worldRail(
            context,
            inset,
            tv,
            tablet,
            items.isEmpty ? _filters[_shortcut].requestFocus : _storyPlay.requestFocus,
            rows.isEmpty ? null : () => _focusRow(rows.first),
          ),
      ],
    );
  }

  Widget _worldRail(BuildContext context, double inset, bool tv, bool tablet, VoidCallback up, VoidCallback? down) {
    if (_session == null) return const SizedBox.shrink();
    final size = MediaQuery.sizeOf(context);
    final large = tv || tablet;
    final catalog = _session!.catalog;
    final themes = exploreWorlds(catalog.counts, catalog.characters.isNotEmpty).entries.toList();
    final cinematic = !_carousel;
    final diameter = tv
        ? (size.height * .09).clamp(38.0, 108.0)
        : tablet
        ? 106.0
        : 72.0;
    if (themes.isEmpty) return const SizedBox.shrink();
    final columns = tv
        ? 5
        : tablet
        ? 4
        : 2;
    final tileWidth = cinematic
        ? ((size.width - 2 * inset - 14 * (columns - 1)) / columns).clamp(115.0, 310.0)
        : diameter + (tv ? 44 : 10);
    final gap = cinematic
        ? 14.0
        : large
        ? ((size.width - 2 * inset - 8 * tileWidth) / 7).clamp(12.0, 120.0)
        : 12.0;
    void move(int index) {
      _worldNodes[index].requestFocus();
      if (!tv) return;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || !_worldNodes[index].hasFocus || !_worldScroll.hasClients) return;
        // Move only the horizontal rail, keeping its heading and the hero stationary.
        final tile = _worldNodes[index].context?.findRenderObject();
        if (tile != null) {
          unawaited(
            _worldScroll.position.ensureVisible(
              tile,
              alignment: .5,
              duration: KidsStyle.motion(context, 180),
              curve: Curves.easeOutCubic,
            ),
          );
        }
      });
    }

    void leave(VoidCallback next) {
      if (tv && _worldScroll.hasClients) _worldScroll.jumpTo(0);
      next();
    }

    return Focus(
      canRequestFocus: false,
      onFocusChange: (focused) {
        if (!tv || !focused) return;
        final anchor = _rowAnchors['worlds']?.currentContext;
        if (anchor != null) Scrollable.ensureVisible(anchor);
      },
      child: Column(
        key: _rowAnchors.putIfAbsent('worlds', GlobalKey.new),
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(inset, tv ? 0 : 6, inset, tv ? 0 : 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    t.kidsUi.labelExploreWorlds,
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: tablet ? 21 : 18),
                  ),
                ),
                if (!tv)
                  TextButton(
                    onPressed: openWorlds,
                    style: TextButton.styleFrom(foregroundColor: _yellow),
                    child: Text(t.kidsUi.labelSeeAll),
                  ),
              ],
            ),
          ),
          SizedBox(
            height: cinematic
                ? tileWidth * (tv ? .5 : 9 / 16) + 12
                : diameter + MediaQuery.textScalerOf(context).scale(tv ? 20 : 34) + 16,
            child: ListView.separated(
              controller: tv ? _worldScroll : null,
              physics: tablet ? const BouncingScrollPhysics() : null,
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: inset, vertical: 4),
              scrollCacheExtent: ScrollCacheExtent.pixels(tv ? themes.length * (tileWidth + gap) : 240.0),
              itemCount: themes.length,
              separatorBuilder: (_, _) => SizedBox(width: gap),
              itemBuilder: (_, i) {
                final name = themes[i].key, id = themes[i].value;
                final label = name == 'cast'
                    ? t.kidsUi.labelCharacters
                    : name == 'Dinosaurs'
                    ? t.kidsUi.labelDinos
                    : kidsLabel(name);
                void open() {
                  if (PlatformDetector.isMobile(context)) unawaited(HapticFeedback.selectionClick());
                  unawaited(_worlds(name));
                }

                return SizedBox(
                  width: cinematic ? tileWidth : null,
                  child: FocusableButton(
                    focusNode: _worldNodes[i],
                    autoScroll: !tv,
                    onNavigateLeft: tv || i > 0 ? () => move((i - 1) % themes.length) : null,
                    onNavigateRight: tv || i + 1 < themes.length ? () => move((i + 1) % themes.length) : null,
                    onPressed: open,
                    unfocusedOpacity: 1,
                    borderRadius: 18,
                    onNavigateUp: () => leave(up),
                    onNavigateDown: down == null ? null : () => leave(down),
                    child: InkWell(
                      onTap: open,
                      child: cinematic
                          ? SizedBox(
                              width: tileWidth,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(14),
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    Image.asset(worldAsset(id, world: name), fit: BoxFit.cover),
                                    _PosterCaption(label, bottom: 8, focus: _worldNodes[i]),
                                  ],
                                ),
                              ),
                            )
                          : SizedBox(
                              width: tileWidth,
                              child: Column(
                                children: [
                                  ClipOval(
                                    child: Image.asset(
                                      worldAsset(id, world: name),
                                      width: diameter,
                                      cacheWidth: (diameter * MediaQuery.devicePixelRatioOf(context)).ceil(),
                                      height: diameter,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    label,
                                    maxLines: tv ? 1 : 2,
                                    textAlign: TextAlign.center,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: tablet ? 15 : 13,
                                      height: 1.2,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _header(
    BuildContext context, {
    required bool tv,
    bool tablet = false,
    required double inset,
    required List<_KidsRow> rows,
  }) {
    final size = MediaQuery.sizeOf(context);
    final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
    return _storyHeader(context, rows, size, inset, tv, tablet, scale);
  }

  void _browse(int index) {
    _shortcut = index;
    if (index == 2) {
      unawaited(_worlds());
      return;
    }
    widget.onBrowse?.call(index == 0 ? MediaKind.movie : MediaKind.show);
  }

  Future<T?> _choose<T>(BuildContext context, String title, Map<T, String> options, {bool Function(T)? removing}) =>
      Navigator.of(context).push<T>(
        MaterialPageRoute(
          builder: (ctx) => CinemaPage(
            title: title,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final entry in options.entries)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: FilledButton.tonalIcon(
                      autofocus: PlatformDetector.isTV() && entry.key == options.keys.first,
                      style: FilledButton.styleFrom(minimumSize: const Size(0, 58)),
                      onPressed: () => Navigator.pop(ctx, entry.key),
                      icon: Icon(
                        removing?.call(entry.key) == true ? Icons.remove_circle_outline : Icons.chevron_right_rounded,
                      ),
                      label: Text(entry.value),
                    ),
                  ),
              ],
            ),
          ),
        ),
      );

  Future<void> _worlds([String? direct]) async {
    final kids = KidsProfileService.instance;
    final owner = kids.activeId;
    if (owner == null || !kids.isActiveKids) return;
    // The dashboard can be replaced while another route covers Worlds.
    final shelf = widget;
    final navigator = Navigator.of(context);
    final ink = _ink, yellow = _yellow;
    final profiles = context.read<ActiveProfileProvider?>();
    final generation = profiles?.committedIdentityGeneration;
    bool active() =>
        navigator.mounted &&
        kids.activeId == owner &&
        kids.isActiveKids &&
        profiles?.committedIdentityGeneration == generation &&
        profiles?.isBinding != true;
    final seed = [...widget.onDeck, for (final row in widget.rows) ...row.items];
    final session = _session;
    if (session == null || session.catalog.owner != owner || !active()) return;
    final catalog = session.catalog;
    if (direct != '_home') {
      session.references++;
      catalog.rebuildCollections();
    }
    final downloads = context.read<DownloadProvider?>();
    final inventory = context.read<LibrariesProvider?>();
    final servers = context.read<MultiServerProvider?>();
    final hidden = context.read<HiddenLibrariesProvider?>();
    final abort = session.abort;
    final changes = session.changes;
    bool current() => !abort.isAborted && active();
    if (inventory == null || hidden == null) session.loading = false;
    final savedName = KidsProfileService.collections.first;
    final early = session.early;
    Future<void> warmSaved({bool replay = false}) async {
      if (servers == null || hidden == null) return;
      final keys = replay
          ? kids.replayKeys(owner).where((key) => !catalog.contains(key)).toList()
          : {
              ...kids.collectionKeys(owner, savedName).reversed,
              ...kids.favoriteKeys(owner),
            }.where((key) => !catalog.contains(key)).take(16).toList();
      for (var i = 0; i < keys.length && current() && (replay || session.loading); i += 4) {
        await Future.wait(
          keys.skip(i).take(4).map((key) async {
            if (catalog.contains(key)) return;
            try {
              final item = await resolveKidsSavedItem(
                key,
                servers: servers,
                hidden: hidden,
                abort: abort,
                current: current,
              );
              if (item == null || !current() || !hidden.isInitialized || !hidden.allowsItem(item)) {
                return;
              }
              if (session.loading) early.add(item);
              catalog.add([item], collections: false);
              changes.value++;
            } catch (_) {
              /* Keep loading the other saved titles. */
            }
          }),
        );
      }
    }

    Future<void> load() async {
      if (inventory == null || hidden == null || !current()) return;
      try {
        await hidden.ensureInitialized();
        if (current()) unawaited(warmSaved());
        if (current() && (inventory.isLoading || inventory.libraries.isEmpty)) await inventory.loadLibraries();
      } catch (_) {
        if (!current()) return;
        session.loading = false;
        session.failed = true;
        unawaited(KidsWorldCache.report(owner, [t.kidsUi.labelLibraryListUnavailableCheckYourServerConnection]));
        changes.value++;
        return;
      }
      if (!current()) return;
      final errors = <String>[];
      if (inventory.errorMessage != null) errors.add(t.kidsUi.labelServerLibraryListIncompleteCheckServerAvailability);
      final live = <MediaItem>[];
      final libraries = inventory.libraries.toList();
      if (libraries.isEmpty) errors.add(t.kidsUi.labelNoLibrariesReturnedByTheConnectedServers);
      for (final lib in libraries) {
        bool permitted() =>
            current() &&
            hidden.isInitialized &&
            kids.allowsLibrary(lib) &&
            !hidden.hiddenLibraryKeys.contains(lib.globalKey);
        if (!current()) return;
        if (!permitted()) continue;
        final batch = <MediaItem>[];
        var cached = <MediaItem>[];
        try {
          if (!navigator.mounted) return;
          final client = navigator.context.getMediaClientForLibrary(lib);
          final scope = client.cacheServerId;
          final cache = KidsWorldCache(owner, scope, lib);
          cached = await cache.read(lib);
          if (!permitted() || client.cacheServerId != scope) continue;
          if (cached.isNotEmpty) {
            catalog.add(cached.where(hidden.allowsItem));
            changes.value++;
            if (cache.fresh && inventory.libraryContentEpoch(lib.globalKey) == 0) {
              live.addAll(cached.where(hidden.allowsItem));
              continue;
            }
          }
          await for (final page in worldLibraryPages(
            client,
            lib,
            abort,
            () => permitted() && client.cacheServerId == scope,
          )) {
            if (!permitted() || client.cacheServerId != scope) break;
            final allowed = page.where(hidden.allowsItem).toList();
            batch.addAll(allowed);
            catalog.add(allowed, collections: false);
            changes.value++;
          }
          if (!permitted() || client.cacheServerId != scope) continue;
          live.addAll(batch);
          unawaited(cache.write(batch));
        } catch (error) {
          if (!permitted()) continue;
          errors.add(
            '${lib.title} (${lib.serverId}): ${error.runtimeType} · ${t.kidsUi.titlesLoaded(count: batch.length)}',
          );
          live.addAll([...batch, ...cached].where(hidden.allowsItem));
        }
      }
      if (current()) {
        final latest = mounted && _session == session
            ? [...widget.onDeck, for (final row in widget.rows) ...row.items]
            : seed;
        catalog.replace([...live, ...latest, ...early].where(hidden.allowsItem));
        early.clear();
        session.failed = errors.isNotEmpty;
        unawaited(KidsWorldCache.report(owner, errors));
        session.loading = false;
        changes.value++;
      }
    }

    if (!session.started) {
      session.started = true;
      unawaited(load());
    }
    if (direct == '_home') return;
    var replayLoading = false;
    Future<void> resolveReplays() async {
      if (servers == null || hidden == null || replayLoading) return;
      if (kids.replayKeys(owner).every(catalog.contains)) return;
      replayLoading = true;
      try {
        await hidden.ensureInitialized();
        await warmSaved(replay: true);
      } catch (_) {
        /* Fail closed if hidden-library settings cannot be read. */
      } finally {
        replayLoading = false;
        if (current()) changes.value++;
      }
    }

    final travel = !PlatformDetector.isAppleTV() && downloads?.syncRulesSupported == true && kids.hasParentPin;
    late final MaterialPageRoute<void> route;
    route = MaterialPageRoute<void>(
      builder: (worldContext) {
        final overview = ValueListenableBuilder<int>(
          valueListenable: changes,
          builder: (_, _, _) => KidsWorlds(
            groups: {
              ...catalog.counts,
              if (downloads != null && downloads.hasAccessibleKidsDownloads)
                'Travel': downloads.downloadedMovies.length + downloads.downloadedEpisodes.length,
            },
            travel: travel,
            radio: kids.radioKeys(owner).isNotEmpty,
            characters: catalog.characters.isNotEmpty,
            loading: session.loading,
            failed: session.failed,
            total: catalog.items.length,
            onChoose: (mode) {
              if (current() && route.isCurrent) {
                if (mode == 'Watch again') {
                  catalog.refreshReplays();
                  unawaited(resolveReplays());
                }
                unawaited(
                  _openWorld(
                    worldContext,
                    shelf,
                    ink,
                    yellow,
                    mode,
                    owner,
                    catalog,
                    changes,
                    current,
                    () => mode == 'Watch again' ? replayLoading : session.loading,
                  ),
                );
              }
            },
          ),
        );
        return shelf.worldsShell?.call(worldContext, overview) ?? overview;
      },
    );
    try {
      if (direct != null) {
        await _openWorld(context, shelf, ink, yellow, direct, owner, catalog, changes, current, () => session.loading);
      } else {
        await navigator.push<void>(route);
        await route.completed;
      }
    } finally {
      session.release();
    }
  }

  Future<void> _openWorld(
    BuildContext context,
    KidsMovieShelf widget,
    Color ink,
    Color yellow,
    String mode,
    String owner,
    KidsWorldCatalog catalog,
    ValueNotifier<int> changes,
    bool Function() active,
    bool Function() loading,
  ) async {
    final kids = KidsProfileService.instance;
    final items = catalog.items;
    final groups = catalog.groups;
    final characters = catalog.characters;
    Future<MediaItem?> pick(String title, Iterable<MediaItem> list, {bool cinema = false}) async {
      if (!context.mounted || !active()) return null;
      final choices = list.where(kids.allows).toList();
      return Navigator.of(context).push<MediaItem>(
        MaterialPageRoute(
          builder: (ctx) => FocusScope(
            autofocus: PlatformDetector.isTV(),
            onKeyEvent: (_, event) => handleBackKeyNavigation<MediaItem>(ctx, event),
            child: Scaffold(
              backgroundColor: ink,
              appBar: AppBar(backgroundColor: ink, foregroundColor: Colors.white, title: Text(title)),
              body: choices.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(28),
                        child: Text(t.kids.emptyHint, textAlign: TextAlign.center),
                      ),
                    )
                  : SafeArea(
                      child: Center(
                        child: GridView.builder(
                          shrinkWrap:
                              PlatformDetector.isMobile(ctx) &&
                              MediaQuery.sizeOf(ctx).shortestSide >= 600 &&
                              choices.length <= 18,
                          padding: const EdgeInsets.all(18),
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: cinema
                                ? ((MediaQuery.sizeOf(ctx).width - 36) / 150).floor().clamp(2, 6)
                                : (MediaQuery.sizeOf(ctx).width / 185).floor().clamp(1, 6),
                            crossAxisSpacing: cinema ? 12 : 16,
                            mainAxisSpacing: cinema ? 12 : 16,
                            childAspectRatio: cinema ? 1 / 1.52 : 1.35,
                          ),
                          itemCount: choices.length,
                          itemBuilder: (context, index) {
                            final item = choices[index];
                            void select() {
                              if (active() && kids.allows(item)) Navigator.pop(ctx, item);
                            }

                            if (cinema) {
                              return CinemaTile(
                                first: index == 0,
                                label: item.displayTitle,
                                art: movieNightArt(item, widget.resolveClient(item)),
                                onTap: select,
                              );
                            }
                            final image = _hideSpoiler(item)
                                ? item.grandparentThumbPath
                                : item.artPath ?? item.grandparentArtPath ?? item.thumbPath;
                            return Material(
                              color: ink,
                              clipBehavior: Clip.antiAlias,
                              borderRadius: BorderRadius.circular(18),
                              child: InkWell(
                                autofocus: PlatformDetector.isTV() && index == 0,
                                focusColor: yellow.withValues(alpha: .5),
                                onTap: select,
                                child: KidsChoicePoster(
                                  item: item,
                                  image: IgnorePointer(
                                    child: image == null
                                        ? Icon(Icons.movie_rounded, color: yellow)
                                        : OptimizedMediaImage(
                                            client: widget.resolveClient(item),
                                            imagePath: image,
                                            imageType: ImageType.art,
                                            fit: BoxFit.cover,
                                          ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
            ),
          ),
        ),
      );
    }

    Future<void> edit(String? collection) async {
      final item = await pick(t.kidsUi.labelChooseATitle, items);
      if (item == null || !context.mounted || !active()) return;
      bool saved(String name) => kids.collectionKeys(owner, name).contains(item.globalKey);
      final name =
          collection ??
          await _choose(context, item.displayTitle, {
            for (final n in KidsProfileService.collections)
              n: saved(n) ? t.kidsUi.removeCollection(name: kidsLabel(n)) : t.kidsUi.addCollection(name: kidsLabel(n)),
          }, removing: saved);
      if (name == null || !active() || collection != null && saved(name)) return;
      try {
        await kids.toggleCollection(owner, name, item);
        if (active()) {
          catalog.rebuildCollections();
          changes.value++;
        }
      } catch (_) {
        if (context.mounted && active()) await showErrorDialog(context, t.kids.saveFailed);
      }
    }

    Future<void> browse(String title, List<MediaItem> entries) async {
      if (!active()) return;
      List<MediaItem> visible() {
        if (!active()) return [];
        if (mode == 'random' && entries.isEmpty) {
          final now = DateTime.now();
          final calm = groups['☾ Bedtime'];
          final source = kids.windingDown && calm != null && calm.isNotEmpty ? calm : items;
          final eligible = source.where((m) => kids.allows(m) && kids.fitsBedtime(m, now)).toList();
          if (eligible.isNotEmpty) entries.add(eligible[kidsOpeningPick('surprise', eligible)]);
        }
        final source = mode == 'cast'
            ? characters[title]
            : mode == 'All titles' || mode == 'random'
            ? entries
            : groups[title];
        return source?.where(kids.allows).toList() ?? [];
      }

      final quick = mode == 'Quick Watch';
      int minutes = 15;
      final next = {
        for (final m in widget.onDeck)
          if (m.isEpisode && m.grandparentId != null && kids.allows(m)) '${m.serverId}:${m.grandparentId}': m,
      };
      final worldRoute = MaterialPageRoute<void>(
        builder: (_) => ValueListenableBuilder<int>(
          valueListenable: changes,
          builder: (pageContext, _, _) {
            Widget screen(List<MediaItem> list, Widget? controls, bool busy) => WorldScreen(
              filters: controls,
              quick: quick,
              nextEpisodes: next,
              onAdd: KidsProfileService.collections.contains(title) ? () => edit(title) : null,
              onShuffle: mode == 'random' && items.length > 1
                  ? () {
                      if (!active()) return;
                      entries.clear();
                      changes.value++;
                    }
                  : null,
              loading:
                  busy &&
                  (title != KidsProfileService.collections.first || kids.collectionKeys(owner, title).isNotEmpty),
              title: title,
              items: list,
              resolveClient: widget.resolveClient,
              hideSpoiler: _hideSpoiler,
              onAction: (item, action) async {
                if (!active() || !kids.allows(item)) return;
                if (action == 'episodes') {
                  final show = items
                      .where((m) => m.isShow && m.serverId == item.serverId && m.id == item.grandparentId)
                      .firstOrNull;
                  if (show != null && kids.allows(show)) {
                    widget.onDetails(show);
                  } else {
                    widget.onDetails(item);
                  }
                  return;
                }
                if (action == 'bookmark') {
                  try {
                    await _bookmark(pageContext, owner, item);
                    if (active()) {
                      catalog.rebuildCollections();
                      changes.value++;
                    }
                  } catch (_) {
                    if (pageContext.mounted && active()) await showErrorDialog(pageContext, t.kids.saveFailed);
                  }
                  return;
                }
                if (action == 'favorite') {
                  try {
                    await kids.toggleFavorite(item, owner);
                    if (active()) {
                      catalog.rebuildCollections();
                      changes.value++;
                      if (context.mounted) {
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(
                              content: Text(
                                kids.isFavorite(item)
                                    ? t.kidsUi.labelAddedToMyFavourites
                                    : t.kidsUi.labelRemovedFromMyFavourites,
                              ),
                              duration: const Duration(seconds: 2),
                            ),
                          );
                      }
                    }
                  } catch (_) {
                    if (context.mounted && active()) await showErrorDialog(context, t.kids.saveFailed);
                  }
                  return;
                }
                if (action == 'details') {
                  widget.onDetails(item);
                  return;
                }
                if (action == 'again' || mode == 'Watch again' && action == 'play' && widget.onReplay != null) {
                  widget.onReplay?.call(item);
                  return;
                }
                if (quick || action == 'one') {
                  bool current() =>
                      pageContext.mounted && active() && kids.allows(item) && (!quick || quickFits(item, minutes));
                  if (!current()) return;
                  await navigateToVideoPlayer(
                    pageContext,
                    metadata: item,
                    singleStory: true,
                    isLaunchCurrent: current,
                    initialPosition: item.hasActiveProgress ? Duration(milliseconds: item.viewOffsetMs!) : null,
                  );
                  return;
                }
                widget.onPlay(item);
              },
              replay: widget.onReplay != null,
            );
            if (quick) {
              return QuickWatch(
                onMinutes: (n) => minutes = n,
                next: next,
                items: visible(),
                loading: loading(),
                resolve: widget.resolveClient,
                active: active,
                owner: owner,
                screen: screen,
              );
            }
            return screen(visible(), null, loading());
          },
        ),
      );
      await Navigator.of(context).push<void>(worldRoute);
      await worldRoute.completed;
    }

    if (mode == 'Travel') {
      await Navigator.of(context).push(DownloadsScreen.route());
      return;
    }
    if (mode == 'radio' && context.mounted) {
      await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => KidsRadio(child: owner)));
      return;
    }
    if (mode == 'travel') {
      if (!context.mounted || await requestParentPin(context) == null || !active()) return;
      if (!context.mounted) return;
      if (!await context.read<DownloadProvider>().ensureProfileScopeReady() || !context.mounted || !active()) return;
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) =>
              KidsTravel(items: items, changes: changes, active: active, resolve: widget.resolveClient, owner: owner),
        ),
      );
      if (active()) changes.value++;
      return;
    }
    if (mode == 'All titles') {
      await browse(mode, items);
      return;
    } else if (mode == 'random') {
      await browse('Pick a story', []);
      return;
    } else if (mode == 'cast') {
      final name = await _choose(context, t.kidsUi.labelCharacters, {
        for (final name in characters.keys.toList()..sort()) name: name,
      });
      if (!active() || name == null) return;
      if (active()) await browse(name, characters[name] ?? const []);
      return;
    } else if (mode == 'save') {
      await edit(null);
      return;
    } else if (mode == 'night') {
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => MovieNight(
            catalog: catalog,
            changes: changes,
            name: widget.name,
            resolve: widget.resolveClient,
            play: widget.onMovieNight,
            pick: (title, list) => pick(title, list, cinema: true),
            active: active,
            openList: () =>
                browse(KidsProfileService.collections.first, groups[KidsProfileService.collections.first] ?? []),
          ),
        ),
      );
      return;
    } else {
      await browse(mode, groups[mode] ?? const []);
    }
  }

  Widget _tile(
    BuildContext context,
    _KidsRow row,
    MediaItem item,
    double width, {
    required bool portrait,
    bool tablet = false,
    required VoidCallback onUp,
    VoidCallback? onDown,
    required bool first,
  }) {
    final id = '${row.id}:${item.globalKey}';
    final kids = KidsProfileService.instance;
    final profileId = kids.activeId;
    final touchResume = row.resume && PlatformDetector.isMobile(context);
    final spoiler =
        item.kind == MediaKind.episode &&
        (SettingsService.instanceOrNull?.read(SettingsService.hideSpoilers) ?? false) &&
        item.shouldHideSpoiler;
    final poster = portrait && item.thumbPath?.trim().isNotEmpty == true;
    final image = spoiler
        ? item.grandparentThumbPath
        : poster
        ? item.thumbPath
        : item.artPath ?? item.grandparentArtPath ?? item.thumbPath;
    Widget fallback() => Image.asset(worldAsset(4 + item.globalKey.hashCode % 8), fit: BoxFit.cover);
    Future<void> activate() async {
      if (!KidsProfileService.instance.allows(item)) return;
      final choices = (_copies[item.globalKey] ?? [item]).where(KidsProfileService.instance.allows).toList();
      final selected = row.resume || row.id.startsWith('kids.') ? item : choices.firstOrNull;
      if (!mounted || selected == null || !KidsProfileService.instance.allows(selected)) return;
      if (row.id == 'kids.replay' && widget.onReplay != null) {
        widget.onReplay!(selected);
      } else if (row.resume && PlatformDetector.isTV()) {
        widget.onResume(selected);
      } else {
        widget.onDetails(selected);
      }
    }

    Future<void> remove() async {
      final kids = KidsProfileService.instance;
      final owner = kids.activeId;
      if (owner == null || !row.resume || !kids.allows(item)) return;
      final box = _card(id).context?.findRenderObject();
      final confirm = await showAdaptiveAppMenu<bool>(
        context,
        title: item.grandparentTitle ?? item.displayTitle,
        position: box is RenderBox && box.hasSize
            ? box.localToGlobal(Offset.zero)
            : MediaQuery.sizeOf(context).center(Offset.zero),
        focusFirstItem: true,
        entries: [
          AppMenuItem(value: true, icon: Icons.remove_circle_outline, label: t.mediaMenu.removeFromContinueWatching),
        ],
      );
      if (confirm != true || !mounted || kids.activeId != owner) return;
      try {
        await kids.dismissFromKidsShelf(item, owner);
        if (!mounted || kids.activeId != owner) return;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted || kids.activeId != owner) return;
          final next = _rows().firstOrNull;
          if (next != null) {
            _focusRow(next);
          } else {
            if (PlatformDetector.isTV()) {
              requestContentFocus();
            } else {
              _filters[_shortcut].requestFocus();
            }
          }
        });
      } catch (_) {
        if (context.mounted) await showErrorDialog(context, t.kids.saveFailed);
      }
    }

    return SizedBox(
      width: width,
      child: FocusableWrapper(
        key: ValueKey(id),
        focusNode: _card(id),
        borderRadius: 16,
        focusColor: _yellow,
        disableScale: KidsStyle.reduceMotion(context),
        focusScale: 1.025,
        autoScroll: false,
        descendantsAreFocusable: false,
        enableLongPress: row.resume,
        onLongPress: row.resume ? remove : null,
        onSelect: activate,
        onFocusChange: (focused) {
          _cardFocus(id, item, focused);
          if (focused) _remembered[row.id] = id;
        },
        onNavigateUp: onUp,
        onNavigateDown: onDown,
        onNavigateLeft: first ? widget.onSidebar : null,
        child: InkWell(
          onTap: activate,
          onLongPress: row.resume ? remove : null,
          borderRadius: BorderRadius.circular(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ColoredBox(
                        color: _ink,
                        child: image == null || widget.resolveClient(item) == null
                            ? fallback()
                            : OptimizedMediaImage(
                                client: widget.resolveClient(item),
                                imagePath: image,
                                imageType: poster ? ImageType.poster : ImageType.art,
                                errorWidget: portrait ? (_, _, _) => fallback() : null,
                                fit: BoxFit.cover,
                              ),
                      ),
                      if (_carousel || PlatformDetector.isTV())
                        Positioned.fill(
                          child: _PosterCaption(
                            item.grandparentTitle ?? item.displayTitle,
                            bottom: row.resume && item.hasActiveProgress ? 20 : 9,
                            focus: _card(id),
                          ),
                        ),
                      if (touchResume) ...[
                        PositionedDirectional(
                          top: 0,
                          end: 0,
                          child: IconButton(
                            tooltip: t.common.play,
                            onPressed: () {
                              if (kids.activeId == profileId && kids.isActiveKids && kids.allows(item)) {
                                widget.onResume(item);
                              }
                            },
                            icon: const Icon(
                              Icons.play_circle_fill_rounded,
                              color: Colors.white,
                              size: 34,
                              shadows: [Shadow(blurRadius: 10)],
                            ),
                          ),
                        ),
                        PositionedDirectional(
                          top: 7,
                          start: 7,
                          end: 48,
                          child: Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: DecoratedBox(
                              decoration: BoxDecoration(color: Colors.black87, borderRadius: BorderRadius.circular(9)),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                child: Text(
                                  [
                                    if (item.isEpisode && item.index != null)
                                      t.kidsUi.seasonEpisode(season: item.parentIndex ?? 1, episode: item.index!),
                                    if (item.hasActiveProgress)
                                      t.kidsUi.minutesLeft(
                                        count: ((item.durationMs! - item.viewOffsetMs!) / 60000).ceil().clamp(1, 9999),
                                      )
                                    else
                                      t.common.resume,
                                  ].join(' · '),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                      if (row.resume && item.hasActiveProgress)
                        Positioned(
                          left: 12,
                          right: 12,
                          bottom: 10,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: LinearProgressIndicator(
                              value: (item.viewOffsetMs! / item.durationMs!).clamp(0, 1),
                              color: _yellow,
                              backgroundColor: Colors.black54,
                              minHeight: touchResume ? 6 : 5,
                            ),
                          ),
                        ),
                      if (row.resume && !PlatformDetector.isMobile(context) && (_carousel || !PlatformDetector.isTV()))
                        Positioned(
                          top: 10,
                          right: 10,
                          child: DecoratedBox(
                            decoration: BoxDecoration(color: Colors.black87, borderRadius: BorderRadius.circular(12)),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              child: Text(
                                t.common.resume,
                                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              if (!_carousel && !PlatformDetector.isTV())
                SizedBox(
                  height: 48 * MediaQuery.textScalerOf(context).scale(14) / 14,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(3, 8, 3, 0),
                    child: Text(
                      item.grandparentTitle ?? item.displayTitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        height: 1.2,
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

class _KidsRow {
  const _KidsRow(this.id, this.title, this.icon, this.items, {this.resume = false});
  final String id, title;
  final IconData icon;
  final List<MediaItem> items;
  final bool resume;
}

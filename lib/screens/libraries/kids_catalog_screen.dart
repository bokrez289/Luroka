import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../i18n/strings.g.dart';
import '../../i18n/kids_labels.dart';
import '../../theme/kids_style.dart';
import '../../services/kids_catalog_start.dart';
import '../../media/media_item.dart';
import '../../media/media_kind.dart';
import '../../media/media_library.dart';
import '../../media/studio_titles.dart';
import '../../mixins/refreshable.dart';
import '../../navigation/main_screen_scope.dart';
import '../../providers/hidden_libraries_provider.dart';
import '../../providers/libraries_provider.dart';
import '../../services/kids_profile_service.dart';
import '../../utils/formatters.dart';
import '../../utils/error_dialog.dart';
import '../../widgets/touch_poster_options.dart';
import '../../utils/media_navigation_helper.dart';
import '../../utils/media_server_http_client.dart';
import '../../utils/platform_detector.dart';
import '../../utils/provider_extensions.dart';
import '../../widgets/app_menu.dart';
import '../../widgets/focusable_media_card.dart';
import '../../widgets/skeleton_media_card.dart';
import 'tv_library_posters.dart';

/// Child-facing catalogue: page through permitted libraries as a single list.
/// Keep one small buffer per library so sorting does not require downloading
/// the entire household collection or moving a poster while it has focus.
class KidsCatalogScreen extends StatefulWidget {
  const KidsCatalogScreen({super.key, required this.kind});
  final MediaKind kind;
  @override
  State<KidsCatalogScreen> createState() => _KidsCatalogState();
}

class _Cursor {
  _Cursor(this.library);
  final MediaLibrary library;
  final buffer = Queue<MediaItem>();
  int offset = 0;
  bool done = false;
}

enum _CatalogFilter { all, unwatched, recent, favorites }

class _KidsCatalogState extends State<KidsCatalogScreen> with FocusableTab, FullRefreshable, ManualRefreshable {
  _CatalogFilter _filter = _CatalogFilter.all;
  String? _prefix;
  bool _collapsed = false;

  bool _matches(MediaItem item) => switch (_filter) {
    _CatalogFilter.unwatched => !item.isWatched,
    _CatalogFilter.favorites => _kids.isFavorite(item),
    _ => true,
  };

  int _compare(MediaItem a, MediaItem b) {
    if (_filter == _CatalogFilter.recent) return (b.addedAt ?? 0).compareTo(a.addedAt ?? 0);
    return (a.titleSort ?? a.displayTitle).toLowerCase().compareTo((b.titleSort ?? b.displayTitle).toLowerCase()) *
        (_descending ? -1 : 1);
  }

  late final _options = FocusNode(
    onKeyEvent: (_, event) {
      if (!PlatformDetector.isTV()) return KeyEventResult.ignored;
      if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
        if (event is KeyDownEvent) MainScreenFocusScope.focusSidebarOf(context);
        return KeyEventResult.handled;
      }
      if (event.logicalKey == LogicalKeyboardKey.arrowDown && _nodes[_focused?.globalKey]?.context != null) {
        if (event is KeyDownEvent) focusActiveTabIfReady();
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    },
  );
  final _scroll = ScrollController();
  final _nodes = <String, FocusNode>{};
  List<MediaLibrary> _libraries = [];
  List<_Cursor> _cursors = [];
  StudioTitles _titles = StudioTitles();
  AbortController _token = AbortController();
  String? _owner;
  bool _descending = false, _busy = false, _error = false;
  bool _animatedOnly = false;
  MediaItem? _focused;
  final _kids = KidsProfileService.instance;

  @override
  void initState() {
    super.initState();
    _kids.addListener(_policyChanged);
    _scroll.addListener(() {
      if (!mounted || !_scroll.hasClients || !PlatformDetector.isMobile(context)) return;
      final collapse = _scroll.offset > (_collapsed ? 8 : 100);
      if (collapse != _collapsed) setState(() => _collapsed = collapse);
    });
  }

  void _policyChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _kids.removeListener(_policyChanged);
    _token.abort();
    _options.dispose();
    _scroll.dispose();
    for (final node in _nodes.values) {
      node.dispose();
    }
    super.dispose();
  }

  void _reset(List<MediaLibrary> libraries, {bool refresh = false}) {
    _token.abort();
    _token = AbortController();
    _owner = _kids.activeId;
    _collapsed = false;
    _libraries = libraries;
    _cursors = libraries.map(_Cursor.new).toList();
    _titles = StudioTitles();
    _focused = null;
    _busy = false;
    _error = false;
    final token = _token;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || token.isAborted) return;
      if (_scroll.hasClients) _scroll.jumpTo(0);
      _more(refresh: refresh);
    });
  }

  @override
  void fullRefresh() => setState(() => _reset(_libraries, refresh: true));
  @override
  void manualRefresh() => fullRefresh();
  @override
  void focusActiveTabIfReady() {
    final node = _nodes[_focused?.globalKey] ?? _nodes[_titles.items.firstOrNull?.globalKey];
    (node?.context != null ? node! : _options).requestFocus();
  }

  Future<void> _fill(_Cursor cursor, AbortController token, bool refresh) async {
    final lib = cursor.library;
    try {
      final client = context.getMediaClientForLibrary(lib);
      while (cursor.buffer.isEmpty && !cursor.done && !token.isAborted && _kids.activeId == _owner) {
        final page = await KidsCatalogStart.read(
          client,
          lib,
          _owner!,
          offset: cursor.offset,
          descending: _descending,
          animated: _animatedOnly,
          recent: _filter == _CatalogFilter.recent,
          prefix: _prefix,
          refresh: refresh,
          abort: token,
        );
        if (!mounted || token.isAborted || _kids.activeId != _owner || !_kids.allowsLibrary(lib)) return;
        cursor.offset = page.next;
        cursor.done = page.done;
        cursor.buffer.addAll(page.items.where(_kids.allows).where(_matches));
        if (cursor.buffer.isNotEmpty) setState(() {});
      }
    } catch (_) {
      if (!token.isAborted) {
        cursor.done = true;
        _error = true;
      }
    }
  }

  Future<void> _more({bool refresh = false}) async {
    if (_busy || !_kids.isActiveKids || _kids.activeId != _owner || _cursors.every((c) => c.done && c.buffer.isEmpty)) {
      return;
    }
    setState(() => _busy = true);
    final token = _token;
    try {
      final goal = _titles.items.length + 48;
      while (mounted && !token.isAborted && _kids.activeId == _owner && _titles.items.length < goal) {
        final pending = [
          for (final c in _cursors)
            if (c.buffer.isEmpty && !c.done) _fill(c, token, refresh),
        ];
        if (pending.isNotEmpty) await Future.wait(pending);
        if (!mounted || token.isAborted || _kids.activeId != _owner) return;
        final ready = _cursors.where((c) => c.buffer.isNotEmpty).toList();
        if (ready.isEmpty) break;
        final next = ready.reduce((a, b) => _compare(a.buffer.first, b.buffer.first) <= 0 ? a : b);
        _titles.addAll([next.buffer.removeFirst()]);
      }
    } finally {
      if (mounted && !token.isAborted) setState(() => _busy = false);
    }
  }

  Future<void> _menu() async {
    final owner = _owner;
    if (owner == null || owner != _kids.activeId || !_kids.isActiveKids) return;
    final box = _options.context?.findRenderObject();
    final choice = await showAdaptiveAppMenu<String>(
      context,
      title: t.libraries.libraryOptions,
      position: box is RenderBox ? box.localToGlobal(Offset(0, box.size.height)) : Offset.zero,
      focusFirstItem: true,
      entries: [
        if (PlatformDetector.isMobile(context) && MediaQuery.sizeOf(context).shortestSide >= 600)
          AppMenuItem(
            value: 'size',
            label: t.tvSettingsV2.posterSize,
            icon: Icons.grid_view_rounded,
            trailing: Text('${_kids.tabletPosterSizeFor(owner)} / 5'),
          ),
        AppMenuItem(value: 'asc', label: t.mobileLibrary.ascending, icon: Icons.sort_by_alpha),
        AppMenuItem(value: 'desc', label: t.mobileLibrary.descending, icon: Icons.sort_by_alpha),
        if (!_kids.animationOnly)
          AppMenuItem(
            value: 'animation',
            label: _animatedOnly ? t.lurokaDiscovery.allTitles : t.kids.animationOnly,
            icon: Icons.animation,
          ),
        AppMenuItem(value: 'refresh', label: t.common.refresh, icon: Icons.refresh),
      ],
    );
    if (!mounted || choice == null || owner != _kids.activeId) return;
    if (choice == 'size') {
      final size = await showModalBottomSheet<int>(
        context: context,
        showDragHandle: true,
        builder: (context) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: TouchPosterSizePicker(
              current: _kids.tabletPosterSizeFor(owner),
              onSelected: (value) => Navigator.pop(context, value),
            ),
          ),
        ),
      );
      if (!mounted || size == null || owner != _kids.activeId || size == _kids.tabletPosterSizeFor(owner)) return;
      try {
        await _kids.setPresentation(owner, tabletPosterSize: size);
      } catch (_) {
        if (mounted && owner == _kids.activeId) await showErrorDialog(context, t.kids.saveFailed);
      }
      return;
    }
    if (choice == 'asc' || choice == 'desc') _descending = choice == 'desc';
    if ((choice == 'asc' || choice == 'desc') && _filter == _CatalogFilter.recent) _filter = _CatalogFilter.all;
    if (choice == 'animation') _animatedOnly = !_animatedOnly;
    fullRefresh();
  }

  @override
  Widget build(BuildContext context) {
    final inventory = context.watch<LibrariesProvider>();
    final hidden = context.watch<HiddenLibrariesProvider>();
    final libs = [
      for (final lib in inventory.libraries)
        if (_kids.isActiveKids &&
            hidden.isInitialized &&
            lib.kind == widget.kind &&
            _kids.allowsLibrary(lib) &&
            !hidden.hiddenLibraryKeys.contains(lib.globalKey))
          lib,
    ];
    if (_owner != _kids.activeId ||
        libs.length != _libraries.length ||
        libs.indexed.any((e) => e.$2.globalKey != _libraries[e.$1].globalKey)) {
      _reset(libs);
    }
    final items = _titles.items.where(_kids.allows).where(hidden.allowsItem).where(_matches).toList();
    // Show already checked results while a slower library is still scanning.
    if (_busy && items.length < 48) {
      final preview = StudioTitles()..addAll(items);
      final pending = _cursors.expand((c) => c.buffer).where(_kids.allows).where(hidden.allowsItem).toList()
        ..sort(_compare);
      preview.addAll(pending.take(48 - items.length));
      items
        ..clear()
        ..addAll(preview.items);
    }
    final focused = _focused;
    final info = focused != null && _kids.allows(focused) ? focused : items.firstOrNull;
    final tv = PlatformDetector.isTV();
    final touch = PlatformDetector.isMobile(context);
    final size = MediaQuery.sizeOf(context);
    final tablet = touch && size.shortestSide >= 600;
    final scene = _kids.sceneFor(_owner ?? '');
    final palette = _kids.atmosphereFor(_owner ?? '');
    final background = palette.backgroundFor(scene);
    final accent = palette.accentFor(scene);
    final motion = touch ? KidsStyle.motion(context) : Duration.zero;
    Widget header(Widget row) {
      final child = touch && _collapsed ? const SizedBox.shrink() : row;
      return motion == Duration.zero ? child : AnimatedSize(duration: motion, child: child);
    }

    final catalog = Material(
      color: touch ? Colors.transparent : Theme.of(context).scaffoldBackgroundColor,
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: tv
                ? 30
                : tablet
                ? 24
                : 16,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              header(
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        widget.kind == MediaKind.movie ? t.kids.movies : t.kids.shows,
                        style: touch
                            ? TextStyle(fontSize: tablet ? 34 : 24, fontWeight: FontWeight.w900, color: Colors.white)
                            : Theme.of(context).textTheme.headlineMedium,
                      ),
                    ),
                    if (touch && !tablet)
                      IconButton.filledTonal(
                        focusNode: _options,
                        onPressed: _menu,
                        tooltip: t.libraries.libraryOptions,
                        icon: const Icon(Icons.tune),
                      )
                    else
                      TextButton.icon(
                        style: touch
                            ? TextButton.styleFrom(
                                foregroundColor: accent,
                                backgroundColor: accent.withValues(alpha: .12),
                                minimumSize: const Size(48, 48),
                              )
                            : null,
                        focusNode: _options,
                        onPressed: _menu,
                        icon: const Icon(Icons.tune),
                        label: Text(t.libraries.libraryOptions),
                      ),
                  ],
                ),
              ),
              if (touch)
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    children: [
                      for (final (filter, label) in [
                        (_CatalogFilter.all, t.libraries.groupings.all),
                        (_CatalogFilter.unwatched, t.libraries.filterCategories.unwatched),
                        (_CatalogFilter.recent, t.discover.recentlyAdded),
                        (_CatalogFilter.favorites, kidsLabel('My favourites')),
                      ])
                        Padding(
                          padding: const EdgeInsetsDirectional.only(end: 8),
                          child: ChoiceChip(
                            label: Text(label),
                            selected: _filter == filter,
                            onSelected: (_) => setState(() {
                              _filter = filter;
                              _prefix = null;
                              _reset(_libraries);
                            }),
                          ),
                        ),
                      PopupMenuButton<String>(
                        tooltip: t.mobileLibrary.ascending,
                        icon: _prefix == null ? const Icon(Icons.sort_by_alpha) : Text(_prefix!),
                        onSelected: (letter) => setState(() {
                          _prefix = letter.isEmpty ? null : letter;
                          _reset(_libraries);
                        }),
                        itemBuilder: (_) => [
                          PopupMenuItem(value: '', child: Text(t.libraries.groupings.all)),
                          for (final letter in 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'.split(''))
                            PopupMenuItem(value: letter, child: Text(letter)),
                        ],
                      ),
                    ],
                  ),
                ),
              if (tv && info != null)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Text(
                    [
                      info.displayTitle,
                      if (info.durationMs case final int ms when ms > 0) formatDurationTextual(ms),
                    ].join(' · '),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
              if (_error)
                TextButton.icon(
                  onPressed: fullRefresh,
                  icon: const Icon(Icons.cloud_off),
                  label: Text('${t.errors.connectionFailed} · ${t.common.retry}'),
                ),
              if (_busy || inventory.isLoading || !hidden.isInitialized) const LinearProgressIndicator(),
              if (items.isEmpty && (_busy || inventory.isLoading || !hidden.isInitialized))
                const Expanded(child: _LoadingPosters()),
              if (items.isEmpty && !_busy && !_error && !inventory.isLoading && hidden.isInitialized)
                Expanded(child: Center(child: Text(t.kids.emptyHint))),
              if (items.isNotEmpty)
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, bounds) {
                      // Leave room on all four sides for the focused poster's scale and outline.
                      final rowHeight = (bounds.maxHeight - 28) / 2;
                      final defaultCols = (bounds.maxWidth / MediaQuery.textScalerOf(context).scale(112)).floor().clamp(
                        3,
                        size.width < size.height
                            ? 5
                            : bounds.maxWidth >= 1200
                            ? 7
                            : 6,
                      );
                      final cols = tv
                          ? ((bounds.maxWidth - 6) / (rowHeight * 2 / 3 + 10)).round().clamp(3, 10)
                          : tablet
                          ? (defaultCols + 3 - _kids.tabletPosterSizeFor(_owner!)).clamp(2, 9)
                          : (bounds.maxWidth / 112).floor().clamp(2, 8);
                      final posterWidth = (bounds.maxWidth - 16 - (cols - 1) * 10) / cols;
                      return GridView.builder(
                        controller: _scroll,
                        padding: tv ? const EdgeInsets.all(8) : null,
                        itemCount: items.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: cols,
                          mainAxisSpacing: tablet ? 18 : 12,
                          crossAxisSpacing: tablet ? 16 : 10,
                          childAspectRatio: 2 / 3,
                          mainAxisExtent: tv ? rowHeight.clamp(posterWidth * 1.32, posterWidth * 1.6) : null,
                        ),
                        itemBuilder: (_, index) {
                          if (index >= items.length - cols * 2 && !_busy) {
                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              if (mounted) _more();
                            });
                          }
                          final item = items[index];
                          return FocusableMediaCard(
                            key: ValueKey(item.globalKey),
                            item: item,
                            scrollAtEdge: tv,
                            smoothGridScroll: tv && !KidsStyle.reduceMotion(context),
                            fullBleedImage: true,
                            posterCaption: TvLibraryCaption(
                              item: item,
                              kidsTouch: touch,
                              fields: touch && !_kids.usesAfterglow
                                  ? const (title: true, year: false, runtime: false, imdb: false)
                                  : const (title: true, year: true, runtime: true, imdb: true),
                            ),
                            focusNode: _nodes.putIfAbsent(item.globalKey, FocusNode.new),
                            onNavigateUp: index < cols ? _options.requestFocus : null,
                            onNavigateRight: tv && index == (items.length < cols ? items.length : cols) - 1
                                ? _options.requestFocus
                                : null,
                            onNavigateLeft: index == 0 ? () => MainScreenFocusScope.focusSidebarOf(context) : null,
                            onFocusChange: (v) {
                              if (v && _focused != item) setState(() => _focused = item);
                            },
                            onTap: () {
                              if (!_kids.isActiveKids ||
                                  _owner != _kids.activeId ||
                                  !_kids.allows(item) ||
                                  !hidden.allowsItem(item)) {
                                return;
                              }
                              if (touch) Feedback.forTap(context);
                              navigateToMediaItemDetails(context, item);
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
    if (!touch) return catalog;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color.alphaBlend(accent.withValues(alpha: .13), background), background, const Color(0xff070b14)],
          stops: const [0, .38, 1],
        ),
      ),
      child: catalog,
    );
  }
}

class _LoadingPosters extends StatefulWidget {
  const _LoadingPosters();
  @override
  State<_LoadingPosters> createState() => _LoadingPostersState();
}

class _LoadingPostersState extends State<_LoadingPosters> with SingleTickerProviderStateMixin {
  late final pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
    lowerBound: .38,
    upperBound: 1,
  );
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context) || MediaQuery.accessibleNavigationOf(context)) {
      pulse.value = 1;
    } else if (!pulse.isAnimating) {
      pulse.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FadeTransition(
    opacity: pulse,
    child: GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 210,
        childAspectRatio: .68,
        crossAxisSpacing: 12,
        mainAxisSpacing: 16,
      ),
      itemCount: 24,
      itemBuilder: (_, _) => const SkeletonMediaCard(),
    ),
  );
}

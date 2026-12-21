import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'tv_edge_menu.dart';
import 'settings_builder.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:provider/provider.dart';

import '../focus/focus_theme.dart';
import '../focus/focusable_button.dart';
import '../focus/key_event_utils.dart';
import '../i18n/strings.g.dart';
import '../media/anime_favorites.dart';
import '../media/media_item.dart';
import '../media/show_watch_status.dart';
import '../providers/grouped_show_watch_state.dart';
import '../media/media_kind.dart';
import '../media/media_library.dart';
import '../media/media_server_client.dart';
import '../media/studio_sort.dart';
import '../mixins/grid_focus_node_mixin.dart';
import '../services/home_preview_controller.dart';
import '../services/settings_service.dart';
import '../services/storage_service.dart';
import '../utils/platform_detector.dart';
import '../utils/error_dialog.dart';
import '../screens/anime_favorites_settings_screen.dart';
import '../screens/libraries/content_state_builder.dart';
import '../screens/libraries/tv_library_posters.dart';
import 'app_icon.dart';
import 'app_menu.dart';
import 'focusable_media_card.dart';
import 'focusable_tab_chip.dart';
import 'loading_indicator_box.dart';
import 'library_overview_preview.dart';
import 'touch_spotlight.dart';
import 'touch_poster_options.dart';
import 'touch_poster_title.dart';
import 'luroka_mark.dart';
import 'tv_header.dart';
import 'studio_cinematic_spotlight.dart';
import 'studio_spotlight.dart';
import 'tv_screen_insets.dart';
import 'poster_loading_placeholder.dart';

/// The TV gallery and touch catalog share filtering, focus memory and copy selection.
class FavoritesCatalogView extends StatefulWidget {
  const FavoritesCatalogView({
    super.key,
    required this.items,
    required this.loading,
    required this.errorMessage,
    required this.resolveClient,
    required this.onOpen,
    this.onPlay,
    required this.onRefresh,
    required this.onNavigation,
    this.onSidebar,
    this.utilities,
    this.onUtilities,
    this.copyCount,
    this.copiesFor,
    this.libraries = const [],
  });

  final List<MediaItem> items;
  final bool loading;
  final String? errorMessage;
  final MediaServerClient? Function(MediaItem) resolveClient;
  final Future<void> Function(MediaItem) onOpen;
  final Future<void> Function(MediaItem)? onPlay;
  final VoidCallback onRefresh;
  final VoidCallback onNavigation;
  final VoidCallback? onSidebar;
  final Widget? utilities;
  final VoidCallback? onUtilities;
  final int Function(MediaItem)? copyCount;
  final List<MediaItem> Function(MediaItem)? copiesFor;
  final List<MediaLibrary> libraries;

  @override
  State<FavoritesCatalogView> createState() => FavoritesCatalogViewState();
}

class FavoritesCatalogViewState extends State<FavoritesCatalogView> with GridFocusNodeMixin<FavoritesCatalogView> {
  final _scroll = ScrollController();

  void scrollToTop() {
    if (_scroll.hasClients) {
      unawaited(_scroll.animateTo(0, duration: const Duration(milliseconds: 280), curve: Curves.easeOutCubic));
    }
  }

  final _filters = List.generate(4, (index) => FocusNode(debugLabel: 'favorites_filter_$index'));
  final _header = FocusNode(debugLabel: 'favorites_header', canRequestFocus: false);
  bool get _cinema => widget.utilities != null;
  bool get _sidebarBack => widget.onSidebar != null;
  final _back = FocusNode(debugLabel: 'favorites_back');
  final _overview = FocusNode(debugLabel: 'favorites_overview');
  final _sortFocus = FocusNode(debugLabel: 'favorites_sort');
  final _viewFocus = FocusNode(debugLabel: 'favorites_view');
  final _watchedFilterFocus = FocusNode(debugLabel: 'favorites_watched_filter');
  final _refreshFocus = FocusNode(debugLabel: 'favorites_refresh');
  final _animeSettingsFocus = FocusNode(debugLabel: 'favorites_anime_settings');
  final _animeEmptyFocus = FocusNode(debugLabel: 'favorites_anime_empty_settings');
  final _retryFocus = FocusNode(debugLabel: 'favorites_retry');
  late final HomePreviewController _preview;
  GroupedShowWatchState? _groupedWatch;
  StorageService? _storage;
  List<MediaItem> _visible = const [];
  MediaKind? _kind;
  bool _animeOnly = false;
  bool _hideWatchedShows = false;
  bool _watchedFilterEdited = false;
  AnimeFavoritesRules _animeRules = AnimeFavoritesRules();
  String? _animeProfileId;
  StudioSort _sort = StudioSort.titleAscending;
  bool _list = false;
  bool _viewInitialized = false;
  bool _collapsed = false;
  bool _active = true;
  bool _pinnedPreview = false;
  bool _showPreview = false;
  int _selected = 0;
  int _columns = 1;
  int _focusGeneration = 0;
  double _rowExtent = 250;
  Object? _geometry;

  bool get _contentSizedRows => _list && PlatformDetector.isMobile(context);

  int get _filterIndex => _animeOnly
      ? 3
      : _kind == MediaKind.movie
      ? 1
      : _kind == MediaKind.show
      ? 2
      : 0;

  @override
  void initState() {
    super.initState();
    for (final node in [
      ..._filters,
      _overview,
      _sortFocus,
      _viewFocus,
      _watchedFilterFocus,
      _refreshFocus,
      _animeSettingsFocus,
    ]) {
      node.addListener(_expandPreviewForControls);
    }
    _preview = HomePreviewController(
      includeRatings: true,
      includeShowMetadata: true,
      includeMovieLogo: true,
      preferBackdrops: true,
      resolveClient: (item) => widget.resolveClient(item),
      canFetch: () =>
          mounted && _active && TickerMode.valuesOf(context).enabled && (ModalRoute.of(context)?.isCurrent ?? false),
    );
    unawaited(_restoreSort());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _groupedWatch = context.watch<GroupedShowWatchState?>();
    if (!_viewInitialized || _hideWatchedShows) _commitItems();
    if (!_viewInitialized) {
      _viewInitialized = true;
      _list =
          !PlatformDetector.isMobile(context) &&
          SettingsService.instance.read(SettingsService.viewMode) == ViewMode.list;
    }
  }

  void _expandPreviewForControls() {
    if (mounted &&
        _collapsed &&
        [
          ..._filters,
          _overview,
          _sortFocus,
          _viewFocus,
          _watchedFilterFocus,
          _refreshFocus,
          _animeSettingsFocus,
        ].any((node) => node.hasFocus)) {
      setState(() => _collapsed = false);
    }
  }

  Future<void> _restoreSort() async {
    final storage = await StorageService.getInstance();
    if (!mounted) return;
    setState(() {
      _storage = storage;
      _animeProfileId = storage.getActiveProfileId();
      if (!_watchedFilterEdited && _animeProfileId != null) {
        _hideWatchedShows = storage.getFavoritesHideWatched(_animeProfileId!);
      }
      _animeRules = _animeProfileId == null ? AnimeFavoritesRules() : storage.getAnimeFavoritesRules(_animeProfileId!);
      _sort = storage.getFavoritesSort(kind: _kind);
      _commitItems();
    });
  }

  @override
  void didUpdateWidget(FavoritesCatalogView oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncProfile();
    if (!identical(oldWidget.items, widget.items) || !identical(oldWidget.libraries, widget.libraries)) _commitItems();
  }

  void setActive(bool active) {
    final returning = active && !_active;
    _active = active;
    _preview.setActive(active);
    final changed = active && _syncProfile();
    if (PlatformDetector.isMobile(context)) {
      setState(() {
        if (returning) {
          _pinnedPreview = false;
          if (!changed && _visible.length > 1) _select((_selected + 1) % _visible.length);
        }
      });
    } else if (changed) {
      setState(() {});
    }
  }

  bool _syncProfile() {
    final storage = _storage;
    if (storage == null) return false;
    final profileId = storage.getActiveProfileId();
    if (profileId == _animeProfileId) return false;
    _animeProfileId = profileId;
    _watchedFilterEdited = false;
    _hideWatchedShows = profileId == null ? false : storage.getFavoritesHideWatched(profileId);
    _animeRules = profileId == null ? AnimeFavoritesRules() : storage.getAnimeFavoritesRules(profileId);
    _commitItems(reset: true);
    return true;
  }

  void focusContent() {
    if (!mounted || !_active) return;
    _filters[_filterIndex].requestFocus();
  }

  void focusBeforeUtilities() => _animeSettingsFocus.requestFocus();

  void handleCinemaBack() {
    if (_header.hasFocus) {
      widget.onNavigation();
    } else {
      focusContent();
    }
  }

  void _commitItems({bool reset = false}) {
    final hadGridFocus = gridItemFocusNodes.values.any((node) => node.hasFocus);
    final followed = _visible.isEmpty ? null : _visible[_selected.clamp(0, _visible.length - 1)].globalKey;
    final libraryTitles = {for (final library in widget.libraries) library.globalKey: library.title};
    if (_animeOnly &&
        !widget.items.any((item) => _animeRules.includesTitle(_copiesFor(item), libraryTitles: libraryTitles))) {
      _animeOnly = false;
      _kind = null;
    }
    if (_filters[3].hasFocus &&
        !widget.items.any((item) => _animeRules.includesTitle(_copiesFor(item), libraryTitles: libraryTitles))) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _active && (ModalRoute.of(context)?.isCurrent ?? false)) _filters[0].requestFocus();
      });
    }
    _visible = widget.items.where((item) {
      if (_hideWatchedShows && (item.kind == MediaKind.show || item.kind == MediaKind.movie)) {
        final copies = _copiesFor(item);
        final status = item.kind == MediaKind.show ? _watchStatus(copies) : null;
        final watched = status != null
            ? status.isWatched
            : copies.isNotEmpty &&
                  copies.every(
                    (copy) => copy.kind == MediaKind.show
                        ? copy.unwatchedCount == 0
                        : copy.isWatched && !copy.hasActiveProgress,
                  );
        if (watched) return false;
      }
      if (_animeOnly) return _animeRules.includesTitle(_copiesFor(item), libraryTitles: libraryTitles);
      return _kind == null || item.kind == _kind;
    }).toList()..sort(_sort.compare);
    gridContentVersion++;
    reconcileGridFocusNodes({for (final (index, item) in _visible.indexed) item.globalKey: index});
    final followedIndex = _visible.indexWhere((item) => item.globalKey == followed);
    if (reset || followedIndex < 0) _pinnedPreview = false;
    if (reset || followed == null || _visible.isEmpty) {
      _selected = _visible.length > 1 && PlatformDetector.isMobile(context)
          ? math.Random().nextInt(_visible.length)
          : 0;
    } else {
      _selected = followedIndex >= 0 ? followedIndex : _selected.clamp(0, _visible.length - 1);
    }
    if (_visible.isEmpty) {
      _collapsed = false;
      _preview.clear();
    } else {
      _select(_selected);
    }
    if (reset) {
      _focusGeneration++;
      _collapsed = false;
      if (_scroll.hasClients) _scroll.jumpTo(0);
    } else if (hadGridFocus && followedIndex < 0) {
      final generation = ++_focusGeneration;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || generation != _focusGeneration || !_active || !(ModalRoute.of(context)?.isCurrent ?? false)) {
          return;
        }
        if (_visible.isEmpty) {
          focusContent();
        } else {
          _focusIndex(_selected);
        }
      });
    }
  }

  void _select(int index) {
    _selected = index;
    _preview.select(_visible[index], rowTitle: t.libraries.filterCategories.favorites);
  }

  void _pinPreview(int index) {
    setState(() {
      _pinnedPreview = true;
      _select(index);
    });
    TouchPosterTitle.prioritize(context, _visible[index].globalKey);
  }

  List<MediaItem> _copiesFor(MediaItem item) => widget.copiesFor?.call(item) ?? [item];

  ShowWatchStatus? _watchStatus(List<MediaItem> copies) {
    final watch = _groupedWatch;
    return watch == null ? ShowWatchStatus.pendingFor(copies) : watch.statusFor(copies);
  }

  void _filter(MediaKind? kind, {bool anime = false}) {
    if (_kind == kind && _animeOnly == anime) return;
    setState(() {
      _kind = kind;
      _animeOnly = anime;
      _sort = _storage?.getFavoritesSort(kind: kind) ?? StudioSort.titleAscending;
      _commitItems(reset: true);
    });
  }

  Future<void> _manageAnime() async {
    final result = await Navigator.of(context).push<AnimeFavoritesRules>(
      MaterialPageRoute(
        builder: (_) => AnimeFavoritesSettingsScreen(
          rules: _animeRules,
          libraries: widget.libraries,
          items: widget.items,
          copiesFor: _copiesFor,
        ),
      ),
    );
    if (!mounted || result == null) {
      if (mounted && _active && (ModalRoute.of(context)?.isCurrent ?? false)) _animeSettingsFocus.requestFocus();
      return;
    }
    try {
      final storage = _storage ?? await StorageService.getInstance();
      final profileId = _animeProfileId;
      if (!mounted || storage.getActiveProfileId() != profileId) return;
      if (profileId == null) throw StateError('No active profile for anime settings');
      await storage.saveAnimeFavoritesRules(profileId, result);
      if (!mounted || storage.getActiveProfileId() != profileId) return;
      setState(() {
        _animeRules = result;
        _commitItems();
      });
    } catch (_) {
      if (mounted) await showErrorDialog(context, t.animeFavorites.saveFailed);
    }
    if (mounted && _active && (ModalRoute.of(context)?.isCurrent ?? false)) _animeSettingsFocus.requestFocus();
  }

  String _sortLabel(StudioSort value) => switch (value) {
    StudioSort.titleAscending => t.studios.sortTitleAscending,
    StudioSort.titleDescending => t.studios.sortTitleDescending,
    StudioSort.newest => t.studios.sortNewest,
    StudioSort.oldest => t.studios.sortOldest,
    StudioSort.recentlyAdded => t.studios.sortAdded,
    StudioSort.rating => t.studios.sortRating,
    StudioSort.recentlyAddedEpisode => t.studios.sortEpisodeAdded,
  };

  Future<void> _options() async {
    final profile = _animeProfileId;
    final choice = await showAdaptiveAppMenu<String>(
      context,
      title: t.common.options,
      position: Offset(MediaQuery.sizeOf(context).width - 100, 58),
      focusFirstItem: true,
      entries: [
        AppMenuItem(value: 'anime', icon: Symbols.tune_rounded, label: t.animeFavorites.manage),
        AppMenuItem(
          value: 'watched',
          icon: Symbols.visibility_off_rounded,
          label: t.downloads.unwatchedOnly,
          selected: _hideWatchedShows,
        ),
        AppMenuItem(value: 'refresh', icon: Symbols.refresh_rounded, label: t.common.refresh),
        AppMenuItem(
          value: 'layout',
          icon: Icons.grid_view_rounded,
          label: '${t.tvSettingsV2.posterSize} · ${t.posterDetails.title}',
        ),
      ],
    );
    if (!mounted || !_active || profile != _animeProfileId) return;
    if (choice == 'anime') await _manageAnime();
    if (choice == 'watched') _toggleWatchedShows();
    if (choice == 'refresh') widget.onRefresh();
    if (mounted && choice == 'layout') await showPosterLayout(context, SettingsService.favoritesPosterSize);
    if (mounted && _active) _animeSettingsFocus.requestFocus();
  }

  Future<void> _chooseSort() async {
    final picked = await showAdaptiveAppMenu<StudioSort>(
      context,
      title: t.studios.sort,
      position: Offset(MediaQuery.sizeOf(context).width / 2, 160),
      focusFirstItem: true,
      entries: [
        for (final value in StudioSort.values)
          if (value != StudioSort.recentlyAddedEpisode)
            AppMenuItem(value: value, label: _sortLabel(value), selected: value == _sort),
      ],
    );
    if (!mounted) return;
    if (picked != null && picked != _sort) {
      setState(() {
        _sort = picked;
        _commitItems(reset: true);
      });
      final storage = _storage ?? await StorageService.getInstance();
      if (!mounted) return;
      unawaited(storage.saveFavoritesSort(picked, kind: _kind));
    }
    if (_active && (ModalRoute.of(context)?.isCurrent ?? false)) _sortFocus.requestFocus();
  }

  void _toggleView() {
    setState(() {
      _list = !_list;
      _collapsed = false;
    });
    if (_scroll.hasClients) _scroll.jumpTo(0);
  }

  void _toggleWatchedShows() {
    _syncProfile();
    _watchedFilterEdited = true;
    setState(() {
      _hideWatchedShows = !_hideWatchedShows;
      _commitItems(reset: true);
    });
    unawaited(_saveWatchedFilter(_hideWatchedShows));
  }

  Future<void> _saveWatchedFilter(bool value) async {
    final storage = _storage ?? await StorageService.getInstance();
    final profileId = _animeProfileId ?? storage.getActiveProfileId();
    if (profileId != null) await storage.setFavoritesHideWatched(profileId, value);
  }

  void _focusOverview() {
    if (PlatformDetector.isTV()) return focusContent();
    if (_collapsed) setState(() => _collapsed = false);
    if (_showPreview && _preview.value != null) {
      _overview.requestFocus();
    } else {
      _refreshFocus.requestFocus();
    }
  }

  Future<void> _showOverview() async {
    final item = _preview.value?.item;
    if (item == null) return;
    final origin = FocusManager.instance.primaryFocus;
    await showDialog<void>(
      context: context,
      builder: (_) => StudioOverviewDialog(item: item, tint: Theme.of(context).colorScheme.primary),
    );
    if (mounted && _active && (ModalRoute.of(context)?.isCurrent ?? false) && origin?.context?.mounted == true) {
      origin!.requestFocus();
    }
  }

  Future<void> _open(int index) async {
    final item = _visible[index];
    await widget.onOpen(item);
    if (mounted && PlatformDetector.isMobile(context)) return;
    if (!mounted || !_active || !(ModalRoute.of(context)?.isCurrent ?? false)) return;
    final destination = _visible.indexWhere((candidate) => candidate.globalKey == item.globalKey);
    if (_visible.isEmpty) {
      focusContent();
    } else {
      _focusIndex(destination < 0 ? _selected : destination);
    }
  }

  void _focusIndex(int index) {
    if (_visible.isEmpty) {
      if (_animeOnly && widget.errorMessage == null && !widget.loading) {
        _animeEmptyFocus.requestFocus();
      } else if (widget.errorMessage != null) {
        _retryFocus.requestFocus();
      }
      return;
    }
    final target = index.clamp(0, _visible.length - 1);
    final node = getGridItemFocusNode(target, prefix: 'favorites_item');
    final generation = ++_focusGeneration;
    if (node.context?.mounted == true && node.context?.findRenderObject()?.attached == true) {
      node.requestFocus();
      return;
    }
    if (_scroll.hasClients) {
      _scroll.jumpTo(((target ~/ _columns) * _rowExtent).clamp(0.0, _scroll.position.maxScrollExtent));
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && generation == _focusGeneration && _active && (ModalRoute.of(context)?.isCurrent ?? false)) {
        node.requestFocus();
      }
    });
  }

  void _reveal(int index) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scroll.hasClients) return;
      final node = gridItemFocusNodes[index];
      if (node?.hasFocus != true) return;
      final position = _scroll.position;
      if (_contentSizedRows) {
        final row = node?.context?.findRenderObject();
        if (row?.attached == true) {
          unawaited(
            position.ensureVisible(row!, duration: FocusTheme.navigationScrollDuration(), curve: Curves.easeOutCubic),
          );
        }
        return;
      }
      final top = (index ~/ _columns) * _rowExtent;
      final gallery = PlatformDetector.isTV() && !_list;
      final target = gallery
          ? position.pixels.clamp(math.max(0.0, top - _rowExtent), top).clamp(0.0, position.maxScrollExtent)
          : top.clamp(0.0, position.maxScrollExtent);
      if ((position.pixels - target).abs() < 1) return;
      unawaited(
        _scroll.animateTo(
          target.toDouble(),
          duration: FocusTheme.navigationScrollDuration(),
          curve: Curves.easeOutCubic,
        ),
      );
    });
  }

  Widget _gallery(BuildContext context, BoxConstraints viewport, double textScale) {
    final theme = Theme.of(context);
    final split = _visible.isNotEmpty && viewport.maxWidth >= 640 && viewport.maxHeight >= 340;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TvHeader(
          child: Focus(focusNode: _header, canRequestFocus: false, child: _buildControls(context, viewport.maxWidth)),
        ),
        ..._status(theme),
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (split)
                Expanded(
                  flex: 43,
                  child: ValueListenableBuilder<HomePreview?>(
                    key: const ValueKey('favorites_hero'),
                    valueListenable: _preview,
                    builder: (context, preview, _) {
                      if (preview == null) return const SizedBox.shrink();
                      return LibraryOverviewPreview(
                        item: preview.item,
                        artwork: preview.artwork,
                        client: widget.resolveClient(preview.artwork),
                        hideSpoilers: SettingsService.instance.read(SettingsService.hideSpoilers),
                        favorites: true,
                      );
                    },
                  ),
                ),
              Expanded(
                flex: 57,
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(end: 12),
                  child: Column(
                    children: [
                      Expanded(child: _catalog(textScale)),
                      if (_visible.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: ValueListenableBuilder<HomePreview?>(
                            valueListenable: _preview,
                            builder: (_, _, _) => Text(
                              '${_selected + 1} / ${_visible.length}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.labelMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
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
      ],
    );
  }

  Widget _buildControls(BuildContext context, double width) {
    final narrow = !PlatformDetector.isTV() && width < 600;
    final colors = Theme.of(context).colorScheme;
    final libraryTitles = {for (final library in widget.libraries) library.globalKey: library.title};
    final hasAnime = widget.items.any(
      (item) => _animeRules.includesTitle(_copiesFor(item), libraryTitles: libraryTitles),
    );
    final lastFilterIndex = hasAnime ? 3 : 2;
    final chips = <FocusableTabChip>[
      for (final (index, (kind, label, anime)) in [
        (null, t.studios.all, false),
        (MediaKind.movie, t.studios.movies, false),
        (MediaKind.show, t.studios.shows, false),
        if (hasAnime) (null, t.animeFavorites.filter, true),
      ].indexed)
        FocusableTabChip(
          key: ValueKey('favorites_filter_$index'),
          compactPadding: PlatformDetector.isTV(),
          label: label,
          editorial: true,
          isSelected: _kind == kind && _animeOnly == anime,
          focusNode: _filters[index],
          onSelect: () => _filter(kind, anime: anime),
          onNavigateLeft: index == 0
              ? (PlatformDetector.isTV() ? _back.requestFocus : widget.onNavigation)
              : _filters[index - 1].requestFocus,
          onNavigateRight: index == lastFilterIndex ? _sortFocus.requestFocus : _filters[index + 1].requestFocus,
          onNavigateUp: _cinema
              ? _back.requestFocus
              : PlatformDetector.isTV()
              ? widget.onNavigation
              : _focusOverview,
          onNavigateDown: narrow
              ? _sortFocus.requestFocus
              : () {
                  if (_cinema) _filter(kind, anime: anime);
                  _focusIndex(_cinema ? _selected : 0);
                },
        ),
    ];
    if (PlatformDetector.isTV()) {
      final theme = Theme.of(context);
      final filterStyle = theme.textTheme.labelLarge?.copyWith(fontSize: 15, fontWeight: FontWeight.w600);
      var filterWidth = 92.0;
      for (final chip in chips) {
        final painter = TextPainter(
          text: TextSpan(text: chip.label, style: filterStyle),
          textDirection: Directionality.of(context),
          textScaler: MediaQuery.textScalerOf(context),
        )..layout();
        final width = painter.width.ceilToDouble() + 34;
        if (width > filterWidth) filterWidth = width;
        painter.dispose();
      }
      final actions = [
        (_sortFocus, Symbols.sort_rounded, _sortLabel(_sort), _chooseSort),
        (
          _viewFocus,
          _list ? Symbols.grid_view_rounded : Symbols.view_list_rounded,
          _list ? t.settings.gridView : t.settings.listView,
          _toggleView,
        ),
        (_animeSettingsFocus, Symbols.more_horiz_rounded, t.common.options, _options),
      ];
      return Padding(
        padding: _cinema
            ? const EdgeInsets.symmetric(horizontal: TvHeader.inset, vertical: 4)
            : const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Row(
          children: [
            if (_cinema) ...[
              if (width >= 800 + 2 * TvHeader.inset) const TvHeaderBrand() else const LurokaMark(size: 24),
              FocusableTabChip(
                focusNode: _back,
                editorial: true,
                label: t.common.home,
                isSelected: false,
                onSelect: widget.onNavigation,
                onNavigateLeft: () {
                  if (TvEdgeMenuHost.open(context)) return;
                  if (_sidebarBack) widget.onSidebar?.call();
                },
                onNavigateRight: _filters.first.requestFocus,
                onNavigateDown: () => _focusIndex(_selected),
              ),
              const SizedBox(height: 22, child: VerticalDivider(width: 8)),
            ] else ...[
              FocusableButton(
                autoScroll: false,
                focusNode: _back,
                onPressed: widget.onNavigation,
                onNavigateLeft: () {
                  if (TvEdgeMenuHost.open(context)) return;
                  if (_sidebarBack) widget.onSidebar?.call();
                },
                onNavigateRight: _filters.first.requestFocus,
                onNavigateDown: () => _focusIndex(_selected),
                child: IconButton(
                  tooltip: t.common.back,
                  onPressed: widget.onNavigation,
                  icon: const Icon(Icons.arrow_back_rounded, size: 21),
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.favorite_rounded, color: colors.primary, size: 22),
              if (width > 760) ...[
                const SizedBox(width: 8),
                ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: width * .14),
                  child: Text(
                    t.libraries.filterCategories.favorites,
                    style: theme.textTheme.titleLarge?.copyWith(fontSize: 20, fontWeight: FontWeight.w600),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
              const SizedBox(height: 22, child: VerticalDivider(width: 30)),
            ],
            Expanded(
              child: Theme(
                data: theme.copyWith(textTheme: theme.textTheme.copyWith(labelLarge: filterStyle)),
                child: LayoutBuilder(
                  builder: (_, bounds) {
                    final slot = (bounds.maxWidth / chips.length).clamp(filterWidth - 24, filterWidth);
                    return TabChipStrip(
                      children: [for (final chip in chips) SizedBox(width: slot, child: chip)],
                    );
                  },
                ),
              ),
            ),
            for (final (i, (node, icon, label, action)) in actions.indexed)
              FocusableButton(
                focusNode: node,
                autoScroll: false,
                unfocusedOpacity: 1,
                onPressed: action,
                onNavigateLeft: (i == 0 ? _filters[lastFilterIndex] : actions[i - 1].$1).requestFocus,
                onNavigateRight: i + 1 < actions.length ? actions[i + 1].$1.requestFocus : widget.onUtilities,
                onNavigateUp: _cinema ? focusContent : widget.onNavigation,
                onNavigateDown: () => _focusIndex(_selected),
                child: SizedBox.square(
                  dimension: width >= 820 ? 42 : 36,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    key: node == _animeSettingsFocus ? const ValueKey('favorites_options') : null,
                    tooltip: label,
                    onPressed: action,
                    isSelected: node == _animeSettingsFocus && _hideWatchedShows,
                    icon: AppIcon(
                      icon,
                      size: 20,
                      color: node == _animeSettingsFocus && _hideWatchedShows ? colors.primary : null,
                    ),
                  ),
                ),
              ),
            if (_cinema) ...[const SizedBox(height: 22, child: VerticalDivider(width: 14)), widget.utilities!],
          ],
        ),
      );
    }
    final mobile = PlatformDetector.isMobile(context);
    final stacked = narrow && (!mobile || hasAnime || width < 380 || MediaQuery.textScalerOf(context).scale(14) > 15);
    final filters = stacked ? Wrap(spacing: 8, runSpacing: 4, children: chips) : TabChipStrip(children: chips);
    final actions = [
      if (mobile && !stacked)
        IconButton(
          focusNode: _sortFocus,
          onPressed: _chooseSort,
          tooltip: _sortLabel(_sort),
          icon: const Icon(Icons.sort),
        )
      else
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: narrow ? math.max(0.0, width - 160) : math.min(250.0, width * 0.4)),
          child: FocusableButton(
            focusNode: _sortFocus,
            autoScroll: false,
            onPressed: () => unawaited(_chooseSort()),
            onNavigateLeft: _filters[lastFilterIndex].requestFocus,
            onNavigateRight: _watchedFilterFocus.requestFocus,
            onNavigateUp: PlatformDetector.isTV()
                ? widget.onNavigation
                : narrow
                ? _filters[_filterIndex].requestFocus
                : _focusOverview,
            onNavigateDown: () => _focusIndex(0),
            child: TextButton.icon(
              onPressed: () => unawaited(_chooseSort()),
              style: TextButton.styleFrom(foregroundColor: colors.onSurface),
              icon: const AppIcon(Symbols.sort_rounded, size: 18),
              label: Text(_sortLabel(_sort), maxLines: 1, overflow: TextOverflow.ellipsis),
            ),
          ),
        ),
      FocusableButton(
        focusNode: _watchedFilterFocus,
        autoScroll: false,
        onPressed: _toggleWatchedShows,
        onNavigateLeft: _sortFocus.requestFocus,
        onNavigateRight: _viewFocus.requestFocus,
        onNavigateDown: () => _focusIndex(0),
        child: IconButton(
          key: const ValueKey('favorites_hide_watched_shows'),
          onPressed: _toggleWatchedShows,
          tooltip: t.downloads.unwatchedOnly,
          isSelected: _hideWatchedShows,
          icon: const AppIcon(Symbols.visibility_off_rounded, size: 21),
        ),
      ),
      FocusableButton(
        focusNode: _viewFocus,
        autoScroll: false,
        onPressed: _toggleView,
        onNavigateLeft: _watchedFilterFocus.requestFocus,
        onNavigateRight: _animeSettingsFocus.requestFocus,
        onNavigateUp: PlatformDetector.isTV()
            ? widget.onNavigation
            : narrow
            ? _filters[_filterIndex].requestFocus
            : _focusOverview,
        onNavigateDown: () => _focusIndex(0),
        child: IconButton(
          onPressed: _toggleView,
          tooltip: _list ? t.settings.gridView : t.settings.listView,
          icon: AppIcon(_list ? Symbols.grid_view_rounded : Symbols.view_list_rounded, size: 21),
        ),
      ),
    ];
    return Padding(
      padding: mobile
          ? const EdgeInsets.symmetric(horizontal: 6)
          : const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      child: stacked
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                filters,
                Row(mainAxisAlignment: MainAxisAlignment.end, children: actions),
              ],
            )
          : Row(
              children: [
                Expanded(child: filters),
                const SizedBox(width: 8),
                ...actions,
              ],
            ),
    );
  }

  @override
  void dispose() {
    _focusGeneration++;
    _header.dispose();
    _back.dispose();
    _preview.dispose();
    _scroll.dispose();
    for (final node in [
      ..._filters,
      _overview,
      _sortFocus,
      _viewFocus,
      _watchedFilterFocus,
      _refreshFocus,
      _animeSettingsFocus,
      _animeEmptyFocus,
      _retryFocus,
    ]) {
      node.dispose();
    }
    disposeGridFocusNodes();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Provider<PosterClientResolver>.value(
      value: widget.resolveClient,
      child: SettingsBuilder(
        prefs: const [
          SettingsService.posterDetails,
          SettingsService.hideSpoilers,
          SettingsService.favoritesPosterSize,
          SettingsService.favoritesPreview,
        ],
        builder: _buildFavorites,
      ),
    );
  }

  Widget _touchHero({bool split = false}) => ValueListenableBuilder<HomePreview?>(
    valueListenable: _preview,
    builder: (context, preview, _) {
      if (preview == null || _visible.isEmpty) return const SizedBox.shrink();
      final item = _visible[_selected];
      final art = preview.artwork.globalKey == item.globalKey ? preview.artwork : preview.item;
      return TouchSpotlightCarousel(
        key: const ValueKey('favorites_hero'),
        count: _visible.length,
        index: _selected,
        active: _active,
        pinned: _pinnedPreview,
        gallery: split ? _scroll : null,
        onChanged: (index) => setState(() => _select(index)),
        child: TouchSpotlight(
          favorite: true,
          item: preview.item,
          artwork: art,
          client: widget.resolveClient(art),
          onDetails: () => widget.onOpen(item),
          onPlay:
              widget.onPlay != null &&
                  widget.resolveClient(item) != null &&
                  (item.kind == MediaKind.movie || item.kind == MediaKind.show || item.kind == MediaKind.episode)
              ? () => widget.onPlay!(item)
              : null,
        ),
      );
    },
  );

  Widget _touchGallery(BuildContext context, BoxConstraints viewport, double textScale) {
    final theme = Theme.of(context);
    final previewEnabled = SettingsService.instance.read(SettingsService.favoritesPreview);
    final split =
        previewEnabled &&
        PlatformDetector.isLandscapeTablet(context) &&
        viewport.maxHeight > 390 &&
        _visible.isNotEmpty;
    final header = Padding(
      padding: const EdgeInsetsDirectional.only(start: 16, end: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(
              t.libraries.filterCategories.favorites,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
          ),
          if (textScale <= 1.3 &&
              viewport.maxWidth >= 350 &&
              (_visible.isNotEmpty || !widget.loading && widget.errorMessage == null))
            Text(t.discover.titleCount(n: _visible.length), style: theme.textTheme.labelMedium),
          IconButton(
            key: const ValueKey('favorites_anime_settings'),
            onPressed: _manageAnime,
            tooltip: t.animeFavorites.manage,
            icon: const Icon(Icons.tune),
          ),
          IconButton(
            onPressed: () => showTouchPosterOptions(
              context,
              sizePref: SettingsService.favoritesPosterSize,
              actions: [(icon: Icons.refresh, label: t.common.refresh, action: widget.onRefresh)],
            ),
            tooltip: t.titlePage.more,
            icon: const Icon(Icons.more_horiz_rounded),
          ),
        ],
      ),
    );
    final controls = _buildControls(context, viewport.maxWidth);
    return Column(
      children: [
        if (split)
          Row(
            children: [
              SizedBox(width: viewport.maxWidth * .4, child: header),
              Expanded(child: controls),
            ],
          )
        else
          header,
        ..._status(theme),
        Expanded(
          child: split
              ? Row(
                  children: [
                    Expanded(flex: 4, child: _touchHero(split: true)),
                    Expanded(flex: 6, child: _catalog(textScale, split: true)),
                  ],
                )
              : _catalog(
                  textScale,
                  header: Column(
                    children: [
                      if (previewEnabled && _visible.isNotEmpty && viewport.maxHeight >= 390)
                        SizedBox(
                          height:
                              (viewport.maxWidth * .56).clamp(195.0, 340.0) +
                              (textScale - 1).clamp(0, 2) * 80 +
                              (_visible.length > 1 ? 18 : 0),
                          child: _touchHero(),
                        ),
                      controls,
                    ],
                  ),
                ),
        ),
      ],
    );
  }

  Widget _buildFavorites(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final tv = PlatformDetector.isTV();
    return Focus(
      canRequestFocus: false,
      onKeyEvent: (_, event) => handleBackKeyAction(
        event,
        _sidebarBack ? widget.onSidebar! : (_cinema ? handleCinemaBack : widget.onNavigation),
      ),
      child: TvScreenInsets(
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, viewport) {
              final textScale = MediaQuery.textScalerOf(context).scale(14) / 14;
              if (tv) return _gallery(context, viewport, textScale);
              if (PlatformDetector.isMobile(context)) return _touchGallery(context, viewport, textScale);
              _showPreview = viewport.maxWidth >= 700 && viewport.maxHeight >= 400 && textScale <= 1.5;
              const compactHeroHeight = 88.0;
              final heroHeight = _collapsed ? compactHeroHeight : (viewport.maxHeight * 0.36).clamp(140.0, 280.0);
              return TweenAnimationBuilder<double>(
                tween: Tween<double>(end: heroHeight),
                duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 240),
                curve: Curves.easeOutCubic,
                onEnd: () => _reveal(_selected),
                builder: (context, animatedHeroHeight, _) => Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
                      child: Row(
                        children: [
                          AppIcon(Symbols.favorite_rounded, fill: 1, size: 22, color: colors.primary),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              t.libraries.filterCategories.favorites,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
                            ),
                          ),
                          if ((viewport.maxWidth >= 400 || textScale <= 1.2) &&
                              (widget.items.isNotEmpty || (!widget.loading && widget.errorMessage == null)))
                            Text(
                              t.discover.titleCount(n: _visible.length),
                              style: theme.textTheme.labelMedium?.copyWith(color: colors.onSurfaceVariant),
                            ),
                          const SizedBox(width: 12),
                          FocusableButton(
                            focusNode: _animeSettingsFocus,
                            autoScroll: false,
                            onPressed: () => unawaited(_manageAnime()),
                            onNavigateUp: widget.onNavigation,
                            onNavigateLeft: _viewFocus.requestFocus,
                            onNavigateRight: _refreshFocus.requestFocus,
                            onNavigateDown: focusContent,
                            child: IconButton(
                              key: const ValueKey('favorites_anime_settings'),
                              onPressed: () => unawaited(_manageAnime()),
                              tooltip: t.animeFavorites.manage,
                              icon: const AppIcon(Symbols.tune_rounded, size: 22),
                            ),
                          ),
                          FocusableButton(
                            focusNode: _refreshFocus,
                            autoScroll: false,
                            onPressed: widget.onRefresh,
                            onNavigateUp: widget.onNavigation,
                            onNavigateLeft: _animeSettingsFocus.requestFocus,
                            onNavigateDown: focusContent,
                            child: IconButton(
                              onPressed: widget.onRefresh,
                              tooltip: t.common.refresh,
                              icon: const AppIcon(Symbols.refresh_rounded, size: 22),
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (_showPreview && _visible.isNotEmpty)
                      SizedBox(
                        key: const ValueKey('favorites_hero'),
                        height: animatedHeroHeight,
                        child: animatedHeroHeight < 65
                            ? null
                            : ValueListenableBuilder<HomePreview?>(
                                valueListenable: _preview,
                                builder: (context, preview, _) {
                                  if (preview == null) return const SizedBox.shrink();
                                  return StudioCinematicSpotlight(
                                    item: preview.item,
                                    artwork: preview.artwork,
                                    client: widget.resolveClient(preview.artwork),
                                    tint: colors.primary,
                                    collapsed: _collapsed,
                                    overviewFocus: _overview,
                                    onOverview: () => unawaited(_showOverview()),
                                    onNavigateUp: _refreshFocus.requestFocus,
                                    onNavigateDown: () => _focusIndex(_selected),
                                  );
                                },
                              ),
                      ),
                    _buildControls(context, viewport.maxWidth),
                    ..._status(theme),
                    Expanded(child: _catalog(textScale)),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  List<Widget> _status(ThemeData theme) => [
    if (widget.errorMessage != null && widget.items.isNotEmpty)
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
        child: Row(
          children: [
            Expanded(child: Text(widget.errorMessage!, style: theme.textTheme.bodySmall)),
            FocusableButton(
              focusNode: _retryFocus,
              onPressed: widget.onRefresh,
              child: TextButton(onPressed: widget.onRefresh, child: Text(t.common.retry)),
            ),
          ],
        ),
      ),
    SizedBox(
      height: 2,
      child: widget.loading && _visible.isNotEmpty ? const LinearProgressIndicator(minHeight: 2) : null,
    ),
  ];

  Widget _catalog(double textScale, {Widget? header, bool split = false}) => LayoutBuilder(
    builder: (context, bounds) {
      final tv = PlatformDetector.isTV();
      final touch = PlatformDetector.isMobile(context);
      final gallery = tv && !_list;
      final inset = tv || touch ? 10.0 : 20.0;
      final contentSizedRows = _contentSizedRows;
      final gap = touch
          ? 6.0
          : gallery
          ? 12.0
          : 16.0;
      final width = math.max(1.0, bounds.maxWidth - inset * 2);
      final density = SettingsService.instance.read(SettingsService.favoritesPosterSize).clamp(1, 5);
      _columns = _list
          ? 1
          : gallery
          ? 6 - density
          : touch
          ? touchPosterColumns(context, width, split: split, sizePref: SettingsService.favoritesPosterSize)
          : (width / 160).floor().clamp(1, 6);
      final cellWidth = (width - (_columns - 1) * gap) / _columns;
      final caption = tv || touch || _list || !SettingsService.instance.read(SettingsService.posterDetails)
          ? 0.0
          : 56.0 * textScale;
      final twoRows = math.max(48.0, (bounds.maxHeight - 2 * inset - gap) / 2);
      final posterWidth = gallery ? math.min(cellWidth, twoRows / 1.28 * math.max(1.0, (density - 1) / 2)) : cellWidth;
      final extent = _list
          ? (tv ? 112.0 : 104.0) * textScale
          : gallery && density <= 3
          ? math.min(twoRows, posterWidth * 1.55)
          : posterWidth * 1.5 + caption;
      final rowGap = gallery || touch ? gap : 20.0;
      _rowExtent = extent + rowGap;
      final geometry = (_columns, extent, bounds.maxHeight);
      if (_geometry != geometry) {
        _geometry = geometry;
        if (!touch) _reveal(_selected);
      }
      final cards = SliverChildBuilderDelegate(
        (context, index) => _buildFavoriteCard(
          context,
          index,
          width: _list ? cellWidth : posterWidth,
          height: contentSizedRows ? null : extent,
          split: split,
        ),
        childCount: _visible.length,
        findChildIndexCallback: (key) {
          if (key is! ValueKey<String>) return null;
          final index = _visible.indexWhere((item) => item.globalKey == key.value);
          return index < 0 ? null : index;
        },
      );
      return CustomScrollView(
        key: ValueKey(_list ? 'favorites_list' : 'favorites_grid'),
        controller: _scroll,
        primary: false,
        slivers: [
          if (header != null) SliverToBoxAdapter(child: header),
          if (widget.loading && widget.items.isEmpty)
            if (PlatformDetector.isMobile(context)) const PosterLoadingSliver() else LoadingIndicatorBox.sliver
          else if (widget.errorMessage != null && widget.items.isEmpty)
            SliverErrorState(
              message: widget.errorMessage!,
              onRetry: widget.onRefresh,
              actionFocusNode: _retryFocus,
              onActionNavigateUp: focusContent,
              onActionBack: _sidebarBack ? widget.onSidebar : (_cinema ? focusContent : widget.onNavigation),
            )
          else if (_visible.isEmpty)
            SliverEmptyState(
              message: _hideWatchedShows && widget.items.isNotEmpty
                  ? '${t.downloads.unwatchedOnly} · ${t.messages.noItemsAvailable}'
                  : _animeOnly
                  ? t.animeFavorites.empty
                  : t.messages.noItemsAvailable,
              icon: Symbols.favorite_border_rounded,
              onAction: _animeOnly ? () => unawaited(_manageAnime()) : null,
              actionLabel: _animeOnly ? t.animeFavorites.manage : null,
              actionFocusNode: _animeOnly ? _animeEmptyFocus : null,
              onActionNavigateUp: focusContent,
              onActionBack: _sidebarBack ? widget.onSidebar : (_cinema ? focusContent : widget.onNavigation),
            )
          else
            SliverPadding(
              padding: tv ? EdgeInsets.all(inset) : EdgeInsets.fromLTRB(inset, 12, inset, 28),
              sliver: contentSizedRows
                  ? SliverList(delegate: cards)
                  : SliverGrid(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: _columns,
                        mainAxisExtent: extent,
                        crossAxisSpacing: gap,
                        mainAxisSpacing: rowGap,
                      ),
                      delegate: cards,
                    ),
            ),
        ],
      );
    },
  );

  Widget _buildFavoriteCard(
    BuildContext context,
    int index, {
    required double width,
    required double? height,
    required bool split,
  }) {
    final item = _visible[index];
    final copies = item.kind == MediaKind.show ? _copiesFor(item) : const <MediaItem>[];
    if (_active && TickerMode.valuesOf(context).enabled) _groupedWatch?.check(copies);
    final node = focusNodeForIndex(
      index,
      getGridItemFocusNode(0, prefix: 'favorites_item'),
      prefix: 'favorites_item',
      itemIdentity: item.globalKey,
    );
    return KeyedSubtree(
      key: ValueKey(item.globalKey),
      child: MouseRegion(
        onEnter: PlatformDetector.isMobile(context) ? null : (_) => _select(index),
        child: Padding(
          padding: EdgeInsets.only(bottom: height == null && index < _visible.length - 1 ? 20 : 0),
          child: Align(
            alignment: Alignment.topCenter,
            child: Container(
              width: width,
              height: height,
              foregroundDecoration: split && index == _selected
                  ? BoxDecoration(
                      border: Border.all(color: Theme.of(context).colorScheme.primary, width: 2),
                      borderRadius: BorderRadius.circular(9),
                    )
                  : null,
              child: FocusableMediaCard(
                groupedShowWatchStatus: _watchStatus(copies),
                item: item.copyWith(
                  raw: {
                    ...?item.raw,
                    'lurokaLibraryCaptions': true,
                    'lurokaCopyCount': widget.copyCount?.call(item) ?? 1,
                  },
                ),
                focusNode: node,
                viewModeOverride: _list ? ViewMode.list : ViewMode.grid,
                fullBleedImage:
                    !_list &&
                    (PlatformDetector.isTV() ||
                        PlatformDetector.isMobile(context) ||
                        !SettingsService.instance.read(SettingsService.posterDetails)),
                showPosterDetails:
                    !_list &&
                    (PlatformDetector.isTV() || PlatformDetector.isMobile(context)) &&
                    SettingsService.instance.read(SettingsService.posterDetails),
                disableScale: _list,
                autoScroll: false,
                showServerName: _list,
                libraryName: _list ? item.libraryTitle : null,
                onTap: () {
                  if (split && _selected != index) {
                    _pinPreview(index);
                  } else {
                    unawaited(_open(index));
                  }
                },
                onRefresh: (_) => widget.onRefresh(),
                onFocusChange: (focused) {
                  trackGridItemFocus(index, focused);
                  if (!focused) return;
                  if (PlatformDetector.isMobile(context)) {
                    if (split && _selected != index) _pinPreview(index);
                    return;
                  }
                  if (!PlatformDetector.isTV() && !_collapsed) setState(() => _collapsed = true);
                  _select(index);
                  _reveal(index);
                  evictDistantFocusNodes(index);
                },
                onNavigateUp: index < _columns
                    ? () {
                        if (_collapsed) setState(() => _collapsed = false);
                        focusContent();
                      }
                    : () => _focusIndex(index - _columns),
                onNavigateDown: () {
                  if ((index ~/ _columns + 1) * _columns < _visible.length) _focusIndex(index + _columns);
                },
                onNavigateLeft: index % _columns == 0
                    ? () {
                        if (TvEdgeMenuHost.open(context)) return;
                        if (_sidebarBack) {
                          widget.onSidebar?.call();
                        } else {
                          _focusOverview();
                        }
                      }
                    : () => _focusIndex(index - 1),
                onNavigateRight: () {
                  if (_columns > 1 && index + 1 < _visible.length) _focusIndex(index + 1);
                },
                onBack: _sidebarBack
                    ? widget.onSidebar
                    : PlatformDetector.isTV()
                    ? focusContent
                    : widget.onNavigation,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

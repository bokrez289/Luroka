import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../i18n/strings.g.dart';
import '../media/home_layout.dart';
import '../media/home_spotlight.dart';
import '../media/ids.dart';
import '../media/media_hub.dart';
import '../media/media_item.dart';
import '../media/media_kind.dart';
import '../media/media_item_types.dart';
import '../navigation/navigation_tabs.dart';
import '../providers/discover_provider.dart';
import '../providers/catalog_sources_provider.dart';
import '../providers/home_layout_provider.dart';
import '../providers/home_favorites_snapshot.dart';
import '../providers/home_taste_provider.dart';
import '../providers/multi_server_provider.dart';
import '../providers/studios_provider.dart';
import '../providers/trending_spotlight_provider.dart';
import '../services/settings_service.dart';
import '../utils/provider_extensions.dart';
import '../utils/platform_detector.dart';
import '../utils/formatters.dart';
import 'luroka_mark.dart';
import 'media_grid_delegate.dart';
import 'optimized_media_image.dart';
import 'settings_builder.dart';
import 'mobile_home_carousel.dart';
import 'studio_card.dart';
import 'home_dashboard.dart';
import '../focus/locked_hub_controller.dart';

/// Non-interactive miniature of the current profile's already-loaded Home.
/// Draft overrides let onboarding preview choices without saving them.
class LiveHomePreview extends StatelessWidget {
  const LiveHomePreview({
    super.key,
    this.layout,
    this.showSpotlight,
    this.phoneCinematic,
    this.tabletMarquee,
    this.tabletTonightPicks,
    this.posterDetails,
    this.episodeThumbnails,
    this.livingSpotlight,
    this.nextUpLandscape,
    this.focusedSetting,
    this.previewKey,
    this.showNavigation = false,
    this.libraryNavigationKey,
    this.showEmptyExample = false,
    this.focusPosters = false,
    this.showBrowsePreview = false,
    this.tvCinematic,
    this.viewportHeight,
  });

  final HomeLayout? layout;
  final bool? showSpotlight;
  final bool? phoneCinematic;
  final bool? tabletMarquee;
  final bool? tabletTonightPicks;
  final bool? posterDetails;
  final bool? episodeThumbnails;
  final bool? livingSpotlight;
  final bool? nextUpLandscape;
  final String? focusedSetting;
  final Key? previewKey;
  final bool showNavigation;
  final GlobalKey? libraryNavigationKey;
  final bool showEmptyExample;
  final bool focusPosters;
  final bool showBrowsePreview;
  final bool? tvCinematic;
  final double? viewportHeight;

  @override
  Widget build(BuildContext context) {
    final discover = context.watch<DiscoverProvider?>();
    final savedLayout = context.watch<HomeLayoutProvider?>()?.layout;
    final favorites = context.watch<HomeFavoritesSnapshot?>()?.items ?? const <MediaItem>[];
    final taste = context.watch<HomeTasteProvider?>()?.signals ?? const [];
    final studios = context.watch<StudiosProvider?>()?.groups ?? const <StudioGroup>[];
    final trending = context.watch<TrendingSpotlightProvider?>()?.items ?? const <MediaItem>[];
    final servers = context.watch<MultiServerProvider?>();
    final hasLiveTv = servers?.hasLiveTv ?? false;
    final phone = PlatformDetector.isMobile(context) && MediaQuery.sizeOf(context).shortestSide < 600;
    final home = layout ?? savedLayout ?? HomeLayout();
    final groups = home.arrangeStudios(studios, (group) => group.key);
    final homeRows = home.arrange(
      buildHomeRows(
        hubs: discover?.hubs ?? const [],
        onDeck: discover?.onDeck ?? const [],
        pins: home.pins,
        studios: groups.map((group) => group.homeItem).toList(),
        continueWatchingTitle: t.discover.continueWatching,
        nextUpTitle: t.discover.nextUp,
        pinnedTitle: t.homeLayout.pinnedCollections,
        studiosTitle: t.studios.title,
        splitContinueWatching: home.splitContinueWatching,
      ),
    );
    final recent = showBrowsePreview
        ? homeRows.where((row) => row.isRecentlyAddedHub && row.items.isNotEmpty).firstOrNull
        : null;
    final rows = showBrowsePreview
        ? [?recent, ...homeRows.where((row) => row != recent && row.id != homeStudiosId && row.items.isNotEmpty)]
        : focusPosters
        ? homeRows.where((row) => row.id != homeStudiosId && row.items.isNotEmpty).toList()
        : homeRows;
    // Empty libraries still need a neutral illustration of the selected layout.
    final examples = buildHomeRows(
      hubs: const [],
      onDeck: const [],
      pins: const [],
      continueWatchingTitle: t.discover.continueWatching,
      nextUpTitle: t.discover.nextUp,
      pinnedTitle: t.homeLayout.pinnedCollections,
      splitContinueWatching: home.splitContinueWatching,
      includeEmpty: true,
    ).where((row) => row.id == homeContinueWatchingId || row.id == homeNextUpId).toList();
    final placeholderRows = focusPosters ? examples : home.arrange(examples);
    final visibleRows = rows.isEmpty ? placeholderRows : rows;
    // Keep the studio shelf visible in the miniature even on a long Home page.
    final displayRows = visibleRows.take(phone ? 3 : 4).toList();
    final studioRow = visibleRows.where((row) => row.id == homeStudiosId).firstOrNull;
    if (studioRow != null && !displayRows.contains(studioRow)) {
      displayRows[displayRows.length - 1] = studioRow;
    }
    final progress = rows
        .where((row) => row.id == homeContinueWatchingId || row.id == homeNextUpId)
        .expand((row) => row.items)
        .toList();
    final selected = selectPersonalSpotlight(
      source: home.spotlightSource,
      visibleRows: rows,
      onDeck: progress,
      trending: trending
          .where((item) => rows.any((row) => row.items.any((entry) => entry.globalKey == item.globalKey)))
          .toList(),
      favoritesSnapshot: favorites,
      viewingSignals: taste,
      onlineServerIds: context.watch<MultiServerProvider?>()?.onlineServerIds.toSet(),
      continueTitle: t.discover.continueWatching,
      nextTitle: t.homeLayout.spotlightNextUp,
      favoritesTitle: t.homeLayout.spotlightFavorites,
      recentTitle: t.discover.recentlyAdded,
      trendingTitle: t.homeLayout.spotlightTrending,
      inspiredTitle: t.homeLayout.spotlightInspired,
    );
    final hero = home.spotlightSource == HomeSpotlightSource.trending ? trending.firstOrNull : selected.firstOrNull?.$1;

    return SettingsBuilder(
      prefs: const [
        SettingsService.showHeroSection,
        SettingsService.posterDetails,
        SettingsService.homeEpisodeThumbnails,
        SettingsService.tvNextUpLandscape,
        SettingsService.tvLivingSpotlight,
        SettingsService.homeHeroSize,
        SettingsService.phoneCinematicSpotlight,
        SettingsService.tabletMarquee,
        SettingsService.tabletTonightPicks,
        SettingsService.phoneSpotlightSize,
        SettingsService.homePosterSize,
        SettingsService.gridSpacing,
        SettingsService.homeShelfItemCount,
        SettingsService.showExploreTab,
        SettingsService.showLiveTvTab,
        SettingsService.tvEdgeMenu,
      ],
      builder: (context) {
        final settings = SettingsService.instance;
        final colors = Theme.of(context).colorScheme;
        final showHero = !showBrowsePreview && (showSpotlight ?? settings.read<bool>(SettingsService.showHeroSection));
        final details = posterDetails ?? settings.read<bool>(SettingsService.posterDetails);
        final wide = episodeThumbnails ?? settings.read<bool>(SettingsService.homeEpisodeThumbnails);
        if (PlatformDetector.isTV() &&
            (showBrowsePreview ||
                !showEmptyExample ||
                rows.isNotEmpty ||
                displayRows.isEmpty ||
                livingSpotlight != null)) {
          final progress = focusedSetting == homeContinueWatchingId;
          final target = focusedSetting == SettingsService.tvNextUpLandscape.key
              ? homeNextUpId
              : progress || focusedSetting == SettingsService.homeEpisodeThumbnails.key
              ? homeContinueWatchingId
              : null;
          final tvRows = [...rows];
          if (target != null ||
              (tvRows.isEmpty &&
                  !showBrowsePreview &&
                  (livingSpotlight != null ||
                      focusedSetting == SettingsService.tvLivingSpotlight.key ||
                      focusedSetting == SettingsService.showHeroSection.key))) {
            for (final id in [
              if (progress && home.splitContinueWatching) homeNextUpId,
              target ?? homeContinueWatchingId,
            ]) {
              final match = tvRows.indexWhere((row) => row.id == id && row.items.isNotEmpty);
              final sample = match >= 0
                  ? tvRows.removeAt(match)
                  : MediaHub(
                      id: id,
                      title: id == homeNextUpId ? t.discover.nextUp : t.discover.continueWatching,
                      type: 'episode',
                      items: List.generate(
                        5,
                        (i) => MediaItem.plex(
                          id: 'preview-$i',
                          kind: MediaKind.episode,
                          title: t.discover.tvShow,
                          grandparentTitle: t.discover.tvShow,
                          parentIndex: 1,
                          index: i + 1,
                          durationMs: 2700000,
                          viewOffsetMs: id == homeNextUpId ? 0 : (i + 1) * 360000,
                        ),
                      ),
                    );
              tvRows.insert(0, sample);
            }
          }
          final tabs = showNavigation
              ? NavigationTab.getVisibleTabs(
                  isOffline: false,
                  hasLiveTv: hasLiveTv && settings.read(SettingsService.showLiveTvTab),
                  hasExplore:
                      settings.read(SettingsService.showExploreTab) &&
                      (context.watch<CatalogSourcesProvider?>()?.hasAnySource ?? false),
                  hasFavorites: servers?.hasUserFavorites ?? false,
                ).where(
                  (tab) =>
                      tab.id != NavigationTabId.downloads &&
                      tab.id != NavigationTabId.settings &&
                      tab.id != NavigationTabId.search,
                )
              : const <NavigationTab>[];
          final sideMenu = settings.read(SettingsService.tvEdgeMenu);
          return LayoutBuilder(
            builder: (context, bounds) {
              final width = bounds.maxWidth;
              final size = Size(width, viewportHeight ?? width * 9 / 16);
              final dashboard = HomeDashboard(
                key: ValueKey((showBrowsePreview, focusedSetting, showHero)),
                rows: showBrowsePreview && rows.isEmpty
                    ? [
                        MediaHub(
                          id: 'preview.recentlyadded',
                          title: t.discover.recentlyAdded,
                          type: 'show',
                          items: [MediaItem.plex(id: 'preview-show', kind: MediaKind.show, title: t.discover.tvShow)],
                        ),
                      ]
                    : tvRows,
                onDeck: discover?.onDeck ?? const [],
                toolbar: const SizedBox.shrink(),
                showToolbar: false,
                tvDockHeight: showNavigation ? 54 : 0,
                focusMemory: HubFocusMemory(),
                resolveClient: (item) =>
                    item.serverId == null ? null : context.tryGetMediaClientForServer(ServerId(item.serverId!)),
                onPlay: (_) {},
                onDetails: (_) {},
                onResume: (_) {},
                onSidebar: () {},
                onToolbar: () {},
                onRefresh: (_) {},
                onRemoveFromContinueWatching: () {},
                loadMoreItems: (_) => null,
                active: false,
                previewEpisodeThumbnails: wide,
                previewLivingSpotlight: livingSpotlight,
                previewNextUpLandscape: nextUpLandscape,
                previewPosterDetails: details,
                previewTvCinematic: tvCinematic,
                showFeature: showHero,
                spotlightSource: home.spotlightSource,
                trendingItems: trending,
                favoriteSnapshot: favorites,
                viewingSignals: taste,
                onlineServerIds: rows.isEmpty ? null : context.watch<MultiServerProvider?>()?.onlineServerIds.toSet(),
                previewScrollController: PrimaryScrollController.maybeOf(context),
              );
              return DecoratedBox(
                key: previewKey,
                decoration: BoxDecoration(color: Theme.of(context).scaffoldBackgroundColor),
                child: SizedBox.fromSize(
                  size: size,
                  child: MediaQuery(
                    data: MediaQuery.of(context).copyWith(size: size),
                    child: ExcludeFocus(
                      child: IgnorePointer(
                        child: showNavigation
                            ? Stack(
                                children: [
                                  Positioned.fill(top: 54, child: dashboard),
                                  Container(
                                    height: 54,
                                    padding: const EdgeInsets.symmetric(horizontal: 20),
                                    color: showHero ? Colors.transparent : colors.surface,
                                    child: Row(
                                      children: [
                                        const LurokaMark(size: 23),
                                        const SizedBox(width: 14),
                                        for (final tab in tabs)
                                          Flexible(
                                            child: Padding(
                                              padding: const EdgeInsetsDirectional.only(start: 18),
                                              child: Text(
                                                tab.getLabel(),
                                                key: tab.id == NavigationTabId.libraries ? libraryNavigationKey : null,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: tab.id == NavigationTabId.discover
                                                    ? TextStyle(color: colors.primary, fontWeight: FontWeight.w700)
                                                    : null,
                                              ),
                                            ),
                                          ),
                                        if (sideMenu) ...[
                                          const Spacer(),
                                          Icon(Icons.menu_open_rounded, color: colors.primary),
                                          const SizedBox(width: 8),
                                          Flexible(
                                            child: Text(
                                              t.tvEdgeMenu.both,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                ],
                              )
                            : dashboard,
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        }
        final heroHeight = switch (settings.read(SettingsService.homeHeroSize)) {
          HomeHeroSize.compact => 46.0,
          HomeHeroSize.small => 64.0,
          HomeHeroSize.medium => 82.0,
          HomeHeroSize.large => 100.0,
        };
        return ExcludeFocus(
          child: IgnorePointer(
            child: DecoratedBox(
              key: previewKey,
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                border: Border.all(color: colors.outlineVariant),
                borderRadius: BorderRadius.circular(12),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const LurokaMark(size: 16),
                          const SizedBox(width: 6),
                          Text(
                            'LUROKA',
                            style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: colors.onSurface),
                          ),
                          const Spacer(),
                          if (hasLiveTv && settings.read(SettingsService.showLiveTvTab)) ...[
                            Text(t.navigation.liveTv, style: TextStyle(fontSize: 8, color: colors.onSurfaceVariant)),
                            const SizedBox(width: 6),
                          ],
                          if (settings.read(SettingsService.showExploreTab))
                            Icon(Icons.explore_outlined, size: 14, color: colors.onSurfaceVariant),
                          const SizedBox(width: 6),
                          Icon(Icons.search, size: 15, color: colors.onSurface),
                        ],
                      ),
                      if (showHero) ...[
                        const SizedBox(height: 8),
                        PlatformDetector.isMobile(context)
                            ? phone
                                  ? _phoneHero(context, hero, home.spotlightSource, selected.firstOrNull?.$2.title)
                                  : _tabletHero(
                                      context,
                                      home.spotlightSource == HomeSpotlightSource.trending
                                          ? trending
                                          : [for (final entry in selected) entry.$1],
                                      selected.firstOrNull?.$2.title,
                                      {for (final entry in selected) entry.$1.globalKey: entry.$2.title},
                                    )
                            : _hero(context, hero, heroHeight, home.spotlightSource),
                      ],
                      for (final row in displayRows) ...[
                        const SizedBox(height: 8),
                        Text(
                          row.title,
                          key: ValueKey('live-home-row-${row.id}'),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: colors.onSurface, fontSize: 10, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        if (row.id == homeStudiosId) _studios(context, groups) else _cards(context, row, details, wide),
                      ],
                      const SizedBox(height: 6),
                      Text(
                        t.tvSettingsV2.previewShelfCount(count: settings.read(SettingsService.homeShelfItemCount)),
                        key: const ValueKey('home-preview-shelf-count'),
                        style: TextStyle(fontSize: 9, color: colors.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _tabletHero(BuildContext context, List<MediaItem> picks, String? label, Map<String, String> labels) {
    final size = MediaQuery.sizeOf(context);
    final settings = SettingsService.instance;
    final marquee = tabletMarquee ?? settings.read<bool>(SettingsService.tabletMarquee);
    final tonightPicks = tabletTonightPicks ?? settings.read<bool>(SettingsService.tabletTonightPicks);
    final items = picks.isNotEmpty
        ? picks
        : const [
            MediaItem.plex(id: 'sample-sand', kind: MediaKind.movie, title: 'Sea of Sand'),
            MediaItem.plex(id: 'sample-light', kind: MediaKind.show, title: 'Afterglow'),
            MediaItem.plex(id: 'sample-red', kind: MediaKind.movie, title: 'Red Country'),
          ];
    return FittedBox(
      key: const ValueKey('live-home-spotlight'),
      fit: BoxFit.contain,
      child: SizedBox(
        width: size.width,
        height: MobileHomeCarousel.heightFor(
          context,
          size.width,
          availableHeight: size.height * .68,
          marqueeOverride: marquee,
          picksOverride: tonightPicks,
        ),
        child: MobileHomeCarousel(
          key: ValueKey((marquee, tonightPicks)),
          marqueeOverride: marquee,
          picksOverride: tonightPicks,
          items: items,
          label: label ?? t.lurokaWorkspace.spotlight,
          labelFor: (item) => labels[item.globalKey] ?? label ?? t.lurokaWorkspace.spotlight,
          resolveClient: (item) =>
              item.serverId == null ? null : context.tryGetMediaClientForServer(ServerId(item.serverId!)),
          onPlay: (_) {},
          onDetails: (_) {},
          active: false,
        ),
      ),
    );
  }

  /// Mirrors the phone carousel's portrait poster and separate caption rather
  /// than cropping the artwork into the landscape TV Spotlight.
  Widget _phoneHero(BuildContext context, MediaItem? item, HomeSpotlightSource source, String? selectedLabel) {
    final colors = Theme.of(context).colorScheme;
    final label = switch (source) {
      HomeSpotlightSource.forYou => t.homeLayout.spotlightForYou,
      HomeSpotlightSource.trending => t.homeLayout.spotlightTrending,
      HomeSpotlightSource.continueWatching => t.homeLayout.spotlightContinue,
    };
    final cinematic = phoneCinematic ?? SettingsService.instance.read<bool>(SettingsService.phoneCinematicSpotlight);
    if (item != null || cinematic) {
      final sample = item ?? MediaItem.plex(id: 'preview', kind: MediaKind.movie, title: t.discover.movie);
      return LayoutBuilder(
        builder: (context, bounds) => SizedBox(
          key: const ValueKey('live-home-spotlight'),
          height: MobileHomeCarousel.heightFor(
            context,
            bounds.maxWidth,
            cinematicOverride: cinematic,
            availableHeight: MediaQuery.sizeOf(context).height - 100,
          ),
          child: MobileHomeCarousel(
            key: const ValueKey('live-home-phone-spotlight'),
            cinematicOverride: cinematic,
            items: [sample],
            label: selectedLabel ?? label,
            resolveClient: (entry) =>
                entry.serverId == null ? null : context.tryGetMediaClientForServer(ServerId(entry.serverId!)),
            onPlay: (_) {},
            onDetails: (_) {},
            active: false,
          ),
        ),
      );
    }
    final poster = item == null
        ? null
        : item.isEpisode
        ? item.grandparentThumbPath ?? item.parentThumbPath ?? item.thumbPath
        : item.thumbPath ?? item.artPath;
    return Column(
      key: const ValueKey('live-home-spotlight'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(color: colors.onSurface, fontSize: 9, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 4),
        Center(
          child: FractionallySizedBox(
            widthFactor: .62,
            child: Container(
              key: const ValueKey('live-home-phone-spotlight'),
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(color: colors.surfaceContainerLow, borderRadius: BorderRadius.circular(8)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: SizedBox(
                      height: 108,
                      child: AspectRatio(
                        aspectRatio: 2 / 3,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: item == null
                              ? ColoredBox(
                                  color: colors.surfaceContainerHighest,
                                  child: Center(
                                    child: Icon(Icons.movie_outlined, size: 20, color: colors.onSurfaceVariant),
                                  ),
                                )
                              : _image(context, item, poster, fit: BoxFit.contain),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    item?.displayTitle ?? t.tvSettingsV2.previewPlaceholder,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: colors.onSurface, fontSize: 9, fontWeight: FontWeight.w800),
                  ),
                  if (item?.year != null)
                    Text('${item!.year}', style: TextStyle(color: colors.onSurfaceVariant, fontSize: 8)),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(color: colors.primary, borderRadius: BorderRadius.circular(4)),
                    child: Text(
                      item?.hasActiveProgress == true ? t.common.resume : t.common.play,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: colors.onPrimary, fontSize: 8),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 12,
                height: 3,
                decoration: BoxDecoration(color: colors.onSurface, borderRadius: BorderRadius.circular(3)),
              ),
              const SizedBox(width: 3),
              Icon(Icons.circle, size: 3, color: colors.onSurfaceVariant),
              const SizedBox(width: 3),
              Icon(Icons.circle, size: 3, color: colors.onSurfaceVariant),
            ],
          ),
        ),
      ],
    );
  }

  Widget _hero(BuildContext context, MediaItem? item, double height, HomeSpotlightSource source) {
    final colors = Theme.of(context).colorScheme;
    final label = switch (source) {
      HomeSpotlightSource.forYou => t.homeLayout.spotlightForYou,
      HomeSpotlightSource.trending => t.homeLayout.spotlightTrending,
      HomeSpotlightSource.continueWatching => t.homeLayout.spotlightContinue,
    };
    return ClipRRect(
      key: const ValueKey('live-home-spotlight'),
      borderRadius: BorderRadius.circular(7),
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (item == null)
              ColoredBox(
                color: colors.surfaceContainerHigh,
                child: Center(
                  child: Text(
                    t.tvSettingsV2.previewPlaceholder,
                    style: TextStyle(fontSize: 9, color: colors.onSurfaceVariant),
                  ),
                ),
              )
            else ...[
              _image(
                context,
                item,
                item.isEpisode
                    ? item.grandparentArtPath ?? item.parentThumbPath ?? item.artPath ?? item.thumbPath
                    : item.artPath ?? item.thumbPath,
              ),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [Colors.black87, Colors.transparent],
                  ),
                ),
              ),
            ],
            Positioned(
              left: 7,
              bottom: 6,
              right: 7,
              child: Text(
                item?.displayTitle ?? label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: item == null ? colors.onSurface : Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _image(BuildContext context, MediaItem item, String? path, {BoxFit fit = BoxFit.cover}) => OptimizedMediaImage(
    client: item.serverId == null ? null : context.tryGetMediaClientForServer(ServerId(item.serverId!)),
    imagePath: path,
    width: 150,
    height: 100,
    fit: fit,
  );

  Widget _cards(BuildContext context, MediaHub row, bool details, bool episodeThumbnails) {
    final colors = Theme.of(context).colorScheme;
    final progress = row.id == homeContinueWatchingId || row.id == homeNextUpId;
    final landscape = progress && episodeThumbnails;
    final mobile = PlatformDetector.isMobile(context);
    final tablet = mobile && MediaQuery.sizeOf(context).shortestSide >= 600;
    final viewportWidth = MediaQuery.sizeOf(context).width - 20;
    final cardWidth = tablet
        ? MediaGridDelegate.cellWidth(
            context: context,
            availableWidth: viewportWidth,
            density: SettingsService.instance.read(SettingsService.homePosterSize),
            useWideAspectRatio: landscape,
          )
        : 0.0;
    final slots = tablet ? (viewportWidth / cardWidth).ceil().clamp(2, 12) : 4;
    final count = row.items.isEmpty ? slots : row.items.length.clamp(0, slots);
    String? episodeLabel(MediaItem item) => progress && !landscape && item.isEpisode
        ? formatSeasonEpisodeLabel(item.parentIndex, item.index) ??
              (item.index != null
                  ? 'E${item.index}'
                  : item.parentIndex != null
                  ? 'S${item.parentIndex}'
                  : null)
        : null;
    final cards = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < count; i++) ...[
          if (i > 0) const SizedBox(width: 5),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AspectRatio(
                  aspectRatio: landscape ? 16 / 9 : 2 / 3,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: row.items.isEmpty
                        ? ColoredBox(color: colors.surfaceContainerHigh)
                        : Stack(
                            fit: StackFit.expand,
                            children: [
                              _image(
                                context,
                                row.items[i],
                                row.items[i].isEpisode && !landscape
                                    ? row.items[i].grandparentThumbPath ??
                                          row.items[i].parentThumbPath ??
                                          row.items[i].thumbPath
                                    : row.items[i].thumbPath,
                              ),
                              if (!details && episodeLabel(row.items[i]) != null)
                                Positioned(
                                  left: 0,
                                  right: 0,
                                  bottom: 0,
                                  child: ColoredBox(
                                    color: Colors.black87,
                                    child: Text(
                                      episodeLabel(row.items[i])!,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 8,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                  ),
                ),
                if (details) ...[
                  const SizedBox(height: 3),
                  Text(
                    row.items.isEmpty
                        ? t.profileSetupGuide.previewPoster
                        : (episodeLabel(row.items[i]) ??
                              (row.items[i].isEpisode && !landscape
                                  ? row.items[i].grandparentTitle ?? row.items[i].displayTitle
                                  : row.items[i].displayTitle)),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 8, color: colors.onSurface),
                  ),
                  if (row.items.isNotEmpty && (row.items[i].year != null || row.items[i].rating != null))
                    Text(
                      [
                        if (row.items[i].year != null) '${row.items[i].year}',
                        if (row.items[i].rating != null) '★ ${row.items[i].rating!.toStringAsFixed(1)}',
                      ].join(' · '),
                      maxLines: 1,
                      style: TextStyle(fontSize: 7, color: colors.onSurfaceVariant),
                    ),
                ],
              ],
            ),
          ),
        ],
        for (var i = count; i < slots; i++) ...[const SizedBox(width: 5), const Expanded(child: SizedBox())],
      ],
    );
    if (!mobile) return cards;
    return LayoutBuilder(
      builder: (context, bounds) => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SizedBox(width: tablet ? slots * cardWidth + (slots - 1) * 5 : bounds.maxWidth * 1.6, child: cards),
      ),
    );
  }

  Widget _studios(BuildContext context, List<StudioGroup> groups) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final group in groups.take(4)) ...[
            StudioCard(
              key: ValueKey('live-home-studio-${group.key}'),
              item: group.homeItem,
              width: 160,
              height: 92,
              onTap: () {},
            ),
          ],
        ],
      ),
    );
  }
}

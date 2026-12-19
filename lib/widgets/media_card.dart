import 'dart:async';
import 'dart:ui';
import '../media/ids.dart';

import 'package:flutter/material.dart';
import 'container_artwork_fallback.dart';
import '../utils/server_label_policy.dart';
import 'package:intl/intl.dart';
import 'package:luroka/widgets/app_icon.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:provider/provider.dart';
import '../focus/card_focus_scope.dart';
import '../focus/focus_theme.dart';
import '../focus/input_mode_tracker.dart';
import '../i18n/app_locale_utils.dart';
import '../media/catalog_item_ref.dart';
import '../media/media_item.dart';
import '../media/show_watch_status.dart';
import '../media/media_item_types.dart';
import '../media/media_kind.dart';
import '../media/media_playlist.dart';
import '../mixins/context_menu_tap_mixin.dart';
import '../models/catalog/catalog_item.dart';
import '../models/catalog/catalog_labels.dart';
import '../models/catalog/catalog_metadata.dart';
import '../providers/download_provider.dart';
import '../providers/seerr_requests_provider.dart';
import '../providers/watch_state_store.dart';
import '../services/download_storage_service.dart';
import '../services/settings_service.dart';
import '../services/kids_profile_service.dart';
import 'catalog_context_menu.dart';
import 'settings_builder.dart';
import 'seerr_request_status.dart';
import 'remaining_episodes_badge.dart';
import 'media_progress_bar.dart';
import 'watched_indicator.dart';
import '../utils/content_utils.dart';
import '../utils/media_image_helper.dart';
import '../utils/platform_detector.dart';
import '../utils/provider_extensions.dart';
import '../utils/formatters.dart';
import '../utils/media_navigation_helper.dart';
import '../utils/text_measure_cache.dart';
import '../theme/mono_tokens.dart';
import '../i18n/strings.g.dart';
import 'media_context_menu.dart';
import 'media_card_list_layout.dart';
import 'backend_badge.dart';
import 'optimized_media_image.dart';
import 'tv_poster_title.dart';
import 'touch_poster_title.dart';
import 'media_rating_badge.dart';
import '../screens/libraries/tv_library_posters.dart';

Widget _posterTitle(BuildContext context, Text title) => PlatformDetector.isTV()
    ? TvPosterTitle(title: title)
    : PlatformDetector.isMobile(context) && title.maxLines == 1 ? TouchPosterTitle(title: title) : title;

const _failedPosterUrlCacheLimit = 512;
final _failedPosterUrls = <String>{};

bool _hasFailedPosterUrl(String? url) => url != null && _failedPosterUrls.contains(url);

void _rememberFailedPosterUrl(String? url) {
  if (url == null || url.isEmpty) return;
  _failedPosterUrls.remove(url);
  _failedPosterUrls.add(url);
  if (_failedPosterUrls.length > _failedPosterUrlCacheLimit) {
    _failedPosterUrls.remove(_failedPosterUrls.first);
  }
}

const int _catalogBadgeLimit = 3;
String? _compactNumberLocale;
NumberFormat? _compactNumberFormatter;
String? _percentNumberLocale;
NumberFormat? _percentNumberFormatter;

String _formatCompactCatalogNumber(num value) {
  final locale = LocaleSettings.currentLocale.intlLocaleName;
  if (_compactNumberFormatter == null || _compactNumberLocale != locale) {
    _compactNumberLocale = locale;
    _compactNumberFormatter = NumberFormat.compact(locale: locale);
  }
  return _compactNumberFormatter!.format(value);
}

String _formatCatalogPercent(double value) {
  final locale = LocaleSettings.currentLocale.intlLocaleName;
  if (_percentNumberFormatter == null || _percentNumberLocale != locale) {
    _percentNumberLocale = locale;
    _percentNumberFormatter = NumberFormat.percentPattern(locale);
  }
  return _percentNumberFormatter!.format(value);
}

/// Composes the "PG-13 • 2006 • 2h 10min • 7.7★" line under a card.
///
/// [compact] is for the poster grid, where the line is one ellipsized row a
/// third of the screen wide. Measured on a Pixel 7, the full order spends the
/// whole row on `PG-13 • 2006 • 2h 10mi…` and truncates the rating away —
/// the one value this line exists to show. The compact form therefore leads
/// with the rating and drops certification, edition, genres and studio, all
/// of which the detail screen and the search list still render in full.
String _buildMediaMetadataLine(MediaItem item, {CatalogItem? catalogItem, bool compact = false}) {
  final chapterStart = item.raw?['detailChapterStart'];
  if (chapterStart is int) return formatDurationTimestamp(Duration(milliseconds: chapterStart));
  if (item.raw?['lurokaLibraryCaptions'] == true) {
    final imdb = posterRatingFor(item);
    return [if (item.year != null) '${item.year}', if (imdb != null) 'IMDb ${formatRating(imdb.value)}'].join(' · ');
  }
  final parts = <String>[];

  if (item.kind == MediaKind.collection) {
    final count = item.childCount ?? item.leafCount;
    if (count != null && count > 0) {
      parts.add(t.playlists.itemCount(count: count));
    }
    return parts.join(' • ');
  }

  String? ratingPart() {
    final imdb = posterRatingFor(item);
    if (imdb != null && (catalogItem?.source == CatalogSourceId.seerr || imdb.source == 'imdb')) {
      return 'IMDb ${formatRating(imdb.value)}';
    }
    if (item.rating case final rating?) {
      final votes = compact ? null : catalogItem?.votes;
      final voteSuffix = votes != null && votes > 0 ? ' (${_formatCompactCatalogNumber(votes)})' : '';
      return '${formatRating(rating)}★$voteSuffix';
    }
    return null;
  }

  if (compact) {
    if (ratingPart() case final rating?) parts.add(rating);
    if (item.year case final year?) parts.add('$year');
    if (item.durationMs case final durationMs? when !item.isShow) parts.add(formatDurationTextual(durationMs));
    return parts.join(' • ');
  }

  if (item.contentRating case final contentRating? when contentRating.isNotEmpty) {
    final formatted = formatContentRating(contentRating);
    if (formatted.isNotEmpty) parts.add(formatted);
  }
  if (item.year case final year?) parts.add('$year');
  if (item.editionTitle case final editionTitle?) parts.add(editionTitle);
  if (item.durationMs case final durationMs? when !item.isShow) parts.add(formatDurationTextual(durationMs));
  if (ratingPart() case final rating?) parts.add(rating);

  if (catalogItem != null) {
    final genres = catalogItem.genres;
    if (genres != null && genres.isNotEmpty) {
      parts.add(genres.length == 1 ? genres.first : '${genres.first}, ${genres[1]}');
    }
  }

  final studio = item.studio ?? catalogItem?.network;
  if (studio != null && studio.isNotEmpty) parts.add(studio);
  return parts.join(' • ');
}

/// The single announcement used for a media card.
///
/// TV browse rails also use this label for their fixed semantic selection
/// proxy, so the accessible description stays identical when the animated
/// card subtree is excluded from semantics.
String mediaCardSemanticLabel(Object item, {ShowWatchStatus? groupedShowWatchStatus}) {
  // Playlists don't expose kind, so build a simple localized label and exit early
  if (item is MediaPlaylist) {
    final count = item.leafCount;
    final countText = count != null ? ', ${t.playlists.itemCount(count: count)}' : '';
    return '${item.displayTitle}, ${t.playlists.playlist}$countText';
  }

  if (item is! MediaItem) {
    return '$item';
  }

  String baseLabel;
  switch (item.kind) {
    case MediaKind.episode:
      final episodeInfo = item.parentIndex != null && item.index != null ? 'S${item.parentIndex} E${item.index}' : '';
      baseLabel = t.accessibility.mediaCardEpisode(title: item.displayTitle, episodeInfo: episodeInfo);
    case MediaKind.season:
      final seasonInfo = item.title?.isNotEmpty == true
          ? item.title!
          : item.index != null
          ? t.common.seasonNumber(number: item.index!)
          : '';
      baseLabel = t.accessibility.mediaCardSeason(title: item.displayTitle, seasonInfo: seasonInfo);
    case MediaKind.movie:
      baseLabel = t.accessibility.mediaCardMovie(title: item.displayTitle);
    // Music reuses the "${title}, ${info}" composite of mediaCardEpisode
    // (no dedicated music keys yet; adding keys is out of scope here).
    case MediaKind.album:
      baseLabel = t.accessibility.mediaCardEpisode(title: item.displayTitle, episodeInfo: item.albumArtistTitle ?? '');
    case MediaKind.track:
      baseLabel = t.accessibility.mediaCardEpisode(title: item.displayTitle, episodeInfo: item.trackArtistTitle ?? '');
    case MediaKind.artist:
      baseLabel = item.displayTitle;
    default:
      baseLabel = t.accessibility.mediaCardShow(title: item.displayTitle);
  }

  // Play-state on an artist is noise — no watched suffix.
  if (item.kind == MediaKind.artist) return baseLabel;

  // Add watched status
  final hasActiveProgress =
      item.viewOffsetMs != null &&
      item.durationMs != null &&
      item.viewOffsetMs! > 0 &&
      item.viewOffsetMs! < item.durationMs!;

  if (hasActiveProgress) {
    final percent = ((item.viewOffsetMs! / item.durationMs!) * 100).round();
    baseLabel = '$baseLabel, ${t.accessibility.mediaCardPartiallyWatched(percent: percent)}';
  } else if (groupedShowWatchStatus?.isWatched ?? item.isWatched) {
    baseLabel = '$baseLabel, ${t.accessibility.mediaCardWatched}';
  } else if (groupedShowWatchStatus == null || groupedShowWatchStatus.remaining != null) {
    baseLabel = '$baseLabel, ${t.accessibility.mediaCardUnwatched}';
  }

  if (_seerrSearchRequest(item, item.catalogItem) case final request?) {
    baseLabel = '$baseLabel, ${request.label}${request.status == null ? '' : ', ${request.status}'}';
  } else if (_posterAvailabilityLabel(item, item.catalogItem) case final availability?) {
    baseLabel = '$baseLabel, $availability';
  }
  final copies = item.raw?['lurokaCopyCount'];
  if (copies is int && copies > 1) return '$baseLabel, ${t.personSpotlight.copies(n: copies)}';
  final versions = item.mediaVersions?.length ?? 0;
  return versions > 1 ? '$baseLabel, ${t.personSpotlight.versions(n: versions)}' : baseLabel;
}

({String label, String? status})? _seerrSearchRequest(Object item, CatalogItem? catalogItem) {
  if (item is! MediaItem || item.raw?['lurokaSeerrSearch'] != true) return null;
  if (item.raw?['lurokaSeerrPersonalRequest'] case final RequestProgress progress) {
    return (label: t.seerr.yourRequest, status: seerrRequestProgressLabel(progress));
  }
  final label = _catalogRequestBadge(catalogItem?.serverState);
  return label == null ? null : (label: label, status: null);
}

String? _posterAvailabilityLabel(Object item, CatalogItem? catalogItem) {
  if (_usesScopedSeerrAvailability(item, catalogItem)) {
    return _scopedSeerrAvailabilityLabel(item as MediaItem, catalogItem!);
  }
  if (item is MediaItem) {
    final inLibrary = item.raw?['lurokaAvailable'];
    if (inLibrary is bool) return inLibrary ? t.lurokaDiscovery.available : null;
  }
  if (catalogItem?.source != CatalogSourceId.seerr) return null;
  final state = catalogItem?.serverState;
  if (state?.availability4k == CatalogAvailability.available) return t.explore.badge.availableIn4k;
  if (state?.availability == CatalogAvailability.available) return t.explore.badge.available;
  return null;
}

bool _usesScopedSeerrAvailability(Object item, CatalogItem? catalogItem) =>
    catalogItem?.source == CatalogSourceId.seerr && item is MediaItem && item.raw?['lurokaAvailable'] is bool;

String? _scopedSeerrAvailabilityLabel(MediaItem item, CatalogItem catalogItem) {
  if (item.raw?['lurokaAvailable'] == true) return t.lurokaDiscovery.available;
  final state = catalogItem.serverState;
  if (state?.availability == CatalogAvailability.available) return t.seerr.availableInSeerr;
  if (state?.availability4k == CatalogAvailability.available) return '${t.seerr.availableInSeerr} · 4K';
  return null;
}

int? _cardCopyCount(Object item) {
  if (item is! MediaItem) return null;
  final copies = item.raw?['lurokaCopyCount'];
  if (copies is int && copies > 1) return copies;
  final versions = item.mediaVersions?.length ?? 0;
  return versions > 1 ? versions : null;
}

class MediaCard extends StatefulWidget {
  /// Either a [MediaItem] or a [MediaPlaylist]. Typed as [Object] because Dart
  /// has no nominal union type — runtime `is` checks select the variant.
  final Object item;

  /// Optional collection position announced with the card.
  final String? semanticValue;
  final double? width;
  final double? height;
  final void Function(MediaItem source)? onRefresh;
  final VoidCallback? onRemoveFromContinueWatching;
  final VoidCallback? onListRefresh; // Callback to refresh the entire parent list
  /// Overrides the card's default media navigation for specialized surfaces.
  final VoidCallback? onTap;

  /// Overrides the standard media context menu for every long-press path.
  final VoidCallback? onLongPress;

  /// Pins the card to grid or list layout regardless of the user's
  /// [SettingsService.viewMode]; null follows the setting.
  final ViewMode? viewModeOverride;
  final bool compactList;
  final bool isInContinueWatching;
  final bool showIndicators;
  final bool usesContinueWatchingAction;
  final String? collectionId; // The collection ID if displaying within a collection
  final bool isOffline; // True for downloaded content without server access
  final ShowWatchStatus? groupedShowWatchStatus;
  final bool mixedHubContext; // True when in a hub with mixed content (movies + episodes)
  final bool showServerName; // Show server name in list view (multi-server)

  /// Library name to attribute the item with in list view, resolved by the
  /// caller (see `LibrariesProvider.libraryLabelFor`). Null renders nothing.
  final String? libraryName;
  final EpisodePosterMode? episodePosterModeOverride;
  final bool useEpisodePosterFallback;
  final bool fullBleedImage;
  final Widget? posterCaption;
  final Widget? gridArtwork;
  final bool cinemaArtwork;
  final bool showPosterDetails;
  final bool discoveryPoster;
  final bool tvHomeDetails;
  final double artworkTextScale;

  /// The card sits inside its own show, as in the TV detail rail. The show
  /// name is implied by the page, so an episode's own title is the headline
  /// and the subtitle carries the episode number and runtime instead of
  /// repeating the show on every card.
  final bool showTitleImplied;

  /// Paint-time black tint amount for the artwork, from 0 (clear) to 1 (black).
  final Animation<double>? artworkDim;

  /// Overrides the silhouette inferred from the item itself. Collection and
  /// playlist records do not encode the media-library shape, so their owning
  /// surface supplies this for music libraries.
  final CardShape? cardShapeOverride;

  const MediaCard({
    super.key,
    required this.item,
    this.semanticValue,
    this.width,
    this.height,
    this.onRefresh,
    this.onRemoveFromContinueWatching,
    this.onListRefresh,
    this.onTap,
    this.onLongPress,
    this.viewModeOverride,
    this.compactList = false,
    this.isInContinueWatching = false,
    this.showIndicators = true,
    bool? usesContinueWatchingAction,
    this.collectionId,
    this.isOffline = false,
    this.groupedShowWatchStatus,
    this.mixedHubContext = false,
    this.showServerName = false,
    this.libraryName,
    this.episodePosterModeOverride,
    this.useEpisodePosterFallback = false,
    this.fullBleedImage = false,
    this.posterCaption,
    this.gridArtwork,
    this.cinemaArtwork = false,
    this.showPosterDetails = false,
    this.discoveryPoster = false,
    this.tvHomeDetails = false,
    this.artworkTextScale = 1,
    this.showTitleImplied = false,
    this.artworkDim,
    this.cardShapeOverride,
  }) : usesContinueWatchingAction = usesContinueWatchingAction ?? isInContinueWatching;

  @override
  State<MediaCard> createState() => MediaCardState();
}

class MediaCardState extends State<MediaCard> with ContextMenuTapMixin<MediaCard> {
  /// A show poster already carries the series title; identify the playable
  /// episode instead. This is independent of the general episode-number
  /// preference because progress shelves need to distinguish episodes.
  String? _progressEpisodeLabel(Object item) {
    if (item is! MediaItem || !item.isEpisode || !widget.usesContinueWatchingAction) return null;
    final mode = widget.episodePosterModeOverride ?? SettingsService.instance.read(SettingsService.episodePosterMode);
    if (mode == EpisodePosterMode.episodeThumbnail &&
        !(widget.tvHomeDetails && widget.cardShapeOverride == CardShape.wide)) {
      return null;
    }
    return formatSeasonEpisodeLabel(item.parentIndex, item.index) ??
        (item.index != null
            ? 'E${item.index}'
            : item.parentIndex != null
            ? 'S${item.parentIndex}'
            : null);
  }

  String _upcomingEpisodeLabel(MediaItem item) => [
    formatUpcomingEpisodeLabel(item),
    if (!SettingsService.instance.read(SettingsService.hideSpoilers)) item.title,
  ].whereType<String>().where((text) => text.isNotEmpty).join(' · ');

  /// Public method to trigger tap action (for keyboard/gamepad SELECT)
  void handleTap() {
    _handleTap(context, _effectiveItemForAction(context));
  }

  CatalogItem? _cachedCatalogItem;
  Color? _catalogAccent;
  String? _cachedSemanticLabel;
  AppLocale? _cachedSemanticLocale;
  bool? _cachedSemanticIsWatched;
  int? _cachedSemanticViewOffsetMs;
  int? _cachedSemanticDurationMs;

  CatalogItem? get _catalogItem => _cachedCatalogItem;

  @override
  void initState() {
    super.initState();
    _cacheCatalogItem(widget.item);
  }

  @override
  void didUpdateWidget(covariant MediaCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.item, widget.item)) {
      _cacheCatalogItem(widget.item);
      _cachedSemanticLabel = null;
    }
  }

  void _cacheCatalogItem(Object item) {
    _cachedCatalogItem = item is MediaItem ? item.catalogItem : null;
    _catalogAccent = _parseCatalogAccent(_cachedCatalogItem?.accentColor);
  }

  String _semanticLabel(Object item) {
    final mediaItem = item is MediaItem ? item : null;
    if (mediaItem?.raw?['upcomingShow'] is MediaItem) {
      final date = DateTime.tryParse(mediaItem!.originallyAvailableAt ?? '');
      return [
        mediaItem.grandparentTitle,
        formatUpcomingEpisodeLabel(mediaItem),
        if (!SettingsService.instance.read(SettingsService.hideSpoilers)) mediaItem.title,
        if (date != null) t.homeLayout.airDate(date: _upcomingDateLabel(context, mediaItem, date)),
      ].whereType<String>().where((text) => text.isNotEmpty).join(', ');
    }
    final grouped = widget.groupedShowWatchStatus;
    final isWatched = grouped == null
        ? mediaItem?.isWatched
        : grouped.remaining == null
        ? null
        : grouped.isWatched;
    final viewOffsetMs = mediaItem?.viewOffsetMs;
    final durationMs = mediaItem?.durationMs;
    final locale = LocaleSettings.currentLocale;
    final cached = _cachedSemanticLabel;
    if (cached != null &&
        _cachedSemanticLocale == locale &&
        _cachedSemanticIsWatched == isWatched &&
        _cachedSemanticViewOffsetMs == viewOffsetMs &&
        _cachedSemanticDurationMs == durationMs) {
      return cached;
    }

    final label = mediaCardSemanticLabel(item, groupedShowWatchStatus: grouped);
    _cachedSemanticLabel = label;
    _cachedSemanticLocale = locale;
    _cachedSemanticIsWatched = isWatched;
    _cachedSemanticViewOffsetMs = viewOffsetMs;
    _cachedSemanticDurationMs = durationMs;
    return label;
  }

  // Catalog stand-ins get the catalog menu at the same seams (long-press,
  // right-click, TV context-menu key) instead of the server-backed
  // MediaContextMenu, which is not in their tree.
  @override
  void showContextMenuFromTap() {
    if (!_showOverridingContextMenu(position: lastTapPosition)) super.showContextMenuFromTap();
  }

  @override
  void showContextMenu() {
    if (!_showOverridingContextMenu()) super.showContextMenu();
  }

  /// True when [MediaCard.onLongPress] or the catalog menu took the gesture.
  bool _showOverridingContextMenu({Offset? position}) {
    if (widget.onLongPress case final onLongPress?) {
      onLongPress();
      return true;
    }
    if (widget.item is MediaItem && (widget.item as MediaItem).raw?['upcomingShow'] is MediaItem) return true;
    final catalogItem = _catalogItem;
    if (catalogItem != null) {
      unawaited(showCatalogItemMenu(context, catalogItem, position: position));
      return true;
    }
    return false;
  }

  Object _effectiveItem(BuildContext context) {
    final item = widget.item;
    return item is MediaItem ? context.withFreshWatchState(item) : item;
  }

  Object _effectiveItemForAction(BuildContext context) {
    final item = widget.item;
    return item is MediaItem ? context.readFreshWatchState(item) : item;
  }

  void _handleTap(BuildContext context, Object item) async {
    // Ignore taps while context menu is open to avoid double-activating
    if (contextMenuKey.currentState?.isContextMenuOpen == true) {
      return;
    }
    if (item is MediaItem) {
      final show = item.raw?['upcomingShow'];
      if (show is MediaItem) {
        await navigateToMediaItemDetails(context, show, onRefresh: widget.onRefresh);
        return;
      }
    }
    if (widget.onTap case final onTap?) {
      onTap();
      return;
    }

    final result = await navigateToMediaItem(
      context,
      item,
      onRefresh: widget.onRefresh,
      isOffline: widget.isOffline,
      playDirectly: widget.usesContinueWatchingAction,
    );

    if (!context.mounted) return;

    switch (result) {
      case MediaNavigationResult.unsupported:
      case MediaNavigationResult.listRefreshNeeded:
        widget.onListRefresh?.call();
      case MediaNavigationResult.navigated:
      case MediaNavigationResult.librarySelected:
        // Item refresh already handled by onRefresh callback in helper
        break;
    }
  }

  /// Get the local poster path for offline mode
  String? _getLocalPosterPath(BuildContext context, Object item) {
    if (!widget.isOffline) return null;
    if (item is! MediaItem) return null;

    if (item.serverId == null) return null;

    final downloadProvider = context.read<DownloadProvider>();
    final globalKey = item.globalKey;

    // Get artwork reference and resolve to local path using hash (includes serverId)
    final artwork = downloadProvider.getArtworkPaths(globalKey);
    return artwork?.getLocalPath(DownloadStorageService.instance, ServerId(item.serverId!));
  }

  @override
  Widget build(BuildContext context) {
    return SettingsBuilder(
      prefs: const [
        SettingsService.viewMode,
        SettingsService.libraryDensity,
        SettingsService.episodePosterMode,
        SettingsService.showEpisodeNumberOnCards,
        SettingsService.hideSpoilers,
        SettingsService.showUnwatchedCount,
        SettingsService.showRemainingEpisodes,
        SettingsService.showWatchedIndicators,
        SettingsService.posterDetails,
        ...SettingsService.posterFields,
        SettingsService.catalogEpisodeInfo,
      ],
      builder: _buildContent,
    );
  }

  Widget _buildContent(BuildContext context) {
    final item = _effectiveItem(context);
    final viewMode = widget.viewModeOverride ?? SettingsService.instance.read(SettingsService.viewMode);

    final semanticLabel = _semanticLabel(item);
    final accessibleNavigation = MediaQuery.accessibleNavigationOf(context);
    final enableDetailLinks = widget.onTap == null && !(item is MediaItem && item.raw?['upcomingShow'] is MediaItem);
    final preservePointerDetailSemantics = !PlatformDetector.isTV() || accessibleNavigation;
    final preserveDetailSemantics =
        preservePointerDetailSemantics && enableDetailLinks && item is MediaItem && _hasPointerDetailLinks(item);
    final localPosterPath = _getLocalPosterPath(context, item);

    Widget cardWidget = viewMode == ViewMode.grid
        ? _buildGridCard(context, item, localPosterPath, preserveDetailSemantics: preserveDetailSemantics)
        : _MediaCardList(
            item: item,
            groupedShowWatchStatus: widget.groupedShowWatchStatus,
            onTap: () => _handleTap(context, item),
            onTapDown: storeTapPosition,
            onLongPress: showContextMenuFromTap,
            onSecondaryTapDown: storeTapPosition,
            onSecondaryTap: showContextMenuFromTap,
            density: SettingsService.instance.read(SettingsService.libraryDensity),
            isOffline: widget.isOffline,
            localPosterPath: localPosterPath,
            usesContinueWatchingAction: widget.usesContinueWatchingAction,
            showServerName: widget.showServerName && showServerLabels(context),
            libraryName: widget.libraryName,
            episodePosterModeOverride: widget.episodePosterModeOverride,
            cardShapeOverride: widget.cardShapeOverride,
            catalogItem: _catalogItem,
            enableDetailLinks: enableDetailLinks,
            compact: widget.compactList,
          );

    cardWidget = Semantics(
      container: preserveDetailSemantics,
      explicitChildNodes: preserveDetailSemantics,
      label: semanticLabel,
      value: widget.semanticValue,
      button: true,
      onTap: handleTap,
      onLongPress: showContextMenu,
      excludeSemantics: !preserveDetailSemantics,
      child: cardWidget,
    );

    // Catalog stand-ins (Explore tab) have no server-backed actions — every
    // entry in the context menu would break on serverId == null. Long-press
    // no-ops on them; taps route through the catalog branch in
    // navigateToMediaItem.
    if ((item is MediaItem && item.isCatalogItem) || widget.onLongPress != null) return cardWidget;

    // MediaContextMenu as a non-widget helper — only wrap with its key for
    // programmatic context menu access; gesture callbacks are on InkWell directly.
    return MediaContextMenu(
      key: contextMenuKey,
      item: item,
      onRefresh: widget.onRefresh,
      onRemoveFromContinueWatching: widget.onRemoveFromContinueWatching,
      onListRefresh: widget.onListRefresh,
      isInContinueWatching: widget.isInContinueWatching,
      collectionId: widget.collectionId,
      isOffline: widget.isOffline,
      child: cardWidget,
    );
  }

  /// Grid layout — inlined from former _MediaCardGrid, _PosterOverlay, and
  /// flattened Column.
  ///
  /// Cards without detail links retain one merged semantic node. Cards with
  /// pointer detail links leave those specific actions as explicit descendants
  /// of the coherent card announcement.
  Widget _buildGridCard(
    BuildContext context,
    Object item,
    String? localPosterPath, {
    required bool preserveDetailSemantics,
  }) {
    if (widget.gridArtwork case final artwork?) {
      final search = item is MediaItem && item.raw?['lurokaSeerrSearch'] == true;
      final request = search ? _seerrSearchRequest(item, _catalogItem) : null;
      return Padding(
        padding: const EdgeInsets.all(3),
        child: _buildTapRegion(
          context,
          item,
          child: CardFocusBorder(
            borderRadius: 9,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(9),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  artwork,
                  if (search || _cardCopyCount(item) != null)
                    _CatalogBadges(
                      labels: const [],
                      copyCount: _cardCopyCount(item),
                      seerrAvailability: search ? request?.label ?? _posterAvailabilityLabel(item, _catalogItem) : null,
                      personalRequestStatus: request?.status,
                      inLibrary: request == null && search && item.raw?['lurokaAvailable'] == true,
                    ),
                ],
              ),
            ),
          ),
        ),
      );
    }
    final catalogItem = _catalogItem;
    final now = catalogItem?.nextEpisode == null ? null : DateTime.now();
    final searchCard = item is MediaItem && item.raw?['lurokaSeerrSearch'] == true;
    final requestBadge = _seerrSearchRequest(item, catalogItem);
    final scopedAvailability = _usesScopedSeerrAvailability(item, catalogItem)
        ? _posterAvailabilityLabel(item, catalogItem)
        : null;
    final badgeLabels = requestBadge != null || (searchCard && scopedAvailability != null)
        ? const <String>[]
        : _buildCatalogBadgeLabels(
            catalogItem,
            now,
            showAvailability: !searchCard && scopedAvailability == null,
            limit: scopedAvailability == null ? _catalogBadgeLimit : _catalogBadgeLimit - 1,
          );
    final Widget card;
    if (widget.fullBleedImage || widget.cinemaArtwork) {
      card = LayoutBuilder(
        builder: (context, constraints) {
          final cardWidth = widget.width ?? (constraints.hasBoundedWidth ? constraints.maxWidth : null);
          final cardHeight = widget.height ?? (constraints.hasBoundedHeight ? constraints.maxHeight : null);
          if (cardHeight == null) {
            return _buildStandardGridCard(context, item, localPosterPath, badgeLabels: badgeLabels);
          }
          return _buildFullBleedGridCard(
            context,
            item,
            localPosterPath,
            width: cardWidth,
            height: cardHeight,
            badgeLabels: badgeLabels,
          );
        },
      );
    } else {
      card = _buildStandardGridCard(context, item, localPosterPath, badgeLabels: badgeLabels);
    }

    return preserveDetailSemantics ? card : MergeSemantics(child: card);
  }

  Widget _buildFullBleedGridCard(
    BuildContext context,
    Object item,
    String? localPosterPath, {
    required double? width,
    required double height,
    required List<String> badgeLabels,
  }) {
    return SizedBox(
      width: width,
      height: height,
      child: _buildTapRegion(
        context,
        item,
        child: _buildPosterStack(
          context,
          item,
          localPosterPath,
          badgeLabels: badgeLabels,
          knownWidth: width,
          knownHeight: height,
          fullBleed: true,
        ),
      ),
    );
  }

  /// Activation plus the long-press / right-click context-menu seams.
  Widget _buildTapRegion(BuildContext context, Object item, {required Widget child}) => _CardTapRegion(
    onTap: () => _handleTap(context, item),
    onTapDown: storeTapPosition,
    onLongPress: showContextMenuFromTap,
    onSecondaryTapDown: storeTapPosition,
    onSecondaryTap: showContextMenuFromTap,
    borderRadius: BorderRadius.circular(tokens(context).radiusSm),
    child: child,
  );

  /// Focus-bordered artwork with the watched indicator and catalog badges on
  /// top. Full-bleed cards clip the overlays together with the artwork;
  /// standard cards clip only the image so the overlays sit on the poster's
  /// corners.
  Widget _buildPosterStack(
    BuildContext context,
    Object item,
    String? localPosterPath, {
    required List<String> badgeLabels,
    required double? knownWidth,
    required double? knownHeight,
    required bool fullBleed,
  }) {
    final image =
        ((item is MediaItem && item.kind == MediaKind.collection && item.thumbPath == null) ||
            (item is MediaPlaylist && item.playlistType != 'audio' && item.displayImagePath == null))
        ? ContainerArtworkFallback(item: item)
        : item is MediaItem && item.raw?['detailChapterStart'] is int && item.thumbPath == null
        ? ColoredBox(
            color: Theme.of(context).colorScheme.surfaceContainerHigh,
            child: Center(
              child: Icon(
                Icons.segment_rounded,
                size: 32 * widget.artworkTextScale,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          )
        : _buildPosterImage(
            context,
            item,
            isOffline: widget.isOffline,
            localPosterPath: localPosterPath,
            mixedHubContext: widget.mixedHubContext,
            episodePosterModeOverride: widget.episodePosterModeOverride,
            cardShapeOverride: widget.cardShapeOverride,
            catalogItem: _catalogItem,
            knownWidth: knownWidth,
            knownHeight: knownHeight,
            artworkDim: widget.artworkDim,
            useEpisodePosterFallback: widget.useEpisodePosterFallback,
          );
    final isTv = PlatformDetector.isTV();
    final tvContinue = isTv && widget.cinemaArtwork && widget.isInContinueWatching && item is MediaItem;
    final upcomingDate = item is MediaItem && item.raw?['upcomingShow'] is MediaItem
        ? DateTime.tryParse(item.originallyAvailableAt ?? '')
        : null;
    final releaseCount = isTv && item is MediaItem && upcomingDate != null ? upcomingEpisodeBatch(item).length : 0;
    final remainingItem =
        widget.usesContinueWatchingAction &&
            item is MediaItem &&
            item.isEpisode &&
            SettingsService.instance.read(SettingsService.showRemainingEpisodes)
        ? item
        : null;
    final requestBadge = _seerrSearchRequest(item, _catalogItem);
    final availability = tvContinue ? null : requestBadge?.label ?? _posterAvailabilityLabel(item, _catalogItem);
    final scoped = _usesScopedSeerrAvailability(item, _catalogItem);
    final owned = widget.discoveryPoster && item is MediaItem && item.raw?['lurokaAvailable'] == true;
    final available = !scoped && availability != null;
    final recent = item is MediaItem ? (item.raw?['recentEpisodes']) : null;
    final fields = posterFields();
    final caption =
        widget.posterCaption ??
        ((isTv || PlatformDetector.isMobile(context)) &&
                fullBleed &&
                widget.showPosterDetails &&
                !tvContinue &&
                item is MediaItem &&
                (item.isMovie || item.isShow || recent != null && item.isEpisode) &&
                (recent == null || !isTv || widget.fullBleedImage) &&
                item.raw?['upcomingShow'] == null
            ? TvLibraryCaption(
                item: item, fields: fields, source: _sourceLine(context, item, overlay: true),
                episodeLabel: recent is List<MediaItem> && recent.isNotEmpty ? _recentEpisodeCode(recent) : null,
              )
            : null);
    final overlays = <Widget>[
      if (isTv &&
          caption is! TvLibraryCaption &&
          fields.imdb &&
          widget.showPosterDetails &&
          item is MediaItem &&
          !tvContinue &&
          (recent != null || item.isEpisode) &&
          item.raw?['upcomingShow'] == null &&
          remainingItem == null &&
          _cardCopyCount(item) == null &&
          badgeLabels.isEmpty)
        PositionedDirectional(start: 6, top: 6, child: HomePosterBadge(item: item)),
      if (caption != null)
        Positioned.fill(
          child: Align(alignment: Alignment.bottomCenter, child: caption),
        ),
      if (widget.posterCaption != null &&
          widget.fullBleedImage &&
          isTv &&
          item is MediaItem &&
          _cardCopyCount(item) == null &&
          (widget.libraryName != null || widget.showServerName))
        PositionedDirectional(
          start: 8,
          end: 38,
          top: 8,
          child: DecoratedBox(
            decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(4)),
            child: Padding(padding: const EdgeInsets.all(4), child: _sourceLine(context, item, overlay: true)),
          ),
        ),
      if (recent is List<MediaItem> && recent.isNotEmpty && caption is! TvLibraryCaption &&
          (isTv || !widget.fullBleedImage || widget.showPosterDetails))
        Positioned(left: 0, right: 0, bottom: 0, child: _RecentEpisodeCaption(recent)),
      for (final (label, atTop, color) in [
        if (isTv && !widget.tvHomeDetails && upcomingDate != null)
          (
            formatUpcomingDate(context, upcomingDate),
            true,
            DateUtils.isSameDay(upcomingDate.toLocal(), DateUtils.addDaysToDate(DateTime.now(), 1))
                ? const Color(0xffedcd83)
                : Colors.white,
          ),
        if (releaseCount > 1) (t.explore.episodeCount(n: releaseCount), widget.tvHomeDetails, Colors.white),
      ])
        PositionedDirectional(
          start: 5,
          end: 5,
          top: atTop ? 5 : null,
          bottom: atTop ? null : 6,
          child: Align(
            alignment: AlignmentDirectional.topStart,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: .82),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    label,
                    maxLines: 1,
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: color),
                  ),
                ),
              ),
            ),
          ),
        ),
      if ((!isTv || (fullBleed && widget.tvHomeDetails)) && item is MediaItem && item.raw?['upcomingShow'] is MediaItem)
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Color(0xee10131b)],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (!isTv)
                  Text(
                    item.grandparentTitle ?? '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
                  ),
                Text(
                  isTv ? formatUpcomingEpisodeLabel(item) ?? '' : _upcomingEpisodeLabel(item),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white70),
                ),
                if (isTv && upcomingDate != null) const SizedBox(height: 3),
                if (upcomingDate != null)
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      _upcomingDateLabel(context, item, upcomingDate),
                      maxLines: 1,
                      style: const TextStyle(color: Colors.white70),
                    ),
                  ),
              ],
            ),
          ),
        ),
      if (tvContinue)
        Positioned.fill(
          child: Align(
            alignment: Alignment.bottomCenter,
            child: FractionallySizedBox(
              widthFactor: 1,
              heightFactor: .58,
              child: const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Color(0xd9000000)],
                  ),
                ),
              ),
            ),
          ),
        ),
      if (tvContinue)
        Positioned(
          left: 12 * widget.artworkTextScale,
          right: 12 * widget.artworkTextScale,
          bottom: 12 * widget.artworkTextScale,
          child: _TvContinueArtwork(
            item: item,
            scale: widget.artworkTextScale,
            episodeLabel: _progressEpisodeLabel(item),
            details: widget.tvHomeDetails,
            landscape: widget.cardShapeOverride == CardShape.wide,
          ),
        ),
      if (!tvContinue &&
          caption == null &&
          widget.cinemaArtwork &&
          item is MediaItem &&
          item.raw?['upcomingShow'] is! MediaItem &&
          (item.isEpisode || widget.cardShapeOverride == CardShape.wide || item.raw?['detailChapterStart'] is int)) ...[
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          height: 88 * widget.artworkTextScale,
          child: const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Color(0xe6000000)],
              ),
            ),
          ),
        ),
        Positioned(
          left: 12 * widget.artworkTextScale,
          right: 12 * widget.artworkTextScale,
          bottom: 13 * widget.artworkTextScale,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _posterTitle(
                context,
                Text(
                  _progressEpisodeLabel(item) ??
                      (item.raw?['detailChapterStart'] is int
                          ? item.displayTitle
                          : widget.showTitleImplied
                          ? (item.title ?? item.displayTitle)
                          : item.grandparentTitle ?? item.displayTitle),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16 * widget.artworkTextScale,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              if (widget.isInContinueWatching && (item.durationMs ?? 0) > 0) ...[
                SizedBox(height: 4 * widget.artworkTextScale),
                Text(
                  t.dashboard.timeLeft(
                    minutes: ((item.durationMs! - (item.viewOffsetMs ?? 0)) / 60000).ceil().clamp(0, 99999),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12 * widget.artworkTextScale,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
              if (widget.showTitleImplied || item.raw?['detailChapterStart'] is int) ...[
                SizedBox(height: 3 * widget.artworkTextScale),
                Text(
                  item.raw?['detailChapterStart'] is int
                      ? _buildMediaMetadataLine(item)
                      : _MediaCardHelpers._metadataSubtitleText(item, catalogMetadata: '', showTitleImplied: true) ??
                            '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: Colors.white70, fontSize: 11 * widget.artworkTextScale),
                ),
              ],
            ],
          ),
        ),
      ],
      if (!tvContinue &&
          widget.cinemaArtwork &&
          item is MediaItem &&
          item.hasActiveProgress &&
          (item.durationMs ?? 0) > 0)
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: LinearProgressIndicator(
            minHeight: 3 * widget.artworkTextScale,
            value: ((item.viewOffsetMs ?? 0) / item.durationMs!).clamp(0.0, 1.0),
            color: Theme.of(context).colorScheme.primary,
            backgroundColor: Colors.white24,
          ),
        ),
      if (tvContinue && item.hasActiveProgress)
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: MediaProgressBar(viewOffset: item.viewOffsetMs!, duration: item.durationMs!, minHeight: 3),
        ),
      if (widget.showIndicators && !tvContinue && item is MediaItem && _showsWatchedIndicator(item))
        WatchedIndicator(
          item: item,
          groupedShowWatchStatus: widget.groupedShowWatchStatus,
          progressHeight: isTv && widget.isInContinueWatching ? 3 : null,
        ),
      if (owned)
        const PositionedDirectional(
          top: 6,
          end: 6,
          child: DecoratedBox(
            key: ValueKey('media-availability-check'),
            decoration: BoxDecoration(color: Colors.black87, shape: BoxShape.circle),
            child: Padding(
              padding: EdgeInsets.all(3),
              child: Icon(Icons.check_rounded, size: 15, color: Color(0xff73eac4)),
            ),
          ),
        ),
      if ((!owned && availability != null) ||
          (!tvContinue && badgeLabels.isNotEmpty) ||
          _cardCopyCount(item) != null ||
          remainingItem != null)
        _CatalogBadges(
          available: available && !owned,
          seerrAvailability: scoped && !owned ? availability : null,
          inLibrary: requestBadge == null && item is MediaItem && item.raw?['lurokaAvailable'] == true,
          personalRequestStatus: requestBadge?.status,
          copyCount: _cardCopyCount(item),
          remainingItem: remainingItem,
          labels: tvContinue ? const [] : badgeLabels,
        ),
    ];
    return ExcludeSemantics(
      child: _CatalogFocusBorder(
        accentColor: _catalogAccent,
        borderRadius: widget.cinemaArtwork ? 6 : _posterFocusRadius(context, item),
        child: fullBleed
            ? (widget.cinemaArtwork
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: Stack(fit: StackFit.expand, children: [image, ...overlays]),
                    )
                  : _clipPosterImage(context, item, Stack(fit: StackFit.expand, children: [image, ...overlays])))
            : Stack(children: [_clipPosterImage(context, item, image), ...overlays]),
      ),
    );
  }

  Widget _buildStandardGridCard(
    BuildContext context,
    Object item,
    String? localPosterPath, {
    required List<String> badgeLabels,
  }) {
    // Compute actual poster dimensions from card dimensions
    final posterWidth = widget.width != null ? widget.width! - 6 : null;
    final posterHeight = widget.height;
    final progressEpisodeLabel = _progressEpisodeLabel(item);
    final tvProgressDetails = PlatformDetector.isTV() && widget.isInContinueWatching && item is MediaItem;
    final landscape = tvProgressDetails && widget.cardShapeOverride == CardShape.wide && widget.tvHomeDetails;
    final tvUpcomingDetails = PlatformDetector.isTV() && item is MediaItem && item.raw?['upcomingShow'] is MediaItem;
    final showTitle =
        item is! MediaItem ||
        !(item.isShow || item.isMovie) ||
        !(widget.showPosterDetails ||
            item.raw?['lurokaLibraryCaptions'] == true ||
            SettingsService.instance.read(SettingsService.posterDetails)) ||
        SettingsService.instance.read(SettingsService.posterTitle);
    final titleStyle = TextStyle(
      fontWeight: PlatformDetector.isMobile(context) ? .w700 : .w600,
      fontSize: KidsProfileService.instance.useKidsTheme ? 16 : 13,
      height: 1.2,
    );

    // The focus border hugs the poster (captions stay outside it), matching
    // the full-bleed card treatment.
    final poster = _buildPosterStack(
      context,
      item,
      localPosterPath,
      badgeLabels: badgeLabels,
      knownWidth: _catalogItem != null ? posterWidth : (posterHeight != null ? posterWidth : null),
      knownHeight: posterHeight,
      fullBleed: false,
    );

    return SizedBox(
      width: widget.width,
      child: _buildTapRegion(
        context,
        item,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(3, 3, 3, 1),
          child: Column(
            mainAxisSize: .min,
            crossAxisAlignment: .start,
            children: [
              if (posterHeight != null)
                SizedBox(width: double.infinity, height: posterHeight, child: poster)
              else
                Expanded(child: poster),
              // Grid cells (no fixed height; the Expanded poster absorbs the
              // delta) grow the poster→title gap with the grid-spacing
              // setting. Fixed-height hub-row cards keep 2px — their
              // fixed text band cannot absorb more.
              SizedBox(
                height: posterHeight != null ? 2 : context.settingsRead(SettingsService.gridSpacing).posterTitleGap,
              ),
              if (showTitle &&
                  widget.onTap == null &&
                  progressEpisodeLabel == null &&
                  !tvProgressDetails &&
                  !tvUpcomingDetails &&
                  !widget.tvHomeDetails &&
                  item is MediaItem &&
                  !_impliesShowTitle(item) &&
                  _hasClickableTitle(item))
                _ClickableText(
                  text: item.displayTitle,
                  posterTitle: true,
                  style: titleStyle,
                  onTap: () => _navigateToFocusedDetail(context, item, isOffline: widget.isOffline),
                )
              else if (showTitle && !tvUpcomingDetails)
                ExcludeSemantics(
                  child: SizedBox(
                    // Keep the remaining time and progress aligned across one- and two-line titles.
                    height: tvProgressDetails
                        ? MediaQuery.textScalerOf(context).scale(titleStyle.fontSize!) * (landscape ? 1.2 : 2.4) + 1
                        : null,
                    child: _posterTitle(
                      context,
                      Text(
                        (tvProgressDetails
                                ? (item.isEpisode ? item.grandparentTitle ?? item.displayTitle : item.displayTitle)
                                : progressEpisodeLabel) ??
                            switch (item) {
                              MediaPlaylist(:final title) => title,
                              final MediaItem episode when _impliesShowTitle(episode) =>
                                episode.title ?? episode.displayTitle,
                              _ => (item as MediaItem).displayTitle,
                            },
                        maxLines: landscape
                            ? 1
                            : tvProgressDetails ||
                                  widget.tvHomeDetails ||
                                  item is MediaPlaylist ||
                                  (item is MediaItem && item.kind == MediaKind.collection)
                            ? 2
                            : 1,
                        overflow: .ellipsis,
                        style: titleStyle,
                      ),
                    ),
                  ),
                ),
              if (tvProgressDetails)
                _TvContinueDetails(
                  item: item,
                  episodeLabel: progressEpisodeLabel,
                  allowTwoLines: widget.tvHomeDetails && !landscape,
                  landscape: landscape,
                )
              else if (tvUpcomingDetails) ...[
                if (widget.tvHomeDetails) ...[
                  const SizedBox(height: 2),
                  _MediaCardHelpers._caption(context, formatUpcomingEpisodeLabel(item) ?? ''),
                  if (DateTime.tryParse(item.originallyAvailableAt ?? '') case final date?)
                    Padding(
                      padding: const EdgeInsets.only(top: 3),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          '•  ${formatUpcomingDate(context, date)}',
                          maxLines: 1,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.primary,
                            fontSize: 11,
                            height: 1.2,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                ],
              ] else if (item is MediaPlaylist)
                _MediaCardHelpers.buildPlaylistMeta(context, item)
              else if (item is MediaItem && progressEpisodeLabel != null) ...[
                if (!(SettingsService.instance.read(SettingsService.hideSpoilers) && item.shouldHideSpoiler) &&
                    item.title?.trim().isNotEmpty == true &&
                    item.title != item.grandparentTitle)
                  _MediaCardHelpers._caption(context, item.title!, scrollTitle: true),
              ] else if (item is MediaItem &&
                  item.isEpisode &&
                  widget.usesContinueWatchingAction &&
                  PlatformDetector.isMobile(context) &&
                  !_impliesShowTitle(item) &&
                  item.displaySubtitle?.trim().isNotEmpty == true)
                _buildEpisodeSubtitleRow(
                  context,
                  item,
                  style: _MediaCardHelpers._captionStyle(context),
                  enableDetailLinks: widget.onTap == null && item.parentId != null,
                  isOffline: widget.isOffline,
                  scrollOnMobile: true,
                  hideTitle: SettingsService.instance.read(SettingsService.hideSpoilers) && item.shouldHideSpoiler,
                )
              else if (item is MediaItem)
                _MediaCardHelpers.buildMetadataSubtitle(
                  context,
                  item,
                  isOffline: widget.isOffline,
                  enableDetailLinks: widget.onTap == null,
                  showTitleImplied: _impliesShowTitle(item),
                  catalogItem: _catalogItem,
                  posterDetails:
                      widget.showPosterDetails || SettingsService.instance.read(SettingsService.posterDetails),
                ),
              if (item is MediaItem) ?_sourceLine(context, item),
            ],
          ),
        ),
      ),
    );
  }

  Widget? _sourceLine(BuildContext context, MediaItem item, {bool overlay = false}) {
    final server = widget.showServerName && showServerLabels(context) ? item.serverName : null;
    if (server == null && widget.libraryName == null) return null;
    final color = overlay ? Colors.white70 : tokens(context).textMuted.withValues(alpha: .6);
    return ExcludeSemantics(
      child: Row(
        children: [
          BackendBadge(backend: item.backend, size: 12, color: color),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              [?server, ?widget.libraryName].join(' • '),
              maxLines: 1,
              overflow: .ellipsis,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: color, fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }

  bool _impliesShowTitle(MediaItem item) => widget.showTitleImplied && item.isEpisode;
}

String formatUpcomingDate(BuildContext context, DateTime date) {
  final local = date.toLocal();
  final now = DateTime.now();
  final day = DateUtils.dateOnly(local);
  if (day == DateUtils.dateOnly(now)) return t.showSchedule.today;
  if (day == DateTime(now.year, now.month, now.day + 1)) return t.showSchedule.tomorrow;
  return MaterialLocalizations.of(context).formatMediumDate(local);
}

String _upcomingDateLabel(BuildContext context, MediaItem item, DateTime date) {
  final day = formatUpcomingDate(context, date);
  final count = upcomingEpisodeBatch(item).length;
  return count < 2 ? day : toBulletedString([t.explore.episodeCount(n: count), day]);
}

class _MediaCardList extends StatelessWidget {
  /// Either a [MediaItem] or a [MediaPlaylist].
  final Object item;
  final ShowWatchStatus? groupedShowWatchStatus;
  final VoidCallback onTap;
  final VoidCallback onLongPress;
  final void Function(TapDownDetails)? onTapDown;
  final VoidCallback? onSecondaryTap;
  final void Function(TapDownDetails)? onSecondaryTapDown;
  final int density;
  final bool isOffline;
  final String? localPosterPath;
  final bool usesContinueWatchingAction;
  final bool showServerName;
  final String? libraryName;
  final EpisodePosterMode? episodePosterModeOverride;
  final CardShape? cardShapeOverride;
  final bool enableDetailLinks;
  final CatalogItem? catalogItem;
  final bool compact;

  const _MediaCardList({
    required this.item,
    this.groupedShowWatchStatus,
    required this.onTap,
    required this.onLongPress,
    this.onTapDown,
    this.onSecondaryTap,
    this.onSecondaryTapDown,
    required this.density,
    this.isOffline = false,
    this.localPosterPath,
    this.usesContinueWatchingAction = false,
    this.showServerName = false,
    this.libraryName,
    this.episodePosterModeOverride,
    this.cardShapeOverride,
    this.catalogItem,
    required this.enableDetailLinks,
    this.compact = false,
  });

  CardShape _cardShape() {
    if (cardShapeOverride case final shape?) return shape;
    if (item is! MediaItem) return CardShape.poster;
    final EpisodePosterMode mode =
        episodePosterModeOverride ?? SettingsService.instance.read(SettingsService.episodePosterMode);
    return (item as MediaItem).cardShape(mode);
  }

  double _posterWidth() => compact
      ? (_cardShape() == CardShape.wide ? 96 : 54)
      : MediaCardListLayout.posterWidth(density: density, shape: _cardShape());

  double _posterHeight() => compact
      ? (_cardShape() == CardShape.poster ? 81 : 54)
      : MediaCardListLayout.posterHeight(density: density, shape: _cardShape());

  double get _titleFontSize => compact ? 16 : 13 + LibraryDensity.factor(density) * 3; // 13–16

  double get _metadataFontSize => compact ? 12 : 10 + LibraryDensity.factor(density) * 3; // 10–13

  double get _subtitleFontSize => 11 + LibraryDensity.factor(density) * 3; // 11–14

  double get _summaryFontSize {
    // Summary uses the same sizing as metadata text
    return _metadataFontSize;
  }

  int get _summaryMaxLines => density <= 2 ? 2 : density; // 2, 2, 3, 4, 5

  /// Whether the row shows its source line. A requested server name (multi-
  /// server surfaces) and a resolved library label both reveal the full
  /// provenance — backend icon, server name, library name — so the reader
  /// never has to guess which part is which.
  bool get _showsSource {
    final it = item;
    if (it is! MediaItem) return false;
    return (showServerName && it.serverName != null) || libraryName != null;
  }

  String _buildMetadataLine() {
    final current = item;
    if (current is MediaPlaylist) {
      final parts = <String>[];
      if (current.leafCount != null && current.leafCount! > 0) {
        parts.add(t.playlists.itemCount(count: current.leafCount!));
      }
      if (current.durationMs case final durationMs?) {
        parts.add(formatDurationTextual(durationMs));
      }
      if (current.smart) parts.add(t.playlists.smartPlaylist);
      return parts.join(' • ');
    }
    return current is MediaItem ? _buildMediaMetadataLine(current, catalogItem: catalogItem, compact: compact) : '';
  }

  String? _buildSubtitleText() {
    if (item is MediaPlaylist) {
      return null;
    } else if (item is MediaItem) {
      final mi = item as MediaItem;

      // Music: a track's parentIndex/index are disc/track numbers, not S#E#.
      if (mi.kind == MediaKind.album) return mi.albumArtistTitle;
      if (mi.kind == MediaKind.track) return mi.trackArtistTitle;

      if (mi.parentIndex != null && mi.index != null) {
        return 'S${mi.parentIndex}${_episodeNumberSuffix(mi)}';
      }

      if (mi.displaySubtitle != null) {
        return mi.displaySubtitle;
      } else if (mi.parentTitle != null) {
        return mi.parentTitle;
      }
    }

    // Year is now shown in metadata line, so don't show it here
    return null;
  }

  String? _summary() {
    final it = item;
    if (it is MediaItem) return it.summary;
    if (it is MediaPlaylist) return it.summary;
    return null;
  }

  String _displayTitle() {
    final it = item;
    if (it is MediaItem) return it.displayTitle;
    if (it is MediaPlaylist) return it.displayTitle;
    return '';
  }

  TextStyle? _subtitleStyle(BuildContext context) => Theme.of(context).textTheme.bodySmall?.copyWith(
    color: tokens(context).textMuted.withValues(alpha: 0.85),
    fontSize: _subtitleFontSize,
  );

  @override
  Widget build(BuildContext context) {
    final metadataLine = _buildMetadataLine();
    final subtitle = _buildSubtitleText();
    final requestBadge = _seerrSearchRequest(item, catalogItem);
    final availability = requestBadge?.label ?? _posterAvailabilityLabel(item, catalogItem);
    final scoped = _usesScopedSeerrAvailability(item, catalogItem);
    final available = !scoped && availability != null;

    // List rows keep the whole-row border; inside stroke so adjacent rows
    // don't overlap.
    return CardFocusBorder(
      borderRadius: tokens(context).radiusSm,
      strokeAlign: BorderSide.strokeAlignInside,
      child: _CardTapRegion(
        onTap: onTap,
        onTapDown: onTapDown,
        onLongPress: onLongPress,
        onSecondaryTapDown: onSecondaryTapDown,
        onSecondaryTap: onSecondaryTap,
        borderRadius: BorderRadius.circular(tokens(context).radiusSm),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            crossAxisAlignment: .start,
            children: [
              ExcludeSemantics(
                child: SizedBox(
                  width: _posterWidth(),
                  height: _posterHeight(),
                  child: Stack(
                    children: [
                      _clipPosterImage(
                        context,
                        item,
                        _buildPosterImage(
                          context,
                          item,
                          isOffline: isOffline,
                          localPosterPath: localPosterPath,
                          episodePosterModeOverride: episodePosterModeOverride,
                          cardShapeOverride: cardShapeOverride,
                          catalogItem: catalogItem,
                          knownWidth: compact || catalogItem != null ? _posterWidth() : null,
                          knownHeight: compact || catalogItem != null ? _posterHeight() : null,
                        ),
                      ),
                      if (item is MediaItem && _showsWatchedIndicator(item as MediaItem))
                        WatchedIndicator(item: item as MediaItem, groupedShowWatchStatus: groupedShowWatchStatus),
                      if (available ||
                          _cardCopyCount(item) != null ||
                          (usesContinueWatchingAction &&
                              item is MediaItem &&
                              (item as MediaItem).isEpisode &&
                              SettingsService.instance.read(SettingsService.showRemainingEpisodes)))
                        _CatalogBadges(
                          available: available,
                          labels: const [],
                          copyCount: _cardCopyCount(item),
                          remainingItem:
                              usesContinueWatchingAction && item is MediaItem && (item as MediaItem).isEpisode
                              ? item as MediaItem
                              : null,
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  mainAxisAlignment: .start,
                  children: [
                    if (enableDetailLinks && item is MediaItem && _hasClickableTitle(item as MediaItem))
                      _ClickableText(
                        text: (item as MediaItem).displayTitle,
                        style: TextStyle(fontWeight: .w600, fontSize: _titleFontSize, height: 1.2),
                        onTap: () => _navigateToFocusedDetail(context, item as MediaItem, isOffline: isOffline),
                      )
                    else
                      ExcludeSemantics(
                        child: Text(
                          _displayTitle(),
                          maxLines: 2,
                          overflow: .ellipsis,
                          style: TextStyle(fontWeight: .w600, fontSize: _titleFontSize, height: 1.2),
                        ),
                      ),
                    const SizedBox(height: 4),
                    if (scoped && availability != null) ...[
                      ExcludeSemantics(
                        child: _ScopedSeerrAvailabilityBadge(
                          label: availability,
                          inLibrary:
                              requestBadge == null &&
                              item is MediaItem &&
                              (item as MediaItem).raw?['lurokaAvailable'] == true,
                          personalRequestStatus: requestBadge?.status,
                        ),
                      ),
                      const SizedBox(height: 4),
                    ],
                    if (metadataLine.isNotEmpty) ...[
                      ExcludeSemantics(
                        child: Text(
                          metadataLine,
                          maxLines: 1,
                          overflow: .ellipsis,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: tokens(context).textMuted.withValues(alpha: 0.9),
                            fontSize: _metadataFontSize,
                            fontWeight: .w500,
                          ),
                        ),
                      ),
                      const SizedBox(height: 2),
                    ],
                    if (!compact &&
                        item is MediaItem &&
                        (item as MediaItem).isEpisode &&
                        (item as MediaItem).parentIndex != null &&
                        (item as MediaItem).parentId != null) ...[
                      _buildEpisodeSubtitleRow(
                        context,
                        item as MediaItem,
                        style: _subtitleStyle(context),
                        enableDetailLinks: enableDetailLinks,
                        isOffline: isOffline,
                      ),
                      const SizedBox(height: 4),
                    ] else if (!compact && subtitle != null) ...[
                      ExcludeSemantics(
                        child: Text(subtitle, maxLines: 1, overflow: .ellipsis, style: _subtitleStyle(context)),
                      ),
                      const SizedBox(height: 4),
                    ],
                    if (!compact &&
                        !(item is MediaItem &&
                            SettingsService.instance.read(SettingsService.hideSpoilers) &&
                            (item as MediaItem).shouldHideSpoiler) &&
                        _summary() != null) ...[
                      ExcludeSemantics(
                        child: Text(
                          _summary()!,
                          // The wide episode thumb makes the shortest list
                          // row: the source line below must not grow it, so
                          // it trades the summary's last line instead.
                          maxLines: _showsSource && _cardShape() == CardShape.wide
                              ? (_summaryMaxLines > 1 ? _summaryMaxLines - 1 : 1)
                              : _summaryMaxLines,
                          overflow: .ellipsis,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: tokens(context).textMuted.withValues(alpha: 0.7),
                            fontSize: _summaryFontSize,
                            height: 1.3,
                          ),
                        ),
                      ),
                    ],
                    if (!compact && _showsSource) ...[
                      const SizedBox(height: 4),
                      ExcludeSemantics(
                        child: Row(
                          children: [
                            // The row centers the badge on the text's line
                            // box (~0.38em above baseline), but server and
                            // library names are lowercase-heavy, so their
                            // optical mass is the x-height band centered
                            // ~0.26em above baseline — the badge reads as
                            // floating high. Paint it that ~0.11em lower;
                            // Transform leaves layout (and the episode
                            // summary-line trade) untouched.
                            Transform.translate(
                              offset: Offset(0, _metadataFontSize * 0.115),
                              child: BackendBadge(
                                backend: (item as MediaItem).backend,
                                size: _metadataFontSize + 2,
                                color: tokens(context).textMuted.withValues(alpha: 0.6),
                              ),
                            ),
                            const SizedBox(width: 4),
                            Flexible(
                              child: Text(
                                [if (showServerName) ?(item as MediaItem).serverName, ?libraryName].join(' • '),
                                maxLines: 1,
                                overflow: .ellipsis,
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: tokens(context).textMuted.withValues(alpha: 0.6),
                                  fontSize: _metadataFontSize,
                                  // Matches the summary line it replaces on
                                  // wide rows, keeping the trade height-neutral.
                                  height: 1.3,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _buildPosterLoadingPlaceholder(BuildContext context, String _) {
  return ColoredBox(color: Theme.of(context).colorScheme.surfaceContainerHighest, child: const SizedBox.expand());
}

IconData _mediaPosterFallbackIcon(MediaItem item) {
  if (item.kind == MediaKind.artist) return Symbols.artist_rounded;
  if (item.kind == MediaKind.album) return Symbols.album_rounded;
  if (item.kind == MediaKind.track) return Symbols.music_note_rounded;
  if (item.isShow || item.isSeason || item.isEpisode) return Symbols.tv_rounded;
  return Symbols.movie_rounded;
}

/// Oversized radius for circular focus borders: [CardFocusBorder] paints a
/// BoxDecoration border whose corner radii are clamped to the box, so on a
/// square image area this renders a ring hugging the circular artist artwork.
const double _circularFocusRadius = 9999;

bool _isArtist(Object item) => item is MediaItem && item.kind == MediaKind.artist;

/// Artist artwork clips to a circle; everything else keeps the standard
/// rounded rect.
Widget _clipPosterImage(BuildContext context, Object item, Widget image) {
  if (_isArtist(item)) return ClipOval(child: image);
  return ClipRRect(borderRadius: BorderRadius.circular(_posterFocusRadius(context, item)), child: image);
}

/// Focus border radius matching [_clipPosterImage]'s clip shape.
double _posterFocusRadius(BuildContext context, Object item) => _isArtist(item)
    ? _circularFocusRadius
    : KidsProfileService.instance.useKidsTheme
    ? (KidsProfileService.instance.isOlderKids ? 16 : 22)
    : PlatformDetector.isMobile(context)
    ? 14
    : tokens(context).radiusSm;

/// Watched/progress overlays are suppressed for artists: a corner checkmark
/// sits outside the circular artwork and play-state on an artist is noise.
/// Albums/tracks keep the standard treatment (albums have no in-progress
/// state to draw; tracks can show watched/resume state).
bool _showsWatchedIndicator(MediaItem item) => item.kind != MediaKind.artist;

Widget _buildPosterImage(
  BuildContext context,
  Object item, {
  bool isOffline = false,
  String? localPosterPath,
  bool mixedHubContext = false,
  EpisodePosterMode? episodePosterModeOverride,
  CardShape? cardShapeOverride,
  CatalogItem? catalogItem,
  double? knownWidth,
  double? knownHeight,
  Animation<double>? artworkDim,
  bool useEpisodePosterFallback = false,
}) {
  if (item is MediaPlaylist) {
    return OptimizedMediaImage(
      client: isOffline ? null : context.tryGetMediaClientWithFallback(serverIdOrNull(item.serverId)),
      imagePath: item.displayImagePath,
      width: knownWidth ?? double.infinity,
      height: knownHeight ?? double.infinity,
      fit: BoxFit.cover,
      placeholder: _buildPosterLoadingPlaceholder,
      fallbackIcon: Symbols.playlist_play_rounded,
      imageType: cardShapeOverride == CardShape.square ? ImageType.square : ImageType.poster,
      localFilePath: localPosterPath,
      artworkDim: artworkDim,
    );
  } else if (item is MediaItem) {
    final EpisodePosterMode episodePosterMode =
        episodePosterModeOverride ?? SettingsService.instance.read(SettingsService.episodePosterMode);
    final hideSpoilers = SettingsService.instance.read(SettingsService.hideSpoilers);
    final shouldBlur =
        hideSpoilers && item.shouldHideSpoiler && episodePosterMode == EpisodePosterMode.episodeThumbnail;
    final mediaClient = isOffline || catalogItem != null
        ? null
        : context.tryGetMediaClientWithFallback(serverIdOrNull(item.serverId));
    final fallbackIcon = _mediaPosterFallbackIcon(item);
    final imageType = switch (cardShapeOverride) {
      CardShape.square => ImageType.square,
      CardShape.wide => ImageType.thumb,
      CardShape.poster => ImageType.poster,
      null => MediaImageHelper.cardImageType(item, episodePosterMode, mixedHubContext: mixedHubContext),
    };
    final searchEpisode = useEpisodePosterFallback && item.isEpisode;
    final wideStill = episodePosterMode == EpisodePosterMode.episodeThumbnail;
    final defaultPosterUrl = searchEpisode && !wideStill
        ? item.parentThumbPath ?? item.grandparentThumbPath
        : item.posterThumb(mode: episodePosterMode, mixedHubContext: mixedHubContext);
    final episodeFallbacks = searchEpisode
        ? {
            if (wideStill) item.parentThumbPath,
            item.grandparentThumbPath,
            if (!wideStill) item.thumbPath,
          }.whereType<String>().where((path) => path.isNotEmpty && path != defaultPosterUrl).toList()
        : const <String>[];
    final defaultFallbackUrl = item.posterThumbFallback(mode: episodePosterMode, mixedHubContext: mixedHubContext);
    final targetPx = knownWidth != null && knownWidth.isFinite && knownWidth > 0
        ? MediaImageHelper.artworkTargetPx(context, knownWidth, imageType: imageType)
        : null;
    final catalogArtworkUrl = targetPx == null
        ? null
        : imageType == ImageType.thumb
        ? catalogItem?.backdropFor(targetPx)
        : catalogItem?.posterFor(targetPx);
    final primaryPosterUrl = catalogArtworkUrl ?? defaultPosterUrl;
    final posterFallbackUrl = catalogArtworkUrl != null && catalogArtworkUrl != defaultPosterUrl
        ? defaultPosterUrl ?? defaultFallbackUrl
        : defaultFallbackUrl;
    final useRememberedFallback = posterFallbackUrl != null && _hasFailedPosterUrl(primaryPosterUrl);
    final posterUrl = useRememberedFallback ? posterFallbackUrl : primaryPosterUrl;

    Widget buildImage(
      String? path, {
      String? localFilePath,
      Widget Function(BuildContext, String, dynamic)? errorWidget,
      bool contain = false,
    }) {
      final image = OptimizedMediaImage(
        client: mediaClient,
        imagePath: path,
        width: knownWidth ?? double.infinity,
        height: knownHeight ?? double.infinity,
        fit: contain ? BoxFit.contain : BoxFit.cover,
        placeholder: _buildPosterLoadingPlaceholder,
        fallbackIcon: fallbackIcon,
        errorWidget: errorWidget,
        imageType: contain ? (wideStill ? ImageType.poster : ImageType.thumb) : imageType,
        localFilePath: localFilePath,
        artworkDim: artworkDim,
      );
      if (searchEpisode && path == item.thumbPath && path != null && hideSpoilers && item.shouldHideSpoiler) {
        return ClipRect(
          child: ImageFiltered(imageFilter: ImageFilter.blur(sigmaX: 12, sigmaY: 12), child: image),
        );
      }
      return image;
    }

    // Remember the dead primary URL so later builds go straight to the fallback.
    Widget Function(BuildContext, String, dynamic)? retryWithFallback() {
      if (episodeFallbacks.isNotEmpty) {
        Widget fallback(String path, {Widget Function(BuildContext, String, dynamic)? onError}) {
          final contain = wideStill || path == item.thumbPath;
          final image = buildImage(path, contain: contain, errorWidget: onError);
          return contain
              ? ColoredBox(color: Theme.of(context).colorScheme.surfaceContainerHighest, child: image)
              : image;
        }

        return (_, _, _) => fallback(
          episodeFallbacks.first,
          onError: episodeFallbacks.length < 2 ? null : (_, _, _) => fallback(episodeFallbacks.last),
        );
      }
      if (posterFallbackUrl == null || useRememberedFallback) return null;
      return (_, _, error) {
        // Only an attempted-and-failed load proves the primary artwork is dead.
        // An unresolvable URL just means there is no client right now (offline,
        // profile switch, reconnect); memoizing it would pin this item to
        // fallback artwork for the process lifetime.
        if (error is! UnresolvedImageUrl) _rememberFailedPosterUrl(primaryPosterUrl);
        return buildImage(posterFallbackUrl);
      };
    }

    // 16:9 thumbs have never retried with the fallback URL; only poster and
    // square artwork do.
    final image = buildImage(
      posterUrl,
      localFilePath: localPosterPath,
      errorWidget: imageType == ImageType.thumb && episodeFallbacks.isEmpty ? null : retryWithFallback(),
    );

    if (shouldBlur && !searchEpisode) {
      return ClipRect(
        child: ImageFiltered(imageFilter: ImageFilter.blur(sigmaX: 12, sigmaY: 12), child: image),
      );
    }
    return image;
  }

  return SkeletonLoader(
    child: const Center(child: AppIcon(Symbols.movie_rounded, fill: 1, size: 40, color: Colors.white54)),
  );
}

class _MediaCardHelpers {
  static TextStyle? _captionStyle(BuildContext context) =>
      Theme.of(context).textTheme.bodySmall?.copyWith(color: tokens(context).textMuted, fontSize: 11, height: 1.1);

  static Widget _caption(BuildContext context, String text, {bool scrollTitle = false}) {
    final label = Text(text, maxLines: 1, overflow: .ellipsis, style: _captionStyle(context));
    return ExcludeSemantics(child: scrollTitle ? _posterTitle(context, label) : label);
  }

  static Widget buildPlaylistMeta(BuildContext context, MediaPlaylist playlist) {
    if (playlist.leafCount != null && playlist.leafCount! > 0) {
      return _caption(
        context,
        [
          t.playlists.itemCount(count: playlist.leafCount!),
          if (playlist.durationMs != null) formatDurationTextual(playlist.durationMs!),
        ].join(' · '),
      );
    }
    return const SizedBox.shrink();
  }

  /// Builds metadata subtitle (for collections, episodes, movies, shows)
  static Widget buildMetadataSubtitle(
    BuildContext context,
    MediaItem mi, {
    bool isOffline = false,
    bool enableDetailLinks = true,
    bool showTitleImplied = false,
    CatalogItem? catalogItem,
    bool posterDetails = false,
  }) {
    if ((posterDetails || mi.raw?['lurokaLibraryCaptions'] == true) && (mi.isMovie || mi.isShow)) {
      final fields = posterFields();
      final rating = fields.imdb ? posterRatingFor(mi) : null;
      final label = [
        if (fields.year && mi.year != null) '${mi.year}',
        if (fields.runtime && mi.isMovie && (mi.durationMs ?? 0) > 0) formatDurationTextual(mi.durationMs!),
        if (rating != null) 'IMDb ${formatRating(rating.value)}',
      ].join(' · ');
      return label.isEmpty ? const SizedBox.shrink() : _caption(context, label);
    }
    final catalogMetadata = catalogItem == null
        ? ''
        : _buildMediaMetadataLine(mi, catalogItem: catalogItem, compact: true);

    // The only subtitle that is not a single caption: the season number links
    // to the season, so it needs its own row.
    if (catalogMetadata.isEmpty &&
        !showTitleImplied &&
        enableDetailLinks &&
        mi.isEpisode &&
        mi.parentIndex != null &&
        mi.parentId != null) {
      return _buildEpisodeSubtitleRow(
        context,
        mi,
        style: _captionStyle(context),
        enableDetailLinks: true,
        isOffline: isOffline,
      );
    }

    final text = _metadataSubtitleText(mi, catalogMetadata: catalogMetadata, showTitleImplied: showTitleImplied);
    return text == null ? const SizedBox.shrink() : _caption(context, text, scrollTitle: mi.isEpisode);
  }

  static String? _metadataSubtitleText(
    MediaItem mi, {
    required String catalogMetadata,
    required bool showTitleImplied,
  }) {
    if (catalogMetadata.isNotEmpty) return catalogMetadata;

    if (mi.kind == MediaKind.collection) {
      final count = mi.childCount ?? mi.leafCount;
      if (count != null && count > 0) return t.playlists.itemCount(count: count);
    }

    if (mi.kind == MediaKind.album && mi.albumArtistTitle != null) return mi.albumArtistTitle;

    if (mi.kind == MediaKind.track) {
      final parts = [?mi.trackArtistTitle, if (mi.durationMs case final durationMs?) formatDurationTextual(durationMs)];
      if (parts.isNotEmpty) return parts.join(' • ');
    }

    if (mi.isEpisode && mi.parentIndex != null) {
      final number = 'S${mi.parentIndex}${_episodeNumberSuffix(mi)}';
      if (showTitleImplied) {
        // The headline already names the episode; identify it by number and
        // runtime instead of repeating the title.
        return [number, if (mi.durationMs case final durationMs?) formatDurationTextual(durationMs)].join(' · ');
      }
      return '$number · ${mi.displaySubtitle ?? mi.displayTitle}';
    }

    if (mi.displaySubtitle != null) return mi.displaySubtitle;
    if (mi.parentTitle != null) return mi.parentTitle;
    if (mi.year case final year?) {
      final edition = mi.editionTitle;
      return edition != null ? '$year · $edition' : '$year';
    }
    return null;
  }
}

Color? _parseCatalogAccent(String? value) {
  if (value == null || value.length != 7 || value.codeUnitAt(0) != 0x23) return null;
  final rgb = int.tryParse(value.substring(1), radix: 16);
  return rgb == null ? null : Color(0xff000000 | rgb);
}

String? _catalogRankBadge(CatalogItem item) {
  String? allTimeLabel;
  for (final rank in item.ranks ?? const <CatalogRank>[]) {
    final contextual = !rank.allTime;
    if (contextual) {
      final season = rank.season;
      final year = rank.year;
      if (season == null && year == null) continue;
      final window = season == null
          ? '$year'
          : year == null
          ? seasonName(season)
          : t.explore.season.withYear(season: seasonName(season), year: year);
      return t.explore.badge.rankSeasonal(n: rank.rank, season: window);
    }

    // Not contextual means an all-time rank, so rankLabel takes its
    // scope-switch path.
    allTimeLabel ??= rankLabel(rank);
  }
  return allTimeLabel;
}

// Deliberately not availabilityLabel: the card ladder outranks partial with
// the seasons count and maps a partially-available 4k tier to the generic
// partial key, where the detail screen's 4k mapping renders nothing.
String? _catalogAvailabilityBadge(CatalogServerState? state) {
  if (state == null) return null;
  if (state.availability4k == CatalogAvailability.available) return t.explore.badge.availableIn4k;
  if (state.availability == CatalogAvailability.available) return t.explore.badge.available;

  final availableSeasons = state.availableSeasons;
  final totalSeasons = state.totalSeasons;
  if (availableSeasons != null && totalSeasons != null && availableSeasons > 0 && totalSeasons > 0) {
    return t.explore.badge.seasonsAvailable(available: availableSeasons, total: totalSeasons);
  }
  if (state.availability == CatalogAvailability.partiallyAvailable ||
      state.availability4k == CatalogAvailability.partiallyAvailable) {
    return t.explore.badge.partiallyAvailable;
  }
  return null;
}

String? _catalogRequestBadge(CatalogServerState? state) {
  if (state == null) return null;
  final request4k = state.request4k;
  if (request4k == CatalogRequestState.approved) return t.explore.badge.requested4k;
  final request = request4k == CatalogRequestState.processing ? state.request : request4k ?? state.request;
  return request == null || request == CatalogRequestState.processing ? null : requestStateLabel(request, is4k: false);
}

String? _catalogNextEpisodeBadge(CatalogItem item, DateTime? now) {
  final nextEpisode = item.nextEpisode;
  if (nextEpisode == null || now == null || !nextEpisode.airsAt.isAfter(now)) return null;
  final duration = formatDurationTextual(nextEpisode.timeUntil(now).inMilliseconds);
  final episode = nextEpisode.episode;
  return episode == null
      ? t.explore.badge.nextAiringIn(duration: duration)
      : t.explore.badge.nextEpisodeIn(episode: episode, duration: duration);
}

String? _catalogViewersBadge(CatalogAudience? audience) {
  final viewers = audience?.viewers;
  final period = audience?.viewersPeriod;
  if (viewers == null || viewers <= 0 || period == null) return null;
  final count = _formatCompactCatalogNumber(viewers);
  return switch (period) {
    CatalogAudiencePeriod.day => t.explore.stats.viewersDay(n: count),
    CatalogAudiencePeriod.week => t.explore.stats.viewersWeek(n: count),
    CatalogAudiencePeriod.month => t.explore.stats.viewersMonth(n: count),
    CatalogAudiencePeriod.year => t.explore.stats.viewersYear(n: count),
    CatalogAudiencePeriod.allTime => t.explore.stats.viewersAllTime(n: count),
  };
}

String? _catalogEpisodeBadge(CatalogItem item) {
  if (item.kind != MediaKind.show) return null;
  final episodeCount = item.episodeCount;
  final runtimeMinutes = item.runtimeMinutes;
  final parts = <String>[
    if (episodeCount != null && episodeCount > 0) t.explore.badge.episodesShort(n: episodeCount),
    if (runtimeMinutes != null && runtimeMinutes > 0) t.explore.badge.minutesPerEpisode(n: runtimeMinutes),
  ];
  return parts.isEmpty ? null : parts.join(' • ');
}

List<String> _buildCatalogBadgeLabels(
  CatalogItem? item,
  DateTime? now, {
  required bool showAvailability,
  required int limit,
}) {
  if (item == null) return const [];
  final labels = <String>[];

  void add(String? label) {
    if (label != null && label.isNotEmpty && labels.length < limit) labels.add(label);
  }

  // Server availability and request state are independent, so each gets its
  // own high-priority slot. This preserves cases such as HD available plus a
  // pending 4K request instead of collapsing them into one misleading ladder.
  if (showAvailability) add(_catalogAvailabilityBadge(item.serverState));
  add(_catalogRequestBadge(item.serverState));
  final recommendationCount = item.recommendationCount;
  if (recommendationCount != null && recommendationCount > 0) {
    add(t.explore.detail.recommendedByUsers(n: recommendationCount));
  } else {
    final recommendationPercent = item.recommendationPercent;
    if (recommendationPercent != null && recommendationPercent > 0 && recommendationPercent <= 1) {
      add(t.explore.detail.recommendedByPercent(percent: _formatCatalogPercent(recommendationPercent)));
    }
  }
  // Row-specific provenance follows server state, then safety, airing,
  // leaderboard, live audience, windowed audience, and episodic shape.
  if (item.isAdult == true) add(t.explore.badge.adult);
  add(_catalogNextEpisodeBadge(item, now));
  add(_catalogRankBadge(item));

  final audience = item.audience;
  final watchingNow = audience?.watchingNow;
  if (watchingNow != null && watchingNow > 0) {
    add(t.explore.badge.watchingNow(n: _formatCompactCatalogNumber(watchingNow)));
  }
  add(_catalogViewersBadge(audience));

  if (SettingsService.instanceOrNull?.read(SettingsService.catalogEpisodeInfo) ?? false) {
    add(_catalogEpisodeBadge(item));
  }
  return labels;
}

String? _recentEpisodeCode(List<MediaItem> episodes) {
  final first = episodes.first;
  final season = first.parentIndex;
  return episodes.length == 1
      ? formatSeasonEpisodeLabel(season, first.index)
      : 'S$season E${episodes.last.index}–E${first.index}';
}

class _RecentEpisodeCaption extends StatelessWidget {
  const _RecentEpisodeCaption(this.episodes);
  final List<MediaItem> episodes;

  @override
  Widget build(BuildContext context) {
    final code = _recentEpisodeCode(episodes);
    if (code == null) return const SizedBox.shrink();
    final tv = PlatformDetector.isTV();
    return DecoratedBox(
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(8)),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.transparent, Color(0xcc000000), Color(0xf0000000)],
          stops: [0, .45, 1],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 24, 8, 8),
        child: Text(
          code,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: tv ? 14 : 11),
        ),
      ),
    );
  }
}

class _TvContinueDetails extends StatelessWidget {
  const _TvContinueDetails({
    required this.item,
    this.episodeLabel,
    required this.allowTwoLines,
    required this.landscape,
  });
  final MediaItem item;
  final String? episodeLabel;
  final bool allowTwoLines;
  final bool landscape;

  @override
  Widget build(BuildContext context) {
    final duration = item.durationMs;
    final position = item.viewOffsetMs;
    final valid = duration != null && duration > 0 && position != null && position >= 0 && position < duration;
    final minutes = valid ? ((duration - position + 59999) ~/ 60000) : null;
    final time = minutes == null || (landscape && !item.hasActiveProgress)
        ? null
        : landscape
        ? (minutes < 60
              ? t.dashboard.timeLeft(minutes: minutes)
              : t.dashboard.timeLeftHours(hours: minutes ~/ 60, minutes: minutes % 60))
        : minutes < 60
        ? t.screenTime.minutes(count: minutes)
        : formatDurationTextual(minutes * 60000);
    final episode = landscape ? episodeLabel : episodeLabel?.replaceAll(' ', '');
    final caption = [?episode, ?time].join(' · ');
    final style = DefaultTextStyle.of(
      context,
    ).style.merge(Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 11, height: 1.15));
    return LayoutBuilder(
      builder: (context, bounds) {
        final split =
            allowTwoLines &&
            episode != null &&
            time != null &&
            cachedSingleLineTextSize(
                  caption,
                  style: style,
                  textScaler: MediaQuery.textScalerOf(context),
                  textDirection: Directionality.of(context),
                ).width >
                bounds.maxWidth;
        return Text(
          split ? '$episode\n$time' : caption,
          key: const ValueKey('tv_continue_details_caption'),
          maxLines: split ? 2 : 1,
          overflow: TextOverflow.ellipsis,
          style: style,
        );
      },
    );
  }
}

class _TvContinueArtwork extends StatelessWidget {
  const _TvContinueArtwork({
    required this.item,
    required this.scale,
    this.episodeLabel,
    required this.details,
    required this.landscape,
  });
  final MediaItem item;
  final double scale;
  final String? episodeLabel;
  final bool details;
  final bool landscape;

  @override
  Widget build(BuildContext context) {
    final duration = item.durationMs;
    final position = item.viewOffsetMs;
    final valid = duration != null && duration > 0 && position != null && position >= 0 && position < duration;
    final minutes = valid ? ((duration - position + 59999) ~/ 60000) : null;
    final time = minutes == null
        ? null
        : minutes < 60
        ? t.dashboard.timeLeft(minutes: minutes)
        : t.dashboard.timeLeftHours(hours: minutes ~/ 60, minutes: minutes % 60);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (!details || SettingsService.instance.read(SettingsService.posterTitle))
          _posterTitle(
            context,
            Text(
              (details ? null : episodeLabel) ??
                  (item.isEpisode ? item.grandparentTitle ?? item.displayTitle : item.displayTitle),
              key: const ValueKey('tv_continue_title'),
              maxLines: details ? 1 : 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.white,
                fontSize: (details ? 13 : 16) * scale,
                fontWeight: FontWeight.w600,
                height: 1.18,
              ),
            ),
          ),
        if (details) ...[
          SizedBox(height: 4 * scale),
          _TvContinueDetails(item: item, episodeLabel: episodeLabel, allowTwoLines: !landscape, landscape: landscape),
        ] else if (time != null) ...[
          SizedBox(height: 4 * scale),
          Text(
            time,
            key: const ValueKey('tv_continue_remaining'),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Colors.white.withValues(alpha: .82),
              fontSize: 11.3 * scale,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ],
    );
  }
}

class _CatalogBadges extends StatelessWidget {
  final List<String> labels;
  final int? copyCount;
  final MediaItem? remainingItem;

  final bool available;
  final String? seerrAvailability;
  final String? personalRequestStatus;
  final bool inLibrary;
  const _CatalogBadges({
    required this.labels,
    this.copyCount,
    this.remainingItem,
    this.available = false,
    this.seerrAvailability,
    this.personalRequestStatus,
    this.inLibrary = false,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      key: const Key('catalog-badges'),
      top: 6,
      left: 6,
      right: 6,
      child: Column(
        crossAxisAlignment: .start,
        children: [
          if (seerrAvailability case final label?)
            _ScopedSeerrAvailabilityBadge(
              label: label,
              inLibrary: inLibrary,
              personalRequestStatus: personalRequestStatus,
            ),
          if (seerrAvailability != null && (copyCount ?? 0) <= 1 && labels.isNotEmpty) const SizedBox(height: 3),
          if (available)
            const DecoratedBox(
              key: ValueKey('media-availability-check'),
              decoration: BoxDecoration(color: Colors.black87, shape: BoxShape.circle),
              child: Padding(
                padding: EdgeInsets.all(3),
                child: Icon(Icons.check_rounded, size: 15, color: Colors.white),
              ),
            ),
          if (remainingItem != null || (copyCount ?? 0) > 1) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if ((copyCount ?? 0) > 1)
                  DecoratedBox(
                    key: const ValueKey('media-copy-count'),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.76),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 3),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.file_copy_rounded, size: 12, color: Colors.white),
                          const SizedBox(width: 3),
                          Text(
                            '$copyCount',
                            style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                    ),
                  ),
                if ((copyCount ?? 0) <= 1) const SizedBox.shrink(),
                if (remainingItem case final item?) RemainingEpisodesBadge(key: ValueKey(item.globalKey), item: item),
              ],
            ),
            if (labels.isNotEmpty) const SizedBox(height: 3),
          ],
          for (var index = 0; index < labels.length; index++) ...[
            if (index > 0) const SizedBox(height: 3),
            DecoratedBox(
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.76),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 3),
                child: Text(
                  labels[index],
                  maxLines: 1,
                  overflow: .ellipsis,
                  style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: .w700, height: 1),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ScopedSeerrAvailabilityBadge extends StatelessWidget {
  const _ScopedSeerrAvailabilityBadge({required this.label, required this.inLibrary, this.personalRequestStatus});

  final String label;
  final bool inLibrary;
  final String? personalRequestStatus;

  @override
  Widget build(BuildContext context) {
    const labelStyle = TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700, height: 1.15);
    return DecoratedBox(
      key: inLibrary ? const ValueKey('media-availability-check') : null,
      decoration: BoxDecoration(color: Colors.black87, borderRadius: BorderRadius.circular(4)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (inLibrary) ...[
              const Icon(Icons.check_rounded, size: 13, color: Colors.white),
              const SizedBox(width: 4),
            ],
            Flexible(child: Text(label, style: labelStyle)),
            if (personalRequestStatus case final status?) ...[
              const Text(' · ', style: labelStyle),
              Flexible(
                child: Text(status, style: labelStyle.copyWith(color: Colors.white70)),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _CatalogFocusBorder extends StatelessWidget {
  final Color? accentColor;
  final double borderRadius;
  final Widget child;

  const _CatalogFocusBorder({required this.accentColor, required this.borderRadius, required this.child});

  @override
  Widget build(BuildContext context) {
    final color = accentColor;
    if (color == null) return CardFocusBorder(borderRadius: borderRadius, child: child);
    final showFocus = CardFocusScope.maybeOf(context);
    if (showFocus == null) return child;
    return AnimatedContainer(
      duration: FocusTheme.getAnimationDuration(context),
      curve: Curves.easeOutCubic,
      foregroundDecoration: FocusTheme.focusDecoration(
        context,
        isFocused: showFocus,
        borderRadius: borderRadius,
        borderStrokeAlign: BorderSide.strokeAlignOutside,
        color: color,
      ),
      child: child,
    );
  }
}

/// "S# E# · Episode title" with the season number linking to the season.
Widget _buildEpisodeSubtitleRow(
  BuildContext context,
  MediaItem mi, {
  required TextStyle? style,
  required bool enableDetailLinks,
  required bool isOffline,
  bool scrollOnMobile = false,
  bool hideTitle = false,
}) {
  final seasonLabel = 'S${mi.parentIndex}';
  final title = Text(mi.displaySubtitle ?? mi.displayTitle, maxLines: 1, overflow: .ellipsis, style: style);
  return Row(
    children: [
      if (mi.parentIndex != null) ...[
        if (enableDetailLinks)
          _ClickableText(
            text: seasonLabel,
            style: style,
            onTap: () => _navigateToFocusedDetail(context, mi, isOffline: isOffline),
          )
        else
          ExcludeSemantics(child: Text(seasonLabel, style: style)),
        ExcludeSemantics(child: Text('${_episodeNumberSuffix(mi)}${hideTitle ? '' : ' · '}', style: style)),
      ],
      if (!hideTitle)
        Expanded(
          child: ExcludeSemantics(
            child: scrollOnMobile
                ? ScrollingTitle(title: title, repeat: true, scrollKey: ValueKey('episode-scroll-${mi.globalKey}'))
                : _posterTitle(context, title),
          ),
        ),
    ],
  );
}

/// Empty unless [SettingsService.showEpisodeNumberOnCards] is on.
String _episodeNumberSuffix(MediaItem mi) {
  final showEp = SettingsService.instance.read(SettingsService.showEpisodeNumberOnCards);
  return (showEp && mi.index != null) ? ' E${mi.index}' : '';
}

/// Whether the card renders any pointer detail link for this item.
bool _hasPointerDetailLinks(MediaItem mi) {
  if (_hasClickableTitle(mi)) return true;
  return mi.isEpisode && mi.parentIndex != null && mi.parentId != null;
}

/// Whether this media item has a clickable title that navigates somewhere.
/// Episodes/seasons navigate to their parent show; movies navigate to their detail page.
bool _hasClickableTitle(MediaItem mi) {
  if (mi.isEpisode) return mi.grandparentId != null;
  if (mi.isSeason) return mi.parentId != null;
  if (mi.isMovie) return true;
  return false;
}

void _navigateToFocusedDetail(BuildContext context, MediaItem item, {bool isOffline = false}) {
  final show = item.raw?['upcomingShow'];
  navigateToMediaItemDetails(context, show is MediaItem ? show : item, isOffline: isOffline);
}

/// Text widget that shows hover underline + pointer cursor only in pointer mode.
/// Keyboard/dpad mode keeps plain visual text while screen readers retain the
/// separately invokable detail action.
class _ClickableText extends StatefulWidget {
  final String text;
  final TextStyle? style;
  final VoidCallback onTap;
  final bool posterTitle;

  const _ClickableText({required this.text, this.style, required this.onTap, this.posterTitle = false});

  @override
  State<_ClickableText> createState() => _ClickableTextState();
}

class _ClickableTextState extends State<_ClickableText> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isKeyboard = InputModeTracker.isKeyboardMode(context);
    final baseStyle = widget.style ?? const TextStyle();
    final title = Text(
      widget.text,
      maxLines: 1,
      overflow: .ellipsis,
      style: isKeyboard
          ? baseStyle
          : baseStyle.copyWith(
              decoration: _isHovered ? TextDecoration.underline : null,
              decorationColor: baseStyle.color,
            ),
    );
    final text = Semantics(
      label: widget.text,
      hint: t.mediaMenu.viewDetails,
      button: true,
      onTap: widget.onTap,
      excludeSemantics: true,
      child: widget.posterTitle ? _posterTitle(context, title) : title,
    );

    if (isKeyboard) return text;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(excludeFromSemantics: true, onTap: widget.onTap, child: text),
    );
  }
}

/// Static skeleton placeholder with a fixed semi-transparent fill.
class SkeletonLoader extends StatelessWidget {
  final Widget? child;
  final BorderRadius? borderRadius;

  const SkeletonLoader({super.key, this.child, this.borderRadius});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.075),
        borderRadius: borderRadius ?? BorderRadius.circular(tokens(context).radiusSm),
      ),
      child: child,
    );
  }
}

/// Tap surface for a card: a full [InkWell] (ripple, hover, cursor) on
/// desktop where hover feedback matters, a bare [GestureDetector] on TV and
/// touch handhelds — the ripple is invisible under poster art and the
/// per-card ink/hover/focus machinery (~15 elements each) is dead weight
/// that adds up while scrolling card grids.
/// Keyboard focus is handled by the focus wrappers either way
/// (canRequestFocus stays false on the InkWell).
class _CardTapRegion extends StatelessWidget {
  const _CardTapRegion({
    required this.onTap,
    this.onTapDown,
    this.onLongPress,
    this.onSecondaryTap,
    this.onSecondaryTapDown,
    this.borderRadius,
    required this.child,
  });

  final VoidCallback onTap;
  final GestureTapDownCallback? onTapDown;
  final VoidCallback? onLongPress;
  final VoidCallback? onSecondaryTap;
  final GestureTapDownCallback? onSecondaryTapDown;
  final BorderRadius? borderRadius;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!PlatformDetector.isDesktopOS()) {
      return GestureDetector(
        excludeFromSemantics: true,
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        onTapDown: onTapDown,
        onLongPress: onLongPress,
        onSecondaryTap: onSecondaryTap,
        onSecondaryTapDown: onSecondaryTapDown,
        child: child,
      );
    }
    return InkWell(
      excludeFromSemantics: true,
      mouseCursor: SystemMouseCursors.click,
      canRequestFocus: false,
      onTap: onTap,
      onTapDown: onTapDown,
      onLongPress: onLongPress,
      onSecondaryTapDown: onSecondaryTapDown,
      onSecondaryTap: onSecondaryTap,
      borderRadius: borderRadius,
      child: child,
    );
  }
}

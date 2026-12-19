import 'dart:async';

import 'package:flutter/foundation.dart';

import '../media/media_backend.dart';
import '../media/media_item.dart';
import '../media/media_kind.dart';
import '../media/media_server_client.dart';
import '../media/media_rating.dart';
import '../media/title_copies.dart';
import '../utils/app_logger.dart';
import '../utils/media_server_http_client.dart';
import 'kids_profile_service.dart';

class HomePreview {
  const HomePreview({
    required this.item,
    required this.artwork,
    required this.rowTitle,
    MediaItem? classicArtwork,
    this.usesContinueWatchingAction = false,
    this.studioTitles = const [],
  }) : classicArtwork = classicArtwork ?? artwork;

  final MediaItem item;
  final MediaItem artwork;
  final MediaItem classicArtwork;
  final String rowTitle;
  final bool usesContinueWatchingAction;
  final List<MediaItem> studioTitles;
}

/// Immediate title/episode feedback, settled artwork and optional metadata
/// hydration. One request at a time; a late reply can never replace a newer
/// selection. This controller belongs to one profile's Home widget.
class HomePreviewController extends ValueNotifier<HomePreview?> {
  HomePreviewController({
    required this.resolveClient,
    this.canFetch,
    this.settleDelay = const Duration(milliseconds: 220),
    this.requestTimeout = const Duration(seconds: 8),
    this.includeRatings = false,
    this.includeShowMetadata = false,
    this.includeMovieLogo = false,
    this.preferBackdrops = false,
    this.lookupImdb,
    this.lookupCatalog,
    this.lookupCatalogBackdrop,
    this.lookupStudio,
  }) : super(null);

  final MediaServerClient? Function(MediaItem) resolveClient;
  final bool Function()? canFetch;
  final Duration settleDelay;
  final Duration requestTimeout;

  /// Studio catalogs can carry a synopsis/runtime but omit year and attributed
  /// scores. Enrich only the settled selection, retaining the bounded cache.
  final bool includeRatings;

  /// Home shelves need descriptive fields even when the row already has a
  /// synopsis. For episodes, the series can supply missing show-level fields.
  final bool includeShowMetadata;
  final bool includeMovieLogo;
  final bool preferBackdrops;
  final Future<MediaRatingSource?> Function(MediaItem item, MediaServerClient client, bool Function() isCurrent)?
  lookupImdb;
  final Future<MediaItem?> Function(MediaItem item)? lookupCatalog;
  final Future<String?> Function(MediaServerClient client, String id, MediaKind kind, bool Function() isCurrent)?
  lookupCatalogBackdrop;
  final Future<List<MediaItem>> Function(String studioKey, AbortController abort)? lookupStudio;
  final Map<(MediaServerClient, String), ({MediaItem enriched, MediaItem? classic})> _cache = {};
  final Map<(MediaServerClient, String), ({List<String> paths, bool complete})> _backdropCache = {};
  Timer? _timer;
  Timer? _artworkTimer;
  MediaItem? _source;
  int _generation = 0;
  int? _readyGeneration;
  bool _fetching = false;
  AbortController? _requestAbort;
  AbortController? _backdropAbort;
  bool _active = true;
  bool _disposed = false;

  MediaServerClient? _clientFor(MediaItem item) {
    if (item.serverId == null) return null;
    try {
      final client = resolveClient(item);
      return client?.serverId == item.serverId ? client : null;
    } catch (_) {
      return null;
    }
  }

  void select(
    MediaItem item, {
    required String rowTitle,
    bool usesContinueWatchingAction = false,
    bool alreadyFetched = false,
  }) {
    if (_disposed) return;
    if (!KidsProfileService.instance.allows(item)) {
      clear();
      return;
    }
    if (identical(_source, item) &&
        value?.rowTitle == rowTitle &&
        value?.usesContinueWatchingAction == usesContinueWatchingAction) {
      return;
    }
    _source = item;
    _requestAbort?.abort();
    _cancelBackdropLookup();
    final generation = ++_generation;
    _timer?.cancel();
    _artworkTimer?.cancel();
    _readyGeneration = null;
    final client = _clientFor(item);
    if (alreadyFetched && client != null) _remember(client, item, item, item);
    final cached = client == null ? null : _cache[(client, item.globalKey)];
    final described = cached == null ? item : _describe(item, cached.enriched);
    value = HomePreview(
      item: described,
      artwork: value?.artwork ?? _artworkFor(described),
      classicArtwork: value?.classicArtwork ?? _classicArtwork(item, cached?.classic),
      rowTitle: rowTitle,
      usesContinueWatchingAction: usesContinueWatchingAction,
    );
    _schedule(generation);
  }

  void _schedule(int generation) {
    if (!_active || _disposed) return;
    void showArtwork() {
      if (_disposed || !_active || generation != _generation || value == null) return;
      final preview = value!;
      final source = _source!;
      final cached = _cache[(_clientFor(source), source.globalKey)];
      value = HomePreview(
        item: preview.item,
        artwork: _artworkFor(preview.item),
        classicArtwork: _classicArtwork(source, cached?.classic),
        rowTitle: preview.rowTitle,
        usesContinueWatchingAction: preview.usesContinueWatchingAction,
        studioTitles: preview.studioTitles,
      );
    }

    // Let TV backdrops start before slower detail requests, skipping held-key repeats.
    final earlyArt = preferBackdrops && settleDelay > const Duration(milliseconds: 65);
    if (earlyArt) _artworkTimer = Timer(const Duration(milliseconds: 65), showArtwork);
    _timer = Timer(settleDelay, () {
      _timer = null;
      if (_disposed || !_active || generation != _generation || value == null) return;
      if (!earlyArt) showArtwork();
      _readyGeneration = generation;
      unawaited(_hydrate());
    });
  }

  void setActive(bool active) {
    if (_disposed || _active == active) return;
    _active = active;
    if (!active) {
      _requestAbort?.abort();
      _cancelBackdropLookup();
    }
    _timer?.cancel();
    _artworkTimer?.cancel();
    _readyGeneration = null;
    if (active && value != null) _schedule(_generation);
  }

  Future<void> _hydrate() async {
    if (_fetching || _disposed || !_active || _readyGeneration == null || !(canFetch?.call() ?? true)) return;
    final generation = _readyGeneration!;
    _readyGeneration = null;
    final source = _source;
    final studioKey = source?.raw?['customStudio'];
    if (studioKey is String && lookupStudio != null) {
      final abort = _requestAbort = AbortController();
      _fetching = true;
      try {
        final lookup = lookupStudio!(studioKey, abort);
        final titles = await Future.any([lookup, abort.trigger.then((_) => const <MediaItem>[])]);
        if (!_disposed && _active && !abort.isAborted && generation == _generation && (canFetch?.call() ?? true)) {
          final preview = value!;
          value = HomePreview(
            item: preview.item,
            artwork: preview.artwork,
            classicArtwork: preview.classicArtwork,
            rowTitle: preview.rowTitle,
            studioTitles: titles,
          );
        }
      } catch (error) {
        if (!abort.isAborted) appLogger.d('Studio Home preview unavailable', error: error);
      } finally {
        if (identical(_requestAbort, abort)) _requestAbort = null;
        _fetching = false;
        if (!_disposed && _readyGeneration != null) unawaited(_hydrate());
      }
      return;
    }
    if (source == null || !const {MediaKind.movie, MediaKind.episode, MediaKind.show}.contains(source.kind)) {
      return;
    }
    final visible = value!.item;
    if (source.serverId == null && lookupCatalog != null) {
      _fetching = true;
      try {
        final item = await lookupCatalog!(source);
        if (!_disposed &&
            _active &&
            generation == _generation &&
            item?.globalKey == source.globalKey &&
            (canFetch?.call() ?? true)) {
          final preview = value!;
          value = HomePreview(
            item: item!,
            artwork: item,
            rowTitle: preview.rowTitle,
            usesContinueWatchingAction: preview.usesContinueWatchingAction,
          );
        }
      } catch (error) {
        if (!_disposed && generation == _generation) appLogger.d('Catalog preview metadata unavailable', error: error);
      } finally {
        _fetching = false;
        if (!_disposed && _readyGeneration != null) unawaited(_hydrate());
      }
      return;
    }
    final hasSummary = visible.summary?.trim().isNotEmpty == true;
    final hasRuntime = visible.kind == MediaKind.show || (visible.durationMs ?? 0) > 0;
    final hasEpisodeIdentity =
        visible.kind != MediaKind.episode ||
        (visible.parentIndex != null && visible.index != null && visible.grandparentTitle?.trim().isNotEmpty == true);
    final hasRatings =
        !(includeRatings || includeShowMetadata) ||
        (visible.year != null &&
            visible.ratings?.isNotEmpty == true &&
            (!includeShowMetadata || visible.genres?.isNotEmpty == true));
    final hasImdb = visible.ratings?.any((rating) => rating.source == 'imdb') == true;
    final hasLogo =
        !includeMovieLogo || visible.kind != MediaKind.movie || visible.clearLogoPath?.trim().isNotEmpty == true;
    final hasBackdrop =
        !preferBackdrops ||
        (visible.kind == MediaKind.episode
            ? visible.resolvedGrandparentBackdropPaths.isNotEmpty
            : visible.resolvedBackdropPaths.isNotEmpty);
    final needsMetadata =
        !hasSummary || !hasRuntime || !hasEpisodeIdentity || !hasRatings || (lookupImdb != null && !hasImdb);
    if (!needsMetadata && hasLogo && hasBackdrop) return;
    final client = _clientFor(source);
    if (client == null || _cache.containsKey((client, source.globalKey))) return;
    _fetching = true;
    final abort = _requestAbort = AbortController();
    try {
      // Legacy clients retain the single-flight gate until their request really
      // completes: a UI timeout alone cannot cancel an HTTP request.
      Future<MediaItem?> fetch(String id) => client is PreviewMetadataClient
          ? (client as PreviewMetadataClient)
                .fetchPreviewItem(id, abort: abort)
                .timeout(
                  requestTimeout,
                  onTimeout: () {
                    abort.abort();
                    throw TimeoutException('Home preview timed out', requestTimeout);
                  },
                )
          : client.fetchItem(id);
      // Upcoming cards have synthetic IDs. Only their parent series exists on the server.
      final show = source.raw?['upcomingShow'];
      if (show is MediaItem) {
        if (show.summary?.trim().isNotEmpty == true ||
            show.serverId != source.serverId ||
            show.backend != source.backend) {
          return;
        }
        final series = await fetch(show.id);
        if (_disposed ||
            !_active ||
            generation != _generation ||
            abort.isAborted ||
            !(canFetch?.call() ?? true) ||
            !identical(client, _clientFor(source)) ||
            series == null ||
            series.id != show.id ||
            series.kind != MediaKind.show ||
            series.backend != show.backend ||
            (series.serverId != null && series.serverId != show.serverId) ||
            !KidsProfileService.instance.allows(series)) {
          return;
        }
        final preview = value!;
        final described = source.copyWith(
          summary: series.summary,
          grandparentArtPath: source.grandparentArtPath ?? series.artPath,
        );
        _remember(client, source, described, null);
        value = HomePreview(
          item: described,
          artwork: _artworkFor(described),
          classicArtwork: _classicArtwork(described, null),
          rowTitle: preview.rowTitle,
          usesContinueWatchingAction: preview.usesContinueWatchingAction,
        );
        return;
      }
      final fresh = await fetch(source.id);
      if (!_disposed &&
          generation == _generation &&
          KidsProfileService.instance.isActiveKids &&
          (fresh == null || !KidsProfileService.instance.allows(fresh))) {
        clear();
        return;
      }
      if (_disposed ||
          !_active ||
          generation != _generation ||
          fresh == null ||
          fresh.id != source.id ||
          fresh.backend != source.backend ||
          (fresh.serverId != null && fresh.serverId != source.serverId) ||
          !identical(client, _clientFor(source))) {
        return;
      }
      var enriched = fresh;
      MediaItem? seriesPreview;
      void publish() {
        final preview = value!;
        final described = _describe(source, enriched);
        value = HomePreview(
          item: described,
          artwork: _artworkFor(described),
          classicArtwork: _classicArtwork(source, needsMetadata || preferBackdrops ? enriched : null),
          rowTitle: preview.rowTitle,
          usesContinueWatchingAction: preview.usesContinueWatchingAction,
        );
      }

      bool hasArt(MediaItem media) => media.kind == MediaKind.episode
          ? media.resolvedGrandparentBackdropPaths.isNotEmpty
          : media.resolvedBackdropPaths.isNotEmpty;
      final seriesId = fresh.grandparentId ?? source.grandparentId;
      final needsSeriesArt =
          preferBackdrops &&
          fresh.resolvedGrandparentBackdropPaths.isEmpty &&
          source.resolvedGrandparentBackdropPaths.isEmpty;
      if (includeShowMetadata &&
          source.kind == MediaKind.episode &&
          seriesId != null &&
          seriesId.isNotEmpty &&
          (fresh.genres?.isNotEmpty != true || fresh.ratings?.isNotEmpty != true || needsSeriesArt)) {
        try {
          if (preferBackdrops && !hasArt(source) && hasArt(fresh)) publish();
          final series = await fetch(seriesId);
          if (_disposed ||
              !_active ||
              generation != _generation ||
              abort.isAborted ||
              !identical(client, _clientFor(source))) {
            return;
          }
          if (series != null &&
              series.id == seriesId &&
              series.kind == MediaKind.show &&
              series.backend == source.backend &&
              (series.serverId == null || series.serverId == source.serverId) &&
              KidsProfileService.instance.allows(series)) {
            seriesPreview = series;
            enriched = fresh.copyWith(
              genres: fresh.genres?.isNotEmpty == true ? fresh.genres : series.genres,
              directors: fresh.directors?.isNotEmpty == true ? fresh.directors : series.directors,
              ratings: fresh.ratings?.isNotEmpty == true ? fresh.ratings : series.ratings,
              rating: fresh.rating ?? series.rating,
              year: fresh.year ?? series.year,
              grandparentArtPath: needsSeriesArt ? series.artPath : fresh.grandparentArtPath,
              grandparentBackdropPaths: needsSeriesArt ? series.backdropPaths : fresh.grandparentBackdropPaths,
            );
          }
        } catch (error) {
          if (!abort.isAborted) appLogger.d('Home series preview metadata unavailable', error: error);
        }
      }
      bool current() =>
          !_disposed &&
          _active &&
          generation == _generation &&
          !abort.isAborted &&
          (canFetch?.call() ?? true) &&
          identical(client, _clientFor(source));
      if (!current()) return;
      if (lookupImdb != null && enriched.ratings?.any((rating) => rating.source == 'imdb') != true) {
        var lookupItem = source;
        if (source.kind == MediaKind.episode && seriesId != null && seriesId.isNotEmpty) {
          lookupItem = seriesPreview ?? MediaItem(
            id: seriesId,
            kind: MediaKind.show,
            backend: source.backend,
            serverId: source.serverId,
            title: enriched.grandparentTitle ?? source.grandparentTitle,
          );
        } else if (source.backend == MediaBackend.emby && fresh.kind == source.kind &&
            libraryItemExternalIds(source).imdb == null) {
          lookupItem = fresh;
        }
        if (lookupItem.kind == MediaKind.movie || lookupItem.kind == MediaKind.show) {
          if (source.backend == MediaBackend.emby || (preferBackdrops && !hasArt(value!.item) && hasArt(enriched))) {
            publish();
          }
          try {
            final rating = await lookupImdb!(lookupItem, client, current);
            if (!current()) return;
            if (rating != null && rating.source == 'imdb') {
              enriched = enriched.copyWith(ratings: [rating, ...?enriched.ratings]);
            }
          } catch (error) {
            if (!abort.isAborted) appLogger.d('Home IMDb lookup unavailable', error: error);
          }
        }
      }
      if (!current()) return;
      final classic = needsMetadata || preferBackdrops ? enriched : null;
      _remember(client, source, enriched, classic);
      publish();
    } catch (error) {
      if (!abort.isAborted) appLogger.d('Home preview metadata unavailable', error: error);
    } finally {
      if (identical(_requestAbort, abort)) _requestAbort = null;
      _fetching = false;
      if (!_disposed && _readyGeneration != null) unawaited(_hydrate());
    }
  }

  void _remember(MediaServerClient client, MediaItem source, MediaItem enriched, MediaItem? classic) {
    _cache[(client, source.globalKey)] = (enriched: enriched, classic: classic);
    if (_cache.length > 32) _cache.remove(_cache.keys.first);
  }

  // For episodes the alternative must be series art, never a spoiler frame.
  static String? _backdropId(MediaItem item) => switch (item.kind) {
    MediaKind.episode => item.grandparentId,
    MediaKind.movie || MediaKind.show => item.id,
    _ => null,
  };

  MediaItem _artworkFor(MediaItem item) {
    if (_backdropCache.isEmpty) return item;
    final alternatives = _backdropCache[(_clientFor(item), _backdropId(item))]?.paths;
    if (alternatives == null || alternatives.isEmpty) return item;
    return item.kind == MediaKind.episode
        ? item.copyWith(grandparentBackdropPaths: [...item.resolvedGrandparentBackdropPaths, ...alternatives])
        : item.copyWith(backdropPaths: [...item.resolvedBackdropPaths, ...alternatives]);
  }

  Future<void> loadBackdropAlternatives(MediaItem item) async {
    if (_disposed ||
        !_active ||
        _source?.globalKey != item.globalKey ||
        _backdropAbort != null ||
        !(canFetch?.call() ?? true)) {
      return;
    }
    final client = _clientFor(item);
    final id = _backdropId(item);
    if (client == null || id == null || id.isEmpty) return;
    final cacheKey = (client, id);
    final cached = _backdropCache[cacheKey];
    if (cached?.complete == true) return;
    final tryServer = cached == null && client is PreviewBackdropClient;
    if (!tryServer && lookupCatalogBackdrop == null) return;
    final abort = _backdropAbort = AbortController();
    bool current() =>
        !abort.isAborted && _active && !_disposed && (canFetch?.call() ?? true) && identical(client, _clientFor(item));
    try {
      var serverPaths = const <String>[];
      if (tryServer) {
        try {
          serverPaths = await (client as PreviewBackdropClient).fetchPreviewBackdropPaths(id, abort: abort);
        } catch (error) {
          if (!abort.isAborted) appLogger.d('Home alternative backdrops unavailable', error: error);
        }
      }
      if (!current()) return;
      final complete = serverPaths.isEmpty || lookupCatalogBackdrop == null;
      final kind = item.kind == MediaKind.episode ? MediaKind.show : item.kind;
      final catalogPath = serverPaths.isEmpty ? await lookupCatalogBackdrop?.call(client, id, kind, current) : null;
      if (!current()) return;
      final newPaths = [...serverPaths, ?catalogPath];
      final paths = [...?cached?.paths, ...newPaths];
      if (_backdropCache.length >= 32 && cached == null) _backdropCache.remove(_backdropCache.keys.first);
      _backdropCache[cacheKey] = (paths: paths, complete: complete);
      final preview = value;
      if (newPaths.isNotEmpty && preview != null) {
        value = HomePreview(
          item: preview.item,
          artwork: _artworkFor(preview.item),
          classicArtwork: preview.classicArtwork,
          rowTitle: preview.rowTitle,
          usesContinueWatchingAction: preview.usesContinueWatchingAction,
        );
      }
    } catch (error) {
      if (!abort.isAborted) {
        appLogger.d('Home alternative backdrops unavailable', error: error);
      }
    } finally {
      if (identical(_backdropAbort, abort)) _backdropAbort = null;
    }
  }

  void _cancelBackdropLookup() {
    _backdropAbort?.abort();
    _backdropAbort = null;
  }

  // Metadata enriches the current row; never resurrect fetched watch/progress
  // state or route an action using another server's identity.
  MediaItem _describe(MediaItem current, MediaItem fresh) => current.copyWith(
    title: current.title?.trim().isNotEmpty == true ? current.title : fresh.title,
    summary: current.summary?.trim().isNotEmpty == true ? current.summary : fresh.summary,
    genres: current.genres?.isNotEmpty == true ? current.genres : fresh.genres,
    directors: current.directors?.isNotEmpty == true ? current.directors : fresh.directors,
    year: current.year ?? fresh.year,
    contentRating: current.contentRating ?? fresh.contentRating,
    rating: current.rating ?? fresh.rating,
    ratings: fresh.ratings?.isNotEmpty == true ? fresh.ratings : current.ratings,
    durationMs: (current.durationMs ?? 0) > 0 ? current.durationMs : fresh.durationMs,
    artPath: current.artPath ?? fresh.artPath,
    backdropPaths: preferBackdrops
        ? {...current.resolvedBackdropPaths, ...fresh.resolvedBackdropPaths}.toList()
        : current.backdropPaths ?? fresh.backdropPaths,
    clearLogoPath: current.clearLogoPath?.trim().isNotEmpty == true ? current.clearLogoPath : fresh.clearLogoPath,
    grandparentTitle: current.grandparentTitle?.trim().isNotEmpty == true
        ? current.grandparentTitle
        : fresh.grandparentTitle,
    grandparentArtPath: current.grandparentArtPath ?? fresh.grandparentArtPath,
    grandparentBackdropPaths: preferBackdrops
        ? {...current.resolvedGrandparentBackdropPaths, ...fresh.resolvedGrandparentBackdropPaths}.toList()
        : current.grandparentBackdropPaths ?? fresh.grandparentBackdropPaths,
    parentIndex: current.parentIndex ?? fresh.parentIndex,
    index: current.index ?? fresh.index,
  );

  // Match the Play build's row-first artwork, without Cinematic's extra sources.
  static MediaItem _classicArtwork(MediaItem item, MediaItem? fresh) => fresh == null
      ? item
      : item.copyWith(
          artPath: item.artPath ?? fresh.artPath,
          backdropPaths: item.backdropPaths ?? fresh.backdropPaths,
          grandparentArtPath: item.grandparentArtPath ?? fresh.grandparentArtPath,
          grandparentBackdropPaths: item.grandparentBackdropPaths ?? fresh.grandparentBackdropPaths,
        );

  void clear() {
    if (_disposed) return;
    _requestAbort?.abort();
    _cancelBackdropLookup();
    _generation++;
    _timer?.cancel();
    _artworkTimer?.cancel();
    _readyGeneration = null;
    _source = null;
    value = null;
  }

  @override
  void dispose() {
    _requestAbort?.abort();
    _cancelBackdropLookup();
    _disposed = true;
    _generation++;
    _timer?.cancel();
    _artworkTimer?.cancel();
    _cache.clear();
    _backdropCache.clear();
    super.dispose();
  }
}

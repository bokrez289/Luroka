import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../i18n/strings.g.dart';
import '../media/catalog_item_ref.dart';
import '../media/media_hub.dart';
import '../media/media_item.dart';
import '../media/media_server_client.dart';
import '../models/catalog/catalog_item.dart';
import '../models/catalog/catalog_labels.dart';
import '../models/catalog/catalog_metadata.dart';
import '../navigation/main_screen_scope.dart';
import '../services/settings_service.dart';
import '../utils/debouncer.dart';
import '../utils/layout_constants.dart';
import '../utils/formatters.dart';
import '../utils/media_quality_labels.dart';
import 'tv_header.dart';
import 'tv_browse_rail.dart';
import 'tv_spotlight_background.dart';
import 'catalog_preview.dart';

class TvSpotlightController extends ValueNotifier<MediaItem?> {
  TvSpotlightController({Duration settleDelay = const Duration(milliseconds: 150)})
    : _settleDelay = settleDelay,
      _debouncer = Debouncer(settleDelay),
      super(null);

  final Duration _settleDelay;
  final Debouncer _debouncer;

  void select(MediaItem item) {
    void apply() {
      if (value?.globalKey == item.globalKey) return;
      value = item;
    }

    if (_settleDelay == Duration.zero) {
      apply();
    } else {
      _debouncer.run(apply);
    }
  }

  MediaItem? resolve(Iterable<MediaHub> hubs) {
    MediaItem? fallback;
    final current = value;
    for (final hub in hubs) {
      if (hub.items.isEmpty) continue;
      fallback ??= hub.items.first;
      if (current == null) continue;
      for (final item in hub.items) {
        if (item.globalKey == current.globalKey) return item;
      }
    }
    return fallback;
  }

  @override
  void dispose() {
    _debouncer.dispose();
    super.dispose();
  }
}

typedef TvSpotlightClientResolver = MediaServerClient? Function(MediaItem? item);

/// Shared full-screen TV backdrop and foreground stack used by hub rails.
class TvSpotlightScaffold extends StatelessWidget {
  static Widget? touchStatus(BuildContext context, MediaItem item, {required bool centered}) =>
      _CatalogSpotlightBackgroundState.catalogStatus(context, item, item.catalogItem, centered: centered, touch: true);

  const TvSpotlightScaffold({
    super.key,
    required this.hubs,
    required this.spotlightListenable,
    required this.resolveSpotlight,
    required this.resolveClient,
    required this.foreground,
    this.hideSpoilers,
    this.framedPreview = false,
    this.discoveryPresentation = false,
  });

  final List<MediaHub> hubs;
  final ValueListenable<MediaItem?> spotlightListenable;
  final MediaItem? Function() resolveSpotlight;
  final TvSpotlightClientResolver resolveClient;
  final Widget foreground;
  final bool? hideSpoilers;
  final bool framedPreview;
  final bool discoveryPresentation;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final settings = SettingsService.instance;
    final scale = TvLayoutConstants.scaleForSize(size);
    final railSize = MainScreenFocusScope.foregroundSizeOf(context);
    final fullBleedWidth = MainScreenFocusScope.fullBleedWidthOf(context);
    final railHeight = hubs.isEmpty
        ? 0.0
        : TvBrowseRailLayout.estimateHeight(
            size: railSize,
            hubs: hubs,
            density: settings.read(
              discoveryPresentation ? SettingsService.discoverPosterSize : SettingsService.libraryDensity,
            ),
            episodePosterMode: settings.read(SettingsService.episodePosterMode),
            fullCardLayout: discoveryPresentation || framedPreview || settings.read(SettingsService.tvFullCardLayout),
            gridSpacing: settings.read(SettingsService.gridSpacing),
            tallPosterScale: discoveryPresentation ? 0.85 : TvBrowseRailLayout.compactTallPosterScale,
            widePosterScale: discoveryPresentation ? 0.85 : TvBrowseRailLayout.compactEpisodeThumbnailScale,
          );
    final spotlightTop = discoveryPresentation
        ? TvHeader.height
        : (size.height * 0.075).clamp(64.0 * scale, 120.0 * scale).toDouble();
    final minimumSpotlightBottom = discoveryPresentation
        ? railHeight -
              TvBrowseRailLayout.hubStripHeightForScale(scale) -
              (hubs.length > 1 ? TvBrowseRailLayout.nextHubPeekHeightForScale(scale) : 0) +
              MediaQuery.textScalerOf(context).scale(23) +
              32
        : railHeight + 8 * scale;
    final baseSpotlightBottom = (size.height * (discoveryPresentation ? 0.42 : 0.48)).clamp(160.0, 820.0).toDouble();
    final desiredSpotlightBottom = minimumSpotlightBottom > baseSpotlightBottom
        ? minimumSpotlightBottom
        : baseSpotlightBottom;
    final maxSpotlightBottom = (size.height - spotlightTop - (96 * scale)).clamp(0.0, double.infinity).toDouble();
    final spotlightBottom = desiredSpotlightBottom > maxSpotlightBottom ? maxSpotlightBottom : desiredSpotlightBottom;
    final spotlightLeft = discoveryPresentation ? TvHeader.inset : (24 * scale).clamp(18.0, 40.0).toDouble();

    if (framedPreview) {
      return Material(
        color: Theme.of(context).scaffoldBackgroundColor,
        child: LayoutBuilder(
          builder: (context, bounds) => Stack(
            children: [
              Positioned.fill(
                child: ValueListenableBuilder<MediaItem?>(
                  valueListenable: spotlightListenable,
                  builder: (context, _, _) {
                    final item = resolveSpotlight();
                    if (item == null) return const SizedBox.shrink();
                    return IgnorePointer(
                      child: Opacity(
                        opacity: .14,
                        child: TvSpotlightBackground(
                          item: item,
                          client: resolveClient(item),
                          showInfo: false,
                          hideSpoilers: hideSpoilers ?? settings.read(SettingsService.hideSpoilers),
                        ),
                      ),
                    );
                  },
                ),
              ),
              Positioned(
                top: 100 * scale,
                left: 0,
                right: 0,
                height: (bounds.maxHeight - railHeight - 108 * scale).clamp(100.0, 280 * scale),
                child: ValueListenableBuilder<MediaItem?>(
                  valueListenable: spotlightListenable,
                  builder: (context, _, _) {
                    final item = resolveSpotlight();
                    return item == null
                        ? const SizedBox.shrink()
                        : CatalogPreview(
                            item: item,
                            artwork: item,
                            client: resolveClient(item),
                            hideSpoilers: hideSpoilers ?? settings.read(SettingsService.hideSpoilers),
                          );
                  },
                ),
              ),
              foreground,
            ],
          ),
        ),
      );
    }

    return Material(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: SizedBox.expand(
        child: Stack(
          fit: StackFit.expand,
          clipBehavior: Clip.none,
          children: [
            Builder(
              builder: (context) {
                final foregroundLeft = MainScreenFocusScope.foregroundLeftOf(context);
                return SideNavigationBleedBuilder(
                  targetBleed: foregroundLeft,
                  child: ValueListenableBuilder<MediaItem?>(
                    valueListenable: spotlightListenable,
                    builder: (context, _, _) {
                      final spotlight = resolveSpotlight();
                      return _CatalogSpotlightBackground(
                        item: spotlight,
                        client: resolveClient(spotlight),
                        hideSpoilers: hideSpoilers ?? settings.read(SettingsService.hideSpoilers),
                        contentTop: spotlightTop,
                        contentBottom: spotlightBottom,
                        contentLeft: spotlightLeft + foregroundLeft,
                        targetWidthPx: (size.width * MediaQuery.devicePixelRatioOf(context)).ceil(),
                      );
                    },
                  ),
                  builder: (context, animatedBleed, child) =>
                      Positioned(top: 0, bottom: 0, left: -animatedBleed, width: fullBleedWidth, child: child!),
                );
              },
            ),
            foreground,
          ],
        ),
      ),
    );
  }
}

class _CatalogSpotlightBackground extends StatefulWidget {
  const _CatalogSpotlightBackground({
    required this.item,
    required this.client,
    required this.hideSpoilers,
    required this.contentTop,
    required this.contentBottom,
    required this.contentLeft,
    required this.targetWidthPx,
  });

  final MediaItem? item;
  final MediaServerClient? client;
  final bool hideSpoilers;
  final double contentTop;
  final double contentBottom;
  final double contentLeft;
  final int targetWidthPx;

  @override
  State<_CatalogSpotlightBackground> createState() => _CatalogSpotlightBackgroundState();
}

class _CatalogSpotlightBackgroundState extends State<_CatalogSpotlightBackground> {
  CatalogItem? _catalogItem;
  MediaItem? _renderItem;
  Color? _accentColor;

  @override
  void initState() {
    super.initState();
    _rehydrateCatalogItem();
  }

  @override
  void didUpdateWidget(_CatalogSpotlightBackground oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(widget.item, oldWidget.item)) {
      _rehydrateCatalogItem();
    } else if (widget.targetWidthPx != oldWidget.targetWidthPx) {
      _projectArtwork();
    }
  }

  void _rehydrateCatalogItem() {
    _catalogItem = widget.item?.catalogItem;
    _projectArtwork();
  }

  void _projectArtwork() {
    final item = widget.item;
    final catalogItem = _catalogItem;
    if (item == null || catalogItem == null) {
      _renderItem = item;
      _accentColor = null;
      return;
    }

    final bannerUrl = catalogItem.bannerUrl;
    final backdrop = bannerUrl != null && bannerUrl.isNotEmpty
        ? bannerUrl
        : catalogItem.backdropFor(widget.targetWidthPx);
    final logoUrl = catalogItem.logoUrl;
    _renderItem = item.copyWith(
      artPath: backdrop ?? item.artPath,
      backdropPaths: backdrop == null ? item.backdropPaths : [backdrop],
      clearLogoPath: logoUrl != null && logoUrl.isNotEmpty ? logoUrl : item.clearLogoPath,
    );
    _accentColor = _parseAccentColor(catalogItem.accentColor);
  }

  Color? _parseAccentColor(String? value) {
    final match = RegExp(r'^#([0-9a-fA-F]{6})$').firstMatch(value ?? '');
    final hex = match?.group(1);
    if (hex == null) return null;
    return Color(0xff000000 | int.parse(hex, radix: 16));
  }

  static Widget? catalogStatus(
    BuildContext context,
    MediaItem? item,
    CatalogItem? catalog, {
    bool centered = false,
    bool touch = false,
  }) {
    final owned = item?.raw?['lurokaAvailable'] == true;
    final state = catalog?.serverState;
    final requested = state?.request4k ?? state?.request;
    final status = [
      if (owned) ...[
        t.lurokaDiscovery.available,
        ...buildMediaQualityLabels(item!).take(2),
      ] else if (state?.availability == CatalogAvailability.available ||
          state?.availability4k == CatalogAvailability.available)
        t.seerr.availableInSeerr
      else if (state?.availability == CatalogAvailability.partiallyAvailable ||
          state?.availability4k == CatalogAvailability.partiallyAvailable)
        t.explore.badge.partiallyAvailable,
      if (requested != null) requestStateLabel(requested, is4k: state?.request4k != null),
    ];
    if (!touch && status.isEmpty && item?.raw?['lurokaRequestable'] == true) status.add(t.seerr.request);
    if (status.isNotEmpty) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: centered ? MainAxisAlignment.center : MainAxisAlignment.start,
        children: [
          Icon(
            owned
                ? Icons.check_circle_outline_rounded
                : requested != null
                ? Icons.schedule_rounded
                : Icons.info_outline,
            color: owned ? const Color(0xff73eac4) : Theme.of(context).colorScheme.primary,
            size: 19,
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              status.join('    ·    '),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      );
    }
    final nextEpisode = catalog?.nextEpisode;
    if (nextEpisode == null) return null;
    final duration = formatDurationTextual(nextEpisode.timeUntil(DateTime.now()).inMilliseconds);
    final episode = nextEpisode.episode;
    final label = episode == null
        ? t.explore.badge.nextAiringIn(duration: duration)
        : t.explore.badge.nextEpisodeIn(episode: episode, duration: duration);
    final scale = TvLayoutConstants.scaleOf(context);
    return Text(
      label,
      maxLines: 1,
      style: TextStyle(
        color: Theme.of(context).colorScheme.onSurface,
        fontSize: 16 * scale,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.1,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accentColor = _accentColor;
    final background = TvSpotlightBackground(
      item: _renderItem,
      client: widget.client,
      hideSpoilers: widget.hideSpoilers,
      contentTop: widget.contentTop,
      contentBottom: widget.contentBottom,
      contentLeft: widget.contentLeft,
      compact: true,
      discovery: true,
      status: catalogStatus(context, widget.item, _catalogItem),
      inlineStatus: widget.item?.raw?['lurokaAvailable'] == true,
    );
    if (accentColor == null) return background;
    return Theme(
      data: theme.copyWith(
        scaffoldBackgroundColor: Color.alphaBlend(accentColor.withValues(alpha: 0.18), theme.scaffoldBackgroundColor),
      ),
      child: background,
    );
  }
}

/// Pins a toolbar to the top of the viewport across the full bleed width,
/// sliding with the sidebar so it stays put while the content box translates.
///
/// Excluded from default focus traversal so that initial/tab-switch focus
/// lands on content (hero/rails) rather than the toolbar; its buttons stay
/// reachable via explicit UP from the content. Reads the offset aspect from
/// its own element, so a sidebar flip rebuilds only this overlay.
class TvToolbarOverlay extends StatelessWidget {
  const TvToolbarOverlay({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final fullBleedWidth = MainScreenFocusScope.fullBleedWidthOf(context);
    return SideNavigationBleedBuilder(
      targetBleed: MainScreenFocusScope.sideNavigationBleedOf(context),
      child: ExcludeFocusTraversal(child: child),
      builder: (context, animatedBleed, child) => Positioned(
        top: 0,
        left: -animatedBleed,
        width: fullBleedWidth,
        child: Padding(
          padding: EdgeInsetsDirectional.only(start: animatedBleed),
          child: child,
        ),
      ),
    );
  }
}

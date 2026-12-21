import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../i18n/strings.g.dart';
import '../media/catalog_item_ref.dart';
import '../media/media_item.dart';
import '../media/media_item_types.dart';
import '../media/media_server_client.dart';
import '../providers/catalog_sources_provider.dart';
import '../providers/offline_mode_provider.dart';
import '../utils/app_logger.dart';
import '../utils/formatters.dart';
import '../utils/media_image_helper.dart';
import 'cycling_media_backdrop.dart';
import 'fitting_title_text.dart';
import 'media_context_menu.dart';
import 'media_rating_badge.dart';
import 'optimized_media_image.dart';

class TabletHomeSpotlight extends StatefulWidget {
  const TabletHomeSpotlight({
    super.key,
    required this.item,
    required this.title,
    required this.label,
    required this.client,
    required this.hidden,
    required this.pages,
    required this.index,
    required this.selected,
    required this.active,
    required this.reduceMotion,
    required this.onSelect,
    required this.onPlay,
    required this.onDetails,
  });

  final MediaItem item;
  final String title, label;
  final MediaServerClient? client;
  final PageController pages;
  final int index;
  final bool hidden, selected, active, reduceMotion;
  final VoidCallback onSelect, onPlay, onDetails;

  @override
  State<TabletHomeSpotlight> createState() => _TabletHomeSpotlightState();
}

class _TabletHomeSpotlightState extends State<TabletHomeSpotlight> {
  Color? _tint;
  bool _saving = false;
  Timer? _watchlistTimer;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _scheduleWatchlist();
  }

  @override
  void didUpdateWidget(TabletHomeSpotlight oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selected != oldWidget.selected ||
        widget.active != oldWidget.active ||
        widget.client != oldWidget.client) {
      _scheduleWatchlist();
    }
  }

  bool get _watchlistEligible =>
      widget.client != null && !widget.item.isCatalogItem && (widget.item.isMovie || widget.item.isShow);

  void _scheduleWatchlist() {
    _watchlistTimer?.cancel();
    if (!widget.selected || !widget.active || !_watchlistEligible) return;
    // Swiping through a stack should not look up every passing title.
    _watchlistTimer = Timer(const Duration(milliseconds: 350), () async {
      final sources = context.read<CatalogSourcesProvider?>();
      if (sources == null ||
          sources.watchlistCapableSources.isEmpty ||
          context.read<OfflineModeProvider?>()?.isOffline == true) {
        return;
      }
      try {
        for (final source in sources.watchlistCapableSources) {
          unawaited(source.ensureWatchlistLoaded());
        }
        await sources.watchlistCandidatesFor(widget.item, client: widget.client);
        if (mounted) setState(() {});
      } catch (error) {
        appLogger.d('Spotlight watchlist lookup failed', error: error);
      }
    });
  }

  @override
  void dispose() {
    _watchlistTimer?.cancel();
    super.dispose();
  }

  void _sample(BackdropArtworkSample? sample) {
    final tint = sample != null && sample.chroma > .06 ? sample.lowerTint : null;
    if (mounted && _tint != tint) setState(() => _tint = tint);
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final duration = widget.reduceMotion ? Duration.zero : const Duration(milliseconds: 280);
    final tint = _tint ?? Theme.of(context).colorScheme.primary;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final card = AnimatedContainer(
      duration: duration,
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: tint.withValues(alpha: widget.selected ? .32 : 0),
            blurRadius: 24,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: LayoutBuilder(
        builder: (context, bounds) {
          final width = bounds.maxWidth, height = bounds.maxHeight;
          final inset = (width * .038).clamp(16.0, 44.0);
          final compact = width < 720 || MediaQuery.textScalerOf(context).scale(14) > 18;
          return Stack(
            fit: StackFit.expand,
            children: [
              CyclingMediaBackdrop(
                mediaKey: item.globalKey,
                client: widget.client,
                imagePaths: widget.hidden
                    ? [?item.grandparentArtPath]
                    : item.heroArtCandidates(containerAspectRatio: width / height),
                fallbackImagePaths: item.isEpisode
                    ? [?item.grandparentThumbPath, ?item.parentThumbPath]
                    : [?item.thumbPath],
                width: width,
                height: height,
                active: false,
                alignment: const Alignment(0, -.38),
                imageType: ImageType.featureArt,
                fadeDuration: duration,
                fallbackColor: Color.alphaBlend(tint.withValues(alpha: .22), const Color(0xff101522)),
                onArtworkSample: widget.selected && !widget.hidden ? _sample : null,
              ),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: AlignmentDirectional.centerStart,
                    end: AlignmentDirectional.centerEnd,
                    colors: [Color(0xe0050911), Color(0xa6050911), Color(0x16050911), Colors.transparent],
                    stops: [0, .37, .73, 1],
                  ),
                ),
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [Color.alphaBlend(tint.withValues(alpha: .15), Colors.black54), Colors.transparent],
                    stops: const [0, .65],
                  ),
                ),
              ),
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                excludeFromSemantics: true,
                onTap: widget.selected ? widget.onDetails : widget.onSelect,
              ),
              if (widget.selected)
                PositionedDirectional(
                  start: inset,
                  top: 8,
                  bottom: 8,
                  width: width * (compact ? .69 : .55),
                  child: _caption(context, height, compact),
                ),
            ],
          );
        },
      ),
    );
    if (widget.reduceMotion) return card;
    return AnimatedBuilder(
      animation: widget.pages,
      child: card,
      builder: (context, child) {
        final page = widget.pages.hasClients && widget.pages.position.hasContentDimensions ? widget.pages.page : null;
        final delta = ((widget.index - (page ?? widget.index.toDouble())) * (rtl ? -1 : 1)).clamp(-1.0, 1.0);
        return Transform(
          alignment: Alignment(-delta.sign, 0),
          transform: Matrix4.identity()
            ..setEntry(3, 2, .0008)
            ..rotateY(-delta * .24)
            ..scaleByDouble(1, 1 - delta.abs() * .1, 1, 1),
          child: child,
        );
      },
    );
  }

  Widget _caption(BuildContext context, double height, bool compact) {
    final item = widget.item;
    final colors = Theme.of(context).colorScheme;
    final summary = widget.hidden ? null : item.summary?.trim();
    final rating = posterRatingFor(item);
    final metadata = [
      if (item.year != null) '${item.year}',
      if (item.isShow) t.discover.tvShow,
      if (!item.isShow && (item.durationMs ?? 0) > 0) formatDurationTextual(item.durationMs!),
      ...?item.genres?.take(2),
    ];
    final playable =
        !item.isCatalogItem && (item.isMovie || item.isEpisode || item.isShow) && item.raw?['upcomingShow'] == null;
    final resume = item.hasActiveProgress || ((item.viewOffsetMs ?? 0) > 0 && item.durationMs == null);
    final small = height < 255;
    final alignment = AlignmentDirectional.centerStart.resolve(Directionality.of(context));
    return LayoutBuilder(
      builder: (context, bounds) {
        final width = bounds.maxWidth;
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.auto_awesome, size: 15, color: colors.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    widget.label.toUpperCase(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      fontSize: 11,
                      letterSpacing: 1.8,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Semantics(
              label: widget.title,
              excludeSemantics: true,
              child: ClearLogoImage(
                client: widget.client,
                logoPath: widget.hidden ? null : item.clearLogoPath,
                width: width * .84,
                height: (height * .22).clamp(42.0, 96.0),
                fallbackWidth: width,
                alignment: alignment,
                logoToneTarget: Colors.white,
                showFallbackWhileLoading: true,
                fallbackBuilder: (_) => FittingTitleText(
                  widget.title,
                  key: ValueKey('mobile_feature_title_${item.globalKey}'),
                  alignment: alignment,
                  minFontSize: 15,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: compact ? 34 : 44,
                    height: 1.05,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Flexible(
                  child: Text(
                    metadata.join('  •  '),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                ),
                if (rating != null) ...[
                  const SizedBox(width: 10),
                  InlineRatingBadges(ratings: [rating], foregroundColor: Colors.white),
                ],
              ],
            ),
            if (summary != null && summary.isNotEmpty)
              Flexible(
                child: Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Text(
                    summary,
                    maxLines: small ? 1 : 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white, fontSize: 14, height: 1.35),
                  ),
                ),
              ),
            SizedBox(height: small ? 10 : 18),
            Row(
              children: [
                Flexible(
                  child: FilledButton.icon(
                    key: ValueKey('mobile_feature_open_${item.globalKey}'),
                    onPressed: playable ? widget.onPlay : widget.onDetails,
                    icon: Icon(playable ? Icons.play_arrow_rounded : Icons.info_outline_rounded),
                    label: Text(
                      playable ? (resume ? t.common.resume : t.common.play) : t.mediaMenu.viewDetails,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                if (playable) ...[
                  const SizedBox(width: 10),
                  if (width < MediaQuery.textScalerOf(context).scale(330))
                    IconButton.filledTonal(
                      tooltip: t.mediaMenu.viewDetails,
                      onPressed: widget.onDetails,
                      icon: const Icon(Icons.info_outline),
                    )
                  else
                    Flexible(
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          backgroundColor: Colors.black38,
                          foregroundColor: Colors.white,
                          side: const BorderSide(color: Colors.white38),
                        ),
                        onPressed: widget.onDetails,
                        icon: const Icon(Icons.info_outline, size: 18),
                        label: Text(t.mediaMenu.viewDetails, maxLines: 1, overflow: TextOverflow.ellipsis),
                      ),
                    ),
                ],
                if (_watchlistEligible) _watchlist(context),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _watchlist(BuildContext context) {
    final sources = context.watch<CatalogSourcesProvider?>();
    final item = widget.item;
    if (sources == null ||
        sources.watchlistCapableSources.isEmpty ||
        context.watch<OfflineModeProvider?>()?.isOffline == true) {
      return const SizedBox.shrink();
    }
    return ListenableBuilder(
      listenable: Listenable.merge(sources.watchlistCapableSources.map((s) => s.watchlistChanges).toList()),
      builder: (context, _) {
        final candidates = sources.cachedWatchlistCandidatesFor(item);
        if (candidates != null && candidates.isEmpty) return const SizedBox.shrink();
        final listed = candidates?.any((c) => c.source.isOnWatchlist(item.kind, c.ids) == true) ?? false;
        return Padding(
          padding: const EdgeInsetsDirectional.only(start: 8),
          child: IconButton.outlined(
            style: IconButton.styleFrom(
              backgroundColor: Colors.black38,
              foregroundColor: Colors.white,
              side: const BorderSide(color: Colors.white38),
            ),
            tooltip: listed ? t.explore.removeFromWatchlist : t.explore.addToWatchlist,
            icon: Icon(listed ? Icons.check : Icons.add),
            onPressed: _saving
                ? null
                : () async {
                    setState(() => _saving = true);
                    try {
                      await MediaContextMenuState.handleWatchlistToggle(
                        context,
                        item,
                        sources,
                        widget.client,
                        removeOffered: listed,
                        position: null,
                        openedFromKeyboard: false,
                      );
                    } finally {
                      if (mounted) setState(() => _saving = false);
                    }
                  },
          ),
        );
      },
    );
  }
}

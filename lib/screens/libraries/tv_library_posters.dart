import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:provider/provider.dart';

import 'dart:async';
import '../../media/catalog_item_ref.dart';
import '../../media/media_server_client.dart';
import '../../providers/catalog_sources_provider.dart';
import '../../services/kids_profile_service.dart';
import '../../services/poster_ratings.dart';
import '../../utils/provider_extensions.dart';
import '../../i18n/strings.g.dart';
import '../../media/media_item.dart';
import '../../media/media_item_types.dart';
import '../../media/media_kind.dart';
import '../../media/media_rating.dart';
import '../../services/settings_service.dart';
import '../../utils/formatters.dart';
import '../../widgets/bottom_sheet_page_scaffold.dart';
import '../../widgets/media_rating_badge.dart';
import '../../widgets/setting_tile.dart';
import '../../widgets/settings_builder.dart';
import '../../widgets/tv_poster_title.dart';
import '../../widgets/touch_poster_title.dart';
import '../../utils/platform_detector.dart';

class TvLibraryPosterOptions extends StatelessWidget {
  const TvLibraryPosterOptions({super.key});

  @override
  Widget build(BuildContext context) => BottomSheetPageScaffold(
    title: '${t.libraries.tabs.browse} · ${t.posterDetails.title}',
    child: SingleChildScrollView(
      primary: false,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        children: [
          SettingSwitchTile(
            pref: SettingsService.tvBrowseDetails,
            icon: Symbols.subtitles_rounded,
            title: t.posterDetails.title,
          ),
          SettingValueBuilder(
            pref: SettingsService.tvBrowseDetails,
            builder: (_, enabled, _) => Column(
              children: [
                for (final (pref, icon, title) in [
                  (SettingsService.libraryPosterTitle, Symbols.title_rounded, t.libraries.sortLabels.title),
                  (
                    SettingsService.libraryPosterYear,
                    Symbols.calendar_today_rounded,
                    t.libraries.filterCategories.year,
                  ),
                  (SettingsService.libraryPosterRuntime, Symbols.schedule_rounded, t.libraries.sortLabels.runtime),
                  (
                    SettingsService.libraryPosterImdb,
                    Symbols.star_rounded,
                    '${t.libraries.sortLabels.rating} / ${t.common.ratingSource.imdb}',
                  ),
                ])
                  SettingSwitchTile(pref: pref, icon: icon, title: title, enabled: enabled),
              ],
            ),
          ),
          const Divider(),
          SettingStepperTile<int>(
            pref: SettingsService.libraryDensity,
            icon: Symbols.grid_view_rounded,
            title: t.tvSettingsV2.posterSize,
            values: const [1, 2, 3, 4, 5],
            label: (value) => '$value / 5',
          ),
          SettingStepperTile<ViewMode>(
            pref: SettingsService.viewMode,
            icon: Symbols.view_list_rounded,
            title: t.settings.viewMode,
            values: ViewMode.values,
            label: (mode) => mode == ViewMode.grid ? t.settings.gridView : t.settings.listView,
          ),
        ],
      ),
    ),
  );
}

/// The sliver rebuilds its memoized cards when any of these fields changes.
typedef PosterFields = ({bool title, bool year, bool runtime, bool imdb});

PosterFields? tvPosterFields() {
  final settings = SettingsService.instance;
  if (!settings.read(SettingsService.tvBrowseDetails)) return null;
  final fields = (
    title: settings.read(SettingsService.libraryPosterTitle),
    year: settings.read(SettingsService.libraryPosterYear),
    runtime: settings.read(SettingsService.libraryPosterRuntime),
    imdb: settings.read(SettingsService.libraryPosterImdb),
  );
  return fields.title || fields.year || fields.runtime || fields.imdb ? fields : null;
}

PosterFields posterFields() {
  final settings = SettingsService.instance;
  return (
    title: settings.read(SettingsService.posterTitle),
    year: settings.read(SettingsService.posterYear),
    runtime: settings.read(SettingsService.posterRuntime),
    imdb: settings.read(SettingsService.posterRating),
  );
}

typedef PosterClientResolver = MediaServerClient? Function(MediaItem);

class TvLibraryCaption extends StatelessWidget {
  const TvLibraryCaption({
    super.key,
    this.kidsTouch = false,
    required this.item,
    this.fields = (title: true, year: true, runtime: true, imdb: true),
    this.imdbScore,
    this.lookupById = false,
    this.source,
    this.episodeLabel,
  });
  final MediaItem item;
  final PosterFields fields;
  final bool kidsTouch;
  final MediaRatingSource? imdbScore;
  final bool lookupById;
  final Widget? source;
  final String? episodeLabel;

  @override
  Widget build(BuildContext context) {
    final score = fields.imdb ? imdbScore ?? posterRatingFor(item) : null;
    if (!fields.imdb || lookupById || score?.source == 'imdb') return _caption(context, score);
    return PosterScore(item: item, builder: (rating) => _caption(context, rating ?? score));
  }

  Widget _caption(BuildContext context, MediaRatingSource? score) {
    final year = fields.year ? item.year : null;
    final runtime = fields.runtime && !item.isShow && (item.durationMs ?? 0) > 0
        ? formatDurationTextual(item.durationMs!).replaceFirst('min', 'm')
        : null;
    if (!fields.title && year == null && runtime == null && score == null && episodeLabel == null) {
      return const SizedBox.shrink();
    }
    return LayoutBuilder(
      builder: (context, bounds) {
        final scale = (bounds.maxWidth / 144).clamp(.86, 1.4);
        final compact = bounds.maxWidth < MediaQuery.textScalerOf(context).scale(126);
        final metadata = [
          if (year != null) '$year',
          if (runtime != null && (!compact || year == null || score == null)) runtime,
        ].join(' · ');
        final small = TextStyle(fontSize: 10.8 * scale, height: 1.2, color: Colors.white.withValues(alpha: .91));
        final title = Text(
          item.displayTitle,
          maxLines: kidsTouch ? 2 : 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: Colors.white,
            fontWeight: kidsTouch ? FontWeight.w800 : FontWeight.w600,
            fontSize: kidsTouch ? (15 * scale).clamp(13, 19) : 13 * scale,
            height: 1.18,
          ),
        );
        final content = DecoratedBox(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.transparent, Color(0xc0000000), Color(0xf5000000)],
              stops: [0, .48, 1],
            ),
          ),
          child: Padding(
            padding: EdgeInsets.fromLTRB(7 * scale, (compact ? 14 : 25) * scale, 7 * scale, 9 * scale),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (fields.title)
                  kidsTouch
                      ? title
                      : PlatformDetector.isMobile(context)
                      ? TouchPosterTitle(title: title)
                      : TvPosterTitle(title: title),
                if (episodeLabel != null)
                  Text(episodeLabel!, style: small, maxLines: 1, overflow: TextOverflow.ellipsis),
                if (metadata.isNotEmpty || score != null) ...[
                  if (fields.title) SizedBox(height: 4 * scale),
                  Wrap(
                    spacing: 4,
                    runSpacing: 2,
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      if (metadata.isNotEmpty) Text(metadata, style: small),
                      if (score != null)
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: InlineRatingBadges(
                            ratings: [score],
                            textStyle: small,
                            iconSize: 10 * scale,
                            spacing: 3,
                          ),
                        ),
                    ],
                  ),
                ],
                ?source,
              ],
            ),
          ),
        );
        if (bounds.hasBoundedHeight && bounds.maxHeight < MediaQuery.textScalerOf(context).scale(92 * scale)) {
          return FittedBox(
            fit: BoxFit.scaleDown,
            child: SizedBox(width: bounds.maxWidth, child: content),
          );
        }
        return content;
      },
    );
  }
}

/// Progress and episode cards already have their own bottom caption.
class HomePosterBadge extends StatelessWidget {
  const HomePosterBadge({super.key, required this.item});
  final MediaItem item;

  @override
  Widget build(BuildContext context) {
    // A series poster must never inherit the score or GUID of one episode.
    final title = item.isEpisode && item.grandparentId != null
        ? MediaItem(
            id: item.grandparentId!,
            backend: item.backend,
            kind: MediaKind.show,
            title: item.grandparentTitle,
            serverId: item.serverId,
            libraryId: item.libraryId,
          )
        : item;
    if (!title.isMovie && !title.isShow) return const SizedBox.shrink();
    final score = posterRatingFor(title);
    Widget badge(MediaRatingSource? value) => value == null
        ? const SizedBox.shrink()
        : DecoratedBox(
            decoration: BoxDecoration(color: Colors.black87, borderRadius: BorderRadius.circular(5)),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 3),
              child: InlineRatingBadges(
                ratings: [value],
                textStyle: const TextStyle(fontSize: 10, color: Colors.white),
                iconSize: 10,
              ),
            ),
          );
    if (score?.source == 'imdb') return badge(score);
    return PosterScore(item: title, builder: (rating) => badge(rating ?? score));
  }
}

class PosterScore extends StatelessWidget {
  const PosterScore({super.key, required this.item, required this.builder});
  final MediaItem item;
  final Widget Function(MediaRatingSource?) builder;

  @override
  Widget build(BuildContext context) {
    final initial = posterRatingFor(item);
    final sources = context.watch<CatalogSourcesProvider?>();
    if (sources == null || initial?.source == 'imdb' || KidsProfileService.instance.isActiveKids) {
      return builder(initial);
    }
    final resolver = context.watch<PosterClientResolver?>();
    MediaServerClient? resolve() => item.isCatalogItem
        ? null
        : resolver == null
        ? context.getMediaClientForItemOrNull(item)
        : resolver(item);
    final client = resolve();
    final ratings = sources.posterRatings;
    return _ScoreRequest(
      key: ValueKey((ratings, item.globalKey, client, item.kind)),
      item: item,
      ratings: ratings,
      client: client,
      current: () => !sources.isDisposed && identical(ratings, sources.posterRatings) && identical(client, resolve()),
      builder: (score) => builder(score?.source == 'imdb' ? score : initial ?? score),
    );
  }
}

class _ScoreRequest extends StatefulWidget {
  const _ScoreRequest({
    super.key,
    required this.item,
    required this.ratings,
    required this.client,
    required this.current,
    required this.builder,
  });
  final MediaItem item;
  final PosterRatings ratings;
  final MediaServerClient? client;
  final bool Function() current;
  final Widget Function(MediaRatingSource?) builder;

  @override
  State<_ScoreRequest> createState() => _ScoreRequestState();
}

class _ScoreRequestState extends State<_ScoreRequest> {
  MediaRatingSource? _score;
  int _generation = 0;
  bool _active = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final active = TickerMode.valuesOf(context).enabled && ModalRoute.isCurrentOf(context) != false;
    if (_active == active) return;
    _active = active;
    final generation = ++_generation;
    if (!active) return;
    _score = widget.ratings.cached(widget.item, widget.client);
    if (_score?.source == 'imdb') return;
    unawaited(
      widget.ratings.load(
        widget.item,
        widget.client,
        posterRatingFor,
        () => mounted && generation == _generation && !KidsProfileService.instance.isActiveKids && widget.current(),
        (rating) {
          if (_score != rating) setState(() => _score = rating);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) => widget.builder(_score);
}

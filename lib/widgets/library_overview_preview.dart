import 'package:flutter/material.dart';

import '../i18n/strings.g.dart';
import '../media/media_item.dart';
import '../media/media_item_types.dart';
import '../media/media_rating.dart';
import '../media/media_server_client.dart';
import '../screens/libraries/tv_library_posters.dart';
import '../services/settings_service.dart';
import '../theme/luroka_motion.dart';
import '../utils/formatters.dart';
import '../utils/media_image_helper.dart';
import 'cycling_media_backdrop.dart';
import 'media_rating_badge.dart';
import 'optimized_media_image.dart';
import 'tv_poster_title.dart';

class LibraryOverviewPreview extends StatefulWidget {
  const LibraryOverviewPreview({
    super.key,
    required this.item,
    this.artwork,
    this.client,
    required this.hideSpoilers,
    this.favorites = false,
    this.search = false,
    this.actions,
    this.centered = false,
    this.showSynopsis = true,
  });

  final MediaItem item;
  final MediaItem? artwork;
  final MediaServerClient? client;
  final bool hideSpoilers;
  final bool favorites;
  final bool search;
  final Widget? actions;
  final bool centered;
  final bool showSynopsis;

  @override
  State<LibraryOverviewPreview> createState() => _LibraryOverviewPreviewState();
}

class _LibraryOverviewPreviewState extends State<LibraryOverviewPreview> {
  Color? _tint;

  void _artworkColor(BackdropArtworkSample? sample) {
    final tint = sample != null && sample.chroma > .06 ? sample.lowerTint : null;
    if (mounted && _tint != tint) setState(() => _tint = tint);
  }

  @override
  Widget build(BuildContext context) {
    final LibraryOverviewPreview(:item, :artwork, :client, :hideSpoilers, :favorites, :search) = widget;
    final art = artwork ?? item;
    final hidden = hideSpoilers && item.shouldHideSpoiler;
    final colors = Theme.of(context).colorScheme;
    final base = Theme.of(context).scaffoldBackgroundColor;
    final showRating =
        (!search && widget.actions == null) ||
        SettingsService.instance.read(SettingsService.posterDetails) &&
            SettingsService.instance.read(SettingsService.posterRating);
    final score = showRating ? posterRatingFor(item) : null;
    final loadScore = widget.actions != null && showRating && score?.source != 'imdb' && (item.isMovie || item.isShow);
    final metadata = [
      if (item.year != null) '${item.year}',
      if ((favorites || search || widget.actions != null) && item.genres?.isNotEmpty == true)
        item.genres!.first
      else if (item.isMovie)
        t.discover.movie
      else if (item.isShow)
        t.discover.tvShow,
      if (item.isEpisode) ?formatSeasonEpisodeLabel(item.parentIndex, item.index),
      if (item.contentRating?.isNotEmpty == true) item.contentRating!,
      if (!item.isShow && (item.durationMs ?? 0) > 0) formatDurationTextual(item.durationMs!),
    ].join('   ·   ');
    final name = item.isEpisode
        ? item.grandparentTitle ?? (hidden ? t.dashboard.spoilerHidden : item.displayTitle)
        : item.displayTitle;
    return LayoutBuilder(
      builder: (context, bounds) {
        final scale = widget.actions != null && !search && !favorites
            ? (bounds.maxWidth / 920).clamp(1.0, 1.28)
            : (bounds.maxWidth /
                      (search
                          ? 380
                          : favorites
                          ? 415
                          : 960))
                  .clamp(.85, 1.55);
        final height = bounds.maxHeight / scale;
        final small = height < 185 || MediaQuery.textScalerOf(context).scale(14) > 18;
        final artWidth = bounds.maxWidth * (favorites || search ? 1 : .70);
        final artHeight = bounds.maxHeight * (favorites ? .79 : 1);
        Widget badge(MediaRatingSource? rating) => rating == null
            ? const SizedBox.shrink()
            : Padding(
                padding: EdgeInsetsDirectional.only(end: metadata.isEmpty ? 0 : 14 * scale),
                child: InlineRatingBadges(
                  key: const ValueKey('overview_ratings'),
                  ratings: [rating],
                  textStyle: TextStyle(fontSize: 13 * scale),
                  iconSize: 15 * scale,
                ),
              );
        final title = ScrollingTitle(
          key: ValueKey(item.globalKey),
          repeat: true,
          title: Text(
            name,
            key: const ValueKey('overview_title'),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize:
                  (small || search
                      ? 21
                      : favorites
                      ? 32
                      : 27) *
                  scale,
              height: 1.08,
              fontWeight: FontWeight.w700,
              letterSpacing: -.7,
            ),
          ),
        );
        final logo = hidden ? null : item.clearLogoPath ?? (art.globalKey == item.globalKey ? art.clearLogoPath : null);

        return Stack(
          fit: StackFit.expand,
          children: [
            ColoredBox(color: base),
            PositionedDirectional(
              top: 0,
              height: artHeight,
              end: 0,
              width: artWidth,
              child: ExcludeSemantics(
                child: CyclingMediaBackdrop(
                  mediaKey: art.globalKey,
                  fallbackImagePaths: !hidden && !art.isEpisode ? [?art.thumbPath] : const [],
                  imagePaths: hidden
                      ? [?item.grandparentArtPath]
                      : art.heroArtCandidates(
                          containerAspectRatio: favorites || search ? artWidth / artHeight : 16 / 9,
                        ),
                  client: client,
                  active: false,
                  width: artWidth,
                  height: artHeight,
                  alignment: favorites ? const Alignment(0, -.45) : Alignment.center,
                  onArtworkSample: favorites && !hidden ? _artworkColor : null,
                  fadeDuration: hidden ? Duration.zero : const Duration(milliseconds: 280),
                  imageType: ImageType.featureArt,
                  fallbackColor: base,
                ),
              ),
            ),
            if (!search)
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: AlignmentDirectional.centerStart,
                    end: AlignmentDirectional.centerEnd,
                    colors: favorites
                        ? [Colors.transparent, base.withValues(alpha: .05), base]
                        : [base, base.withValues(alpha: .92), base.withValues(alpha: 0)],
                    stops: favorites ? const [0, .78, 1] : const [.30, .43, .69],
                  ),
                ),
              ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: search
                      ? [Colors.transparent, base.withValues(alpha: .12), base.withValues(alpha: .8), base]
                      : favorites
                      ? [
                          base.withValues(alpha: .34),
                          Colors.transparent,
                          base.withValues(alpha: .12),
                          base.withValues(alpha: .90),
                          base,
                        ]
                      : [base.withValues(alpha: .65), Colors.transparent, Colors.transparent, base],
                  stops: favorites
                      ? const [0, .16, .33, .64, .79]
                      : search
                      ? const [0, .32, .68, 1]
                      : const [0, .22, .62, 1],
                ),
              ),
            ),
            if (favorites)
              AnimatedContainer(
                duration: LurokaMotion.of(context),
                curve: LurokaMotion.curve,
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const AlignmentDirectional(-.85, .42),
                    radius: .88,
                    colors: [
                      hidden ? Colors.transparent : (_tint ?? colors.primary).withValues(alpha: .17),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            Padding(
              padding: EdgeInsetsDirectional.only(
                end: widget.centered ? 16 * scale : 0,
                start:
                    (search
                        ? 16
                        : favorites
                        ? 28
                        : 30) *
                    scale,
                top: 6 * scale,
                bottom:
                    (search
                        ? 12
                        : favorites
                        ? 28
                        : 8) *
                    scale,
              ),
              child: Align(
                alignment: widget.centered
                    ? Alignment.bottomCenter
                    : favorites || search
                    ? AlignmentDirectional.bottomStart
                    : AlignmentDirectional.centerStart,
                child: SizedBox(
                  width:
                      bounds.maxWidth *
                      (search
                          ? .92
                          : favorites
                          ? .86
                          : small
                          ? .55
                          : .50),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: widget.centered ? CrossAxisAlignment.center : CrossAxisAlignment.start,
                    children: [
                      if (favorites && height > 300)
                        Padding(
                          padding: EdgeInsets.only(bottom: 13 * scale),
                          child: Row(
                            children: [
                              Icon(Icons.favorite_rounded, color: colors.primary, size: 15 * scale),
                              const SizedBox(width: 7),
                              Flexible(
                                child: Text(
                                  t.libraries.filterCategories.favorites,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 13 * scale,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: .9,
                                    color: colors.onSurface,
                                  ),
                                ),
                              ),
                              SizedBox(width: 12 * scale),
                              SizedBox(
                                width: 48 * scale,
                                height: 1,
                                child: ColoredBox(color: colors.primary.withValues(alpha: .65)),
                              ),
                            ],
                          ),
                        ),
                      ConstrainedBox(
                        constraints: BoxConstraints(
                          maxHeight:
                              (small || search
                                  ? 39
                                  : favorites
                                  ? 76
                                  : 62) *
                              scale,
                        ),
                        child: logo == null
                            ? title
                            : Semantics(
                                label: name,
                                image: true,
                                child: OptimizedMediaImage(
                                  client: client,
                                  imagePath: logo,
                                  imageType: ImageType.logo,
                                  logoToneTarget: colors.onSurface,
                                  logoToneRemapMixed: false,
                                  width: (favorites ? 285 : 260) * scale,
                                  fit: BoxFit.contain,
                                  alignment: widget.centered ? Alignment.center : Alignment.centerLeft,
                                  placeholder: (_, _) => title,
                                  errorWidget: (_, _, _) => title,
                                ),
                              ),
                      ),
                      if (score != null || loadScore || metadata.isNotEmpty) ...[
                        SizedBox(height: (small || search ? 5 : 10) * scale),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (loadScore) PosterScore(item: item, builder: badge) else badge(score),
                              Text(
                                metadata,
                                style: TextStyle(fontSize: 13 * scale, color: colors.onSurfaceVariant),
                              ),
                            ],
                          ),
                        ),
                      ],
                      if (widget.showSynopsis &&
                          height >= 128 &&
                          (!search || hidden || item.summary?.trim().isNotEmpty == true)) ...[
                        SizedBox(height: (small || search ? 6 : 12) * scale),
                        Flexible(
                          child: LayoutBuilder(
                            builder: (context, space) {
                              final lines =
                                  (space.maxHeight / (MediaQuery.textScalerOf(context).scale(14 * scale) * 1.35))
                                      .floor();
                              if (lines < 1) return const SizedBox.shrink();
                              return TvSynopsis(
                                hidden
                                    ? t.dashboard.spoilerHidden
                                    : item.summary?.trim().isNotEmpty == true
                                    ? item.summary!
                                    : t.dashboard.synopsisUnavailable,
                                key: ValueKey(item.globalKey),
                                maxLines: lines.clamp(1, search ? (height < 240 ? 2 : 3) : (favorites ? 4 : 5)),
                                style: TextStyle(
                                  fontSize: 14 * scale,
                                  height: 1.35,
                                  color: colors.onSurface.withValues(alpha: .9),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                      if (widget.actions case final actions?) ...[const SizedBox(height: 8), actions],
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

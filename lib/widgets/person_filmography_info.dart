import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../media/media_item.dart';
import '../media/media_kind.dart';
import '../media/media_rating.dart';
import '../i18n/strings.g.dart';
import '../providers/catalog_sources_provider.dart';
import '../utils/formatters.dart';
import '../utils/provider_extensions.dart';
import 'media_rating_badge.dart';

typedef PersonTitleSelection = ({MediaItem item, int copies});

class PersonFilmographyInfo extends SliverPersistentHeaderDelegate {
  PersonFilmographyInfo({
    required this.selection,
    required this.fallback,
    required this.count,
    required this.inset,
    required this.extent,
  });
  final ValueNotifier<PersonTitleSelection?> selection;
  final PersonTitleSelection? fallback;
  final int count;
  final double inset, extent;
  @override
  double get minExtent => extent;
  @override
  double get maxExtent => extent;
  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) => ColoredBox(
    color: Theme.of(context).scaffoldBackgroundColor,
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: inset, vertical: 6),
      child: ValueListenableBuilder<PersonTitleSelection?>(
        valueListenable: selection,
        builder: (context, focused, _) {
          final selected = focused ?? fallback;
          final item = selected?.item;
          final theme = Theme.of(context);
          final metadata = item == null
              ? ''
              : [
                  if (item.year != null) '${item.year}',
                  item.kind == MediaKind.show ? t.discover.tvShow : t.discover.movie,
                  if (item.isWatched) t.detailComposition.watched,
                  if (item.kind == MediaKind.show && (item.unwatchedCount ?? 0) > 0)
                    t.personSpotlight.unwatchedEpisodes(n: item.unwatchedCount!),
                  if (selected!.copies > 1) t.personSpotlight.copies(n: selected.copies),
                  if (item.mediaVersions != null && item.mediaVersions!.length > 1)
                    t.personSpotlight.versions(n: item.mediaVersions!.length),
                  if (item.durationMs != null && item.kind == MediaKind.movie) formatDurationTextual(item.durationMs!),
                ].join(' · ');
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                t.personSpotlight.libraryTitles(n: count),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              ),
              if (item != null) ...[
                Text(
                  item.displayTitle,
                  key: const ValueKey('person_focused_title'),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                ),
                Row(
                  children: [
                    _FilmographyImdbBadge(key: ValueKey(item.globalKey), item: item),
                    Flexible(
                      child: Text(
                        metadata,
                        key: const ValueKey('person_focused_metadata'),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          );
        },
      ),
    ),
  );
  @override
  bool shouldRebuild(covariant PersonFilmographyInfo oldDelegate) =>
      oldDelegate.selection != selection ||
      oldDelegate.fallback != fallback ||
      oldDelegate.count != count ||
      oldDelegate.inset != inset ||
      oldDelegate.extent != extent;
}

class _FilmographyImdbBadge extends StatefulWidget {
  const _FilmographyImdbBadge({super.key, required this.item});

  final MediaItem item;

  @override
  State<_FilmographyImdbBadge> createState() => _FilmographyImdbBadgeState();
}

class _FilmographyImdbBadgeState extends State<_FilmographyImdbBadge> {
  Stream<List<MediaRatingSource>>? _ratings;

  @override
  void initState() {
    super.initState();
    if (_imdb(widget.item.ratings) != null) return;
    _ratings = context.read<CatalogSourcesProvider?>()?.communityRatingsForLibraryItem(
      widget.item,
      client: context.getMediaClientForItemOrNull(widget.item),
    );
  }

  MediaRatingSource? _imdb(List<MediaRatingSource>? ratings) =>
      ratings?.where((rating) => rating.source.toLowerCase() == 'imdb').firstOrNull;

  @override
  Widget build(BuildContext context) {
    Widget badge(MediaRatingSource? rating) => rating == null
        ? const SizedBox.shrink()
        : Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: InlineRatingBadges(ratings: [rating], textStyle: Theme.of(context).textTheme.bodySmall),
          );

    final local = _imdb(widget.item.ratings);
    final fallback = posterRatingFor(widget.item);
    if (local != null || _ratings == null) return badge(local ?? fallback);
    return StreamBuilder<List<MediaRatingSource>>(
      stream: _ratings,
      builder: (context, snapshot) => badge(_imdb(snapshot.data) ?? fallback),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../media/ids.dart';
import '../media/media_item.dart';
import '../media/media_rating.dart';
import '../providers/catalog_sources_provider.dart';
import '../providers/multi_server_provider.dart';
import '../services/catalog/community_ratings.dart';
import '../utils/formatters.dart';
import '../utils/platform_detector.dart';
import 'media_rating_badge.dart';
import 'tv_poster_title.dart';

class LibraryFocusedInfo extends SliverPersistentHeaderDelegate {
  LibraryFocusedInfo(this.selection, this.fallback);
  final ValueNotifier<MediaItem?> selection;
  final MediaItem? fallback;
  @override
  double get minExtent => 58;
  @override
  double get maxExtent => 58;
  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) => SizedBox.expand(
    child: ColoredBox(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: ValueListenableBuilder<MediaItem?>(
        valueListenable: selection,
        builder: (context, selected, _) {
          final item = selected ?? fallback;
          if (item == null) return const SizedBox.shrink();
          return FocusedMediaInfo(item: item, enrichRatings: true);
        },
      ),
    ),
  );
  @override
  bool shouldRebuild(covariant LibraryFocusedInfo oldDelegate) =>
      oldDelegate.fallback != fallback || oldDelegate.selection != selection;
}

/// Compact, non-focusable metadata for the currently focused TV poster.
class FocusedMediaInfo extends StatefulWidget {
  const FocusedMediaInfo({super.key, required this.item, this.enrichRatings = false});

  final MediaItem item;
  final bool enrichRatings;

  @override
  State<FocusedMediaInfo> createState() => _FocusedMediaInfoState();
}

class _FocusedMediaInfoState extends State<FocusedMediaInfo> {
  Future<List<MediaRatingSource>>? _ratings;

  List<MediaRatingSource> _attributed(List<MediaRatingSource> ratings) => ratings
      .where((rating) => rating.source == 'imdb' || rating.source.startsWith('rottenTomatoes'))
      .toList();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadRatings();
  }

  @override
  void didUpdateWidget(FocusedMediaInfo oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.item.globalKey != widget.item.globalKey || oldWidget.enrichRatings != widget.enrichRatings) {
      _loadRatings();
    }
  }

  void _loadRatings() {
    if (!widget.enrichRatings || widget.item.serverId == null) {
      _ratings = null;
      return;
    }
    final item = widget.item;
    final client = context.read<MultiServerProvider?>()?.getClientForServer(ServerId(item.serverId!));
    final sources = context.read<CatalogSourcesProvider?>();
    if (client == null) {
      _ratings = null;
      return;
    }
    _ratings = () async {
      await Future<void>.delayed(const Duration(milliseconds: 300));
      if (!mounted || widget.item.globalKey != item.globalKey) return mediaRatingsFor(item);
      var detailed = item;
      try {
        detailed = await client.fetchItem(item.id) ?? item;
      } catch (_) {}
      var ratings = mediaRatingsFor(detailed);
      if (ratings.isEmpty) ratings = mediaRatingsFor(item);
      if (sources != null && mounted && widget.item.globalKey == item.globalKey) {
        try {
          final community = await sources.communityRatingsForLibraryItem(detailed, client: client).last;
          ratings = withCommunityRatings(ratings, community);
        } catch (_) {}
      }
      return _attributed(ratings);
    }();
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final title = Text(
      item.displayTitle,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
    );
    return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 5),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (PlatformDetector.isTV())
          ScrollingTitle(key: ValueKey(item.globalKey), title: title, repeat: true)
        else
          title,
        Row(
          children: [
            Text(
              [
                if (item.year != null) '${item.year}',
                if (item.durationMs != null) formatDurationTextual(item.durationMs!),
              ].join(' · '),
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(width: 12),
            Flexible(
              child: FutureBuilder<List<MediaRatingSource>>(
                future: _ratings,
                builder: (context, snapshot) => InlineRatingBadges(
                  ratings: snapshot.data ?? _attributed(mediaRatingsFor(item)),
                  textStyle: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );
  }
}

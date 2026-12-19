import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../media/ids.dart';
import '../media/media_item.dart';
import '../media/media_item_types.dart';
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
  // The pinned header's contents depend on focus, not on each pixel of scroll.
  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) => _header;
  late final Widget _header = RepaintBoundary(child: _LibraryHeader(selection, fallback));
  @override
  bool shouldRebuild(covariant LibraryFocusedInfo oldDelegate) =>
      oldDelegate.fallback != fallback || oldDelegate.selection != selection;
}

class _LibraryHeader extends StatelessWidget {
  const _LibraryHeader(this.selection, this.fallback);
  final ValueNotifier<MediaItem?> selection;
  final MediaItem? fallback;
  @override
  Widget build(BuildContext context) => SizedBox.expand(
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
}

/// Compact, non-focusable metadata for the currently focused TV poster.
class FocusedMediaInfo extends StatefulWidget {
  const FocusedMediaInfo({
    super.key,
    required this.item,
    this.enrichRatings = false,
    this.inline = false,
    this.ratingsBuilder,
  });

  final MediaItem item;
  final bool enrichRatings;
  final bool inline;
  final Widget Function(List<MediaRatingSource>)? ratingsBuilder;

  @override
  State<FocusedMediaInfo> createState() => _FocusedMediaInfoState();
}

class _FocusedMediaInfoState extends State<FocusedMediaInfo> {
  Timer? _settle;
  List<MediaRatingSource>? _ratings;

  @override
  void dispose() {
    _settle?.cancel();
    super.dispose();
  }

  List<MediaRatingSource> _attributed(List<MediaRatingSource> ratings) => [
    ?(posterRatingFor(widget.item, ratings: ratings) ?? posterRatingFor(widget.item)),
    ...ratings.where((rating) => rating.source.startsWith('rottenTomatoes')),
  ];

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
    _settle?.cancel();
    _settle = null;
    _ratings = null;
    if (!widget.enrichRatings || widget.item.serverId == null) {
      return;
    }
    final item = widget.item;
    final client = context.read<MultiServerProvider?>()?.getClientForServer(ServerId(item.serverId!));
    final sources = context.read<CatalogSourcesProvider?>();
    if (client == null) return;
    late final Timer request;
    bool current() =>
        mounted &&
        identical(request, _settle) &&
        TickerMode.valuesOf(context).enabled &&
        (ModalRoute.isCurrentOf(context) ?? true);
    request = Timer(const Duration(milliseconds: 620), () async {
      if (!current()) return;
      var detailed = item;
      try {
        detailed = await client.fetchItem(item.id) ?? item;
      } catch (_) {}
      var ratings = mediaRatingsFor(detailed);
      if (ratings.isEmpty) ratings = mediaRatingsFor(item);
      if (sources != null && current()) {
        try {
          final community = await sources.communityRatingsForLibraryItem(detailed, client: client).last;
          ratings = withCommunityRatings(ratings, community);
        } catch (_) {}
      }
      if (current()) setState(() => _ratings = _attributed(ratings));
    });
    _settle = request;
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final ratings = _ratings ?? _attributed(mediaRatingsFor(item));
    if (widget.ratingsBuilder case final builder?) return builder(ratings);
    final details = [
      if (item.year != null) '${item.year}',
      if (!item.isShow && (item.durationMs ?? 0) > 0) formatDurationTextual(item.durationMs!),
    ].join(' · ');
    final title = Text(
      item.displayTitle,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
    );
    if (widget.inline) {
      return Row(
        children: [
          Flexible(
            child: ScrollingTitle(key: ValueKey(item.globalKey), title: title, repeat: true),
          ),
          if (details.isNotEmpty || ratings.isNotEmpty)
            Flexible(
              child: Padding(
                padding: const EdgeInsetsDirectional.only(start: 16),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (details.isNotEmpty) Text(details),
                      if (ratings.isNotEmpty) ...[const SizedBox(width: 14), InlineRatingBadges(ratings: ratings)],
                    ],
                  ),
                ),
              ),
            ),
        ],
      );
    }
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
              Text(details, style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(width: 12),
              Flexible(
                child: InlineRatingBadges(ratings: ratings, textStyle: Theme.of(context).textTheme.bodySmall),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

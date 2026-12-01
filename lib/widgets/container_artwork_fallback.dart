import 'package:flutter/material.dart';
import '../i18n/strings.g.dart';
import '../media/media_item.dart';
import '../media/media_playlist.dart';
import '../media/ids.dart';
import '../utils/provider_extensions.dart';
import '../utils/media_server_http_client.dart';
import 'optimized_media_image.dart';

/// Read only, lazy and bounded: missing container artwork uses at most four members.
class ContainerArtworkFallback extends StatefulWidget {
  const ContainerArtworkFallback({super.key, required this.item, this.collectionCover = false});
  final Object item;
  final bool collectionCover;
  @override
  State<ContainerArtworkFallback> createState() => _ContainerArtworkFallbackState();
}

class _ContainerArtworkFallbackState extends State<ContainerArtworkFallback> {
  final _abort = AbortController();
  List<MediaItem> _members = const [];
  String? _years;
  bool _started = false;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    _load();
  }

  Future<void> _load() async {
    final item = widget.item;
    final id = item is MediaItem ? item.serverId : (item as MediaPlaylist).serverId;
    final client = context.tryGetMediaClientForServer(serverIdOrNull(id));
    if (client == null) return;
    try {
      final page = item is MediaItem
          ? await client.fetchCollectionPage(item.id, start: 0, size: 4, abort: _abort)
          : await client.fetchPlaylistPage((item as MediaPlaylist).id, start: 0, size: 4, abort: _abort);
      if (!mounted) return;
      setState(() {
        _members = page.items.where((e) => e.thumbPath != null).take(4).toList();
        if (widget.collectionCover && page.items.isNotEmpty && page.items.length == page.totalCount) {
          final years = page.items.map((member) => member.year).nonNulls.toList()..sort();
          if (years.length == page.items.length) {
            _years = years.first == years.last ? '${years.first}' : '${years.first}–${years.last}';
          }
        }
      });
    } catch (_) {
      /* A plain container silhouette remains a valid fallback. */
    }
  }

  @override
  void dispose() {
    _abort.abort();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final id = item is MediaItem ? item.serverId : (item as MediaPlaylist).serverId;
    final client = context.tryGetMediaClientForServer(serverIdOrNull(id));
    if (widget.collectionCover && item is MediaItem) {
      final backdrop = item.artPath ?? _members.firstOrNull?.artPath ?? item.thumbPath;
      final posters = _members.map((member) => member.thumbPath!).toSet().take(3).toList();
      if (posters.isEmpty && item.thumbPath != null) posters.add(item.thumbPath!);
      final count = item.childCount ?? item.leafCount;
      final caption = [if (count != null) t.playlists.itemCount(count: count), ?_years].join(' · ');
      return LayoutBuilder(
        builder: (context, bounds) {
          final width = bounds.maxWidth;
          final height = bounds.maxHeight;
          final inset = width * .045;
          final titleSize = (width * .068).clamp(15.0, 32.0);
          return ColoredBox(
            color: Theme.of(context).colorScheme.surfaceContainerHigh,
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (backdrop != null)
                  OptimizedMediaImage.poster(client: client, imagePath: backdrop, width: width, height: height),
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomLeft,
                      end: Alignment.topRight,
                      colors: [Color(0xf00b0b16), Color(0xa50b0b16), Color(0x440b0b16)],
                    ),
                  ),
                ),
                for (var i = posters.length - 1; i >= 0; i--)
                  Positioned(
                    right: inset + i * width * .038,
                    top: height * .13,
                    child: Transform.rotate(
                      angle: -i * .095,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: OptimizedMediaImage.poster(
                          client: client,
                          imagePath: posters[i],
                          width: height * .48,
                          height: height * .72,
                        ),
                      ),
                    ),
                  ),
                Positioned(
                  left: inset,
                  right: posters.isEmpty ? inset : width * .40,
                  bottom: inset,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.displayTitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: titleSize,
                          height: 1.08,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (caption.isNotEmpty)
                        Text(
                          caption,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: Colors.white, fontSize: (titleSize * .67).clamp(11.0, 21.0)),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      );
    }
    if (_members.isEmpty) {
      return ColoredBox(
        color: Theme.of(context).colorScheme.surfaceContainerHigh,
        child: const Center(child: Icon(Icons.collections_rounded, size: 36)),
      );
    }
    return LayoutBuilder(
      builder: (context, bounds) => Wrap(
        children: [
          for (var i = 0; i < 4; i++)
            OptimizedMediaImage.poster(
              client: client,
              imagePath: _members[i % _members.length].thumbPath,
              width: bounds.maxWidth / 2,
              height: bounds.maxHeight / 2,
              fit: BoxFit.cover,
            ),
        ],
      ),
    );
  }
}

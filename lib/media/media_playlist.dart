import '../utils/global_key_utils.dart';
import 'ids.dart';
import 'media_backend.dart';
import 'media_item.dart';
import 'media_kind.dart';

/// Backend-neutral playlist record. Holds metadata only — items are fetched
/// separately via the client.
class MediaPlaylist {
  /// Backend-opaque identifier (Plex `ratingKey`, Jellyfin playlist `Id`).
  final String id;
  final MediaBackend backend;
  final String title;
  final String? summary;
  final String? guid;

  /// Plex smart-playlist marker; always false for Jellyfin (no equivalent).
  final bool smart;

  /// `video`, `audio`, or `photo`. Drives default sort and rendering.
  final String playlistType;

  bool playsAsAudio(Iterable<MediaItem> items) =>
      playlistType == 'audio' || (playlistType == 'unknown' && items.firstOrNull?.kind == MediaKind.track);

  final int? durationMs;

  /// Number of items in the playlist.
  final int? leafCount;
  final int? viewCount;

  final int? addedAt;
  final int? updatedAt;
  final int? lastViewedAt;

  /// Plex composite (auto-generated grid). Null on Jellyfin.
  final String? compositeImagePath;
  final String? thumbPath;

  final String? serverId;
  final String? serverName;

  const MediaPlaylist({
    required this.id,
    required this.backend,
    required this.title,
    required this.playlistType,
    this.summary,
    this.guid,
    this.smart = false,
    this.durationMs,
    this.leafCount,
    this.viewCount,
    this.addedAt,
    this.updatedAt,
    this.lastViewedAt,
    this.compositeImagePath,
    this.thumbPath,
    this.serverId,
    this.serverName,
  });

  /// Image used to represent the playlist in browse views. A user-assigned
  /// poster ([thumbPath]) wins over the Plex auto-generated composite.
  String? get displayImagePath => thumbPath ?? compositeImagePath;

  /// Display-friendly title (alias of [title] for parity with [MediaItem]).
  String get displayTitle => title;

  String get globalKey => serverId != null ? buildGlobalKey(ServerId(serverId!), id) : id;
}

/// Playlist entry IDs distinguish repeated copies of the same media item.
int playlistEntryIndex(List<MediaItem> items, MediaItem selected) {
  Object? entryId(MediaItem item) => switch (item) {
    PlexMediaItem(:final playlistItemId) => playlistItemId,
    JellyfinMediaItem(:final playlistItemId) => playlistItemId,
  };
  final id = entryId(selected);
  if (id != null) {
    final exact = items.indexWhere((item) => item.globalKey == selected.globalKey && entryId(item) == id);
    if (exact >= 0) return exact;
  }
  return items.indexWhere((item) => item.globalKey == selected.globalKey);
}

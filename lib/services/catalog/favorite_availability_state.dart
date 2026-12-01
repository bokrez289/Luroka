import 'package:flutter/foundation.dart';

/// A successful observation of one favorite in the active profile's libraries.
@immutable
class FavoriteAvailabilityState {
  const FavoriteAvailabilityState({
    this.available = false,
    this.episodeBaseline = false,
    this.episodes = const {},
    this.pendingAvailable = false,
    this.pendingEpisodes = 0,
    this.revision = 0,
  });

  final bool available;
  final bool episodeBaseline;
  final Set<String> episodes;
  final bool pendingAvailable;
  final int pendingEpisodes;
  final int revision;

  FavoriteAvailabilityState acknowledge(int seenRevision) {
    if (seenRevision != revision) return this;
    return FavoriteAvailabilityState(
      available: available,
      episodeBaseline: episodeBaseline,
      episodes: episodes,
      revision: revision,
    );
  }

  Map<String, Object> toJson() => {
    'available': available,
    'episodeBaseline': episodeBaseline,
    'episodes': episodes.toList()..sort(),
    'pendingAvailable': pendingAvailable,
    'pendingEpisodes': pendingEpisodes,
    'revision': revision,
  };

  factory FavoriteAvailabilityState.fromJson(Map<String, Object?> json) {
    final available = json['available'];
    final baseline = json['episodeBaseline'];
    final episodes = json['episodes'];
    final pendingAvailable = json['pendingAvailable'] ?? false;
    final pendingEpisodes = json['pendingEpisodes'] ?? 0;
    final revision = json['revision'] ?? 0;
    if (available is! bool || baseline is! bool || episodes is! List || episodes.any((e) => e is! String)) {
      throw const FormatException('Invalid favorite availability state');
    }
    if (pendingAvailable is! bool ||
        pendingEpisodes is! int ||
        pendingEpisodes < 0 ||
        revision is! int ||
        revision < 0) {
      throw const FormatException('Invalid favorite availability notification');
    }
    return FavoriteAvailabilityState(
      available: available,
      episodeBaseline: baseline,
      episodes: episodes.cast<String>().toSet(),
      pendingAvailable: pendingAvailable,
      pendingEpisodes: pendingEpisodes,
      revision: revision,
    );
  }
}

/// Never turn a failed or partial lookup into evidence of disappearance.
/// Episode keys are accumulated so temporary server loss cannot re-alert.
({FavoriteAvailabilityState state, bool newlyAvailable, Set<String> newEpisodes}) observeFavoriteAvailability({
  required FavoriteAvailabilityState previous,
  required bool found,
  required bool lookupComplete,
  Set<String>? completeEpisodes,
}) {
  final newlyAvailable = found && !previous.available;
  final nextEpisodes = <String>{...previous.episodes};
  final newEpisodes = <String>{};
  if (found && completeEpisodes != null) {
    if (previous.episodeBaseline && previous.available) {
      newEpisodes.addAll(completeEpisodes.difference(previous.episodes));
    }
    nextEpisodes.addAll(completeEpisodes);
  }
  return (
    state: FavoriteAvailabilityState(
      available: found || !lookupComplete && previous.available,
      episodeBaseline: previous.episodeBaseline || found && completeEpisodes != null,
      episodes: Set.unmodifiable(nextEpisodes),
      pendingAvailable: previous.pendingAvailable || newlyAvailable,
      pendingEpisodes: previous.pendingEpisodes + newEpisodes.length,
      revision: previous.revision + (newlyAvailable || newEpisodes.isNotEmpty ? 1 : 0),
    ),
    newlyAvailable: newlyAvailable,
    newEpisodes: Set.unmodifiable(newEpisodes),
  );
}

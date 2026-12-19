import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../i18n/strings.g.dart';
import '../media/media_kind.dart';
import '../models/catalog/catalog_item.dart';
import '../providers/catalog_sources_provider.dart';
import '../providers/seerr_requests_provider.dart';

String seerrRequestProgressLabel(RequestProgress progress) => switch (progress) {
  RequestProgress.pending => t.explore.badge.pendingApproval,
  RequestProgress.processing => t.seerr.statusApproved,
  RequestProgress.declined => t.seerr.requestDeclined,
  RequestProgress.failed => t.seerr.requestFailedStatus,
  RequestProgress.needsAttention => t.seerr.needsAttention,
  RequestProgress.availableInSeerr => t.seerr.availableInSeerr,
  RequestProgress.partiallyAvailable => t.seerr.statusPartiallyAvailable,
};

class SeerrRequestedSeasons extends StatelessWidget {
  const SeerrRequestedSeasons({super.key, required this.item});

  final CatalogItem item;

  @override
  Widget build(BuildContext context) {
    if (item.source != CatalogSourceId.seerr || item.kind != MediaKind.show) return const SizedBox.shrink();
    final requests = context.watch<SeerrRequestsProvider?>();
    final connection = requests?.connection;
    if (connection == null || !identical(connection, context.watch<CatalogSourcesProvider?>()?.seerrSource?.client)) {
      return const SizedBox.shrink();
    }
    final entries = requests!.requestsFor(item.kind, item.ids.tmdb).where((entry) => entry.seasons.isNotEmpty).toList();
    if (entries.isEmpty) return const SizedBox.shrink();
    final style = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(t.seerr.yourRequest, style: style.titleMedium),
          for (final entry in entries) ..._seasonRows(entry, style.bodyMedium),
        ],
      ),
    );
  }

  Iterable<Widget> _seasonRows(SeerrRequestEntry entry, TextStyle? style) sync* {
    final requestedEpisodes = entry.requestedEpisodes;
    yield const SizedBox(height: 6);
    for (final season in entry.seasons.keys.toList()..sort()) {
      yield Padding(
        padding: const EdgeInsets.only(bottom: 4),
        child: Text(
          [
            t.common.seasonNumber(number: season),
            if (requestedEpisodes[season] case final episodes? when episodes.isNotEmpty)
              t.seerr.episodesSelected(episodes: (episodes.toSet().toList()..sort()).join(', ')),
            if (entry.request.is4k == true) '4K',
            seerrRequestProgressLabel(entry.seasons[season]!),
          ].join(' · '),
          style: style,
        ),
      );
    }
  }
}

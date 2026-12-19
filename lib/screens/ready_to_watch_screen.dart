part of 'seerr_requests_screen.dart';

enum _ReadyOption { refresh, cleared }

class _ReadyNotificationSwitch extends StatelessWidget {
  const _ReadyNotificationSwitch();

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: ReadyToWatchNotifications.preference,
    builder: (context, _) => SwitchListTile(
      secondary: const Icon(Icons.notifications_outlined),
      title: Text(t.seerr.readyNotifications),
      value: ReadyToWatchNotifications.enabled,
      onChanged: (_) async {
        final changed = await ReadyToWatchNotifications.toggle();
        if (!changed && context.mounted) {
          await showErrorDialog(context, t.seerr.readyNotificationsDenied);
        }
      },
    ),
  );
}

class _ReadyToWatchScreen extends StatefulWidget {
  const _ReadyToWatchScreen({super.key, required this.requests, required this.unavailable});

  final SeerrRequestsProvider requests;
  final bool unavailable;

  @override
  State<_ReadyToWatchScreen> createState() => _ReadyToWatchScreenState();
}

class _ReadyToWatchScreenState extends State<_ReadyToWatchScreen> {
  final _imdb = <CatalogItemIds, Future<MediaRatingSource?>>{};
  bool _cleared = false;

  String _metadata(ReadyRequest row) {
    final title = row.entry.title;
    final duration = row.target.item.durationMs;
    final genres = title.genres?.isNotEmpty == true ? title.genres : row.target.libraryTitle.genres;
    return [
      if ((title.year ?? row.target.libraryTitle.year) case final year?) '$year',
      if (row.season case final season?) _requestSlotLabel(season, row.episode),
      if (duration != null && duration > 0) formatDurationTextual(duration),
      if (row.entry.request.is4k == true) '4K',
      if (row.season == null)
        if (genres?.take(2).join(' / ') case final String genre when genre.isNotEmpty) genre,
    ].join(' · ');
  }

  bool _canUse(ReadyRequest row) => _canUseReady(widget.requests, row, _cleared);

  Widget _credits(BuildContext context, ReadyRequest row) {
    final title = row.entry.title;
    final item = row.target.item;
    final directors =
        (item.directors?.isNotEmpty == true
                ? item.directors!
                : [
                    for (final credit in title.credits ?? const <CatalogCredit>[])
                      if (credit.role == CatalogCreditRole.director) credit.name,
                  ])
            .where((name) => name.trim().isNotEmpty)
            .take(2)
            .join(', ');
    final rating = [
      ...mediaRatingsFor(item),
      ...mediaRatingsFor(row.target.libraryTitle),
      ...?title.ratings,
    ].where((rating) => rating.source.toLowerCase() == 'imdb' && rating.value > 0).firstOrNull;
    final sources = context.read<CatalogSourcesProvider?>();
    final libraryTitle = row.target.libraryTitle;
    final client = context.tryGetMediaClientForServer(serverIdOrNull(libraryTitle.serverId));
    final lookup = rating != null || sources == null
        ? null
        : _imdb.putIfAbsent(title.ids, () async {
            try {
              var lookupTitle = title;
              if (title.ids.imdb == null && client != null) {
                final ids = await client.fetchExternalIds(libraryTitle.id).timeout(const Duration(seconds: 4));
                if (!mounted || !_canUse(row) || ids.imdb == null) return null;
                lookupTitle = title.enrichedWith(
                  CatalogItem(
                    source: title.source,
                    kind: title.kind,
                    title: title.title,
                    ids: CatalogItemIds.fromExternal(ids),
                  ),
                );
              }
              final ratings = await sources.imdbRatingsForCatalogItem(lookupTitle).timeout(const Duration(seconds: 6));
              return ratings.where((rating) => rating.source == 'imdb' && rating.value > 0).firstOrNull;
            } catch (_) {
              return null;
            }
          });
    final style = Theme.of(context).textTheme.bodyMedium;
    return FutureBuilder<MediaRatingSource?>(
      key: ObjectKey(title.ids),
      future: lookup,
      builder: (context, snapshot) {
        final score = rating ?? snapshot.data ?? posterRatingFor(item) ?? posterRatingFor(libraryTitle);
        if (score == null && directors.isEmpty) return const SizedBox.shrink();
        return Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Wrap(
            spacing: 12,
            runSpacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              if (score != null) InlineRatingBadges(ratings: [score], textStyle: style),
              if (directors.isNotEmpty) Text('${t.discover.director}: $directors', style: style),
            ],
          ),
        );
      },
    );
  }

  Widget _phoneCard(BuildContext context, ReadyRequest row) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final title = row.entry.title.title;
    final metadata = _metadata(row);
    return Card(
      key: ValueKey(row.entry.key(row.season, row.episode)),
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      color: colors.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colors.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _RequestPoster(title: row.entry.title, libraryTitle: row.target.libraryTitle, width: 76),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: Text(
                                title.isEmpty ? row.target.libraryTitle.displayTitle : title,
                                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                              ),
                            ),
                          ),
                          _ReadySlotActions(requests: widget.requests, row: row, cleared: _cleared),
                        ],
                      ),
                      if (metadata.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(metadata, style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant)),
                      ],
                      _credits(context, row),
                    ],
                  ),
                ),
              ],
            ),
            if (_readySynopsis(row) case final String synopsis)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Text(synopsis, maxLines: 2, overflow: TextOverflow.ellipsis, style: theme.textTheme.bodyMedium),
              ),
            const Divider(height: 16),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              spacing: 8,
              runSpacing: 4,
              children: [
                FilledButton.tonalIcon(
                  style: FilledButton.styleFrom(minimumSize: const Size(0, 44)),
                  onPressed: () {
                    if (_canUse(row)) unawaited(_watch(context, widget.requests, row.target));
                  },
                  icon: const Icon(Icons.play_arrow_rounded, size: 20),
                  label: Text(t.seerr.watchNow),
                ),
                TextButton(
                  style: TextButton.styleFrom(minimumSize: const Size(0, 44)),
                  onPressed: () {
                    if (_canUse(row)) unawaited(navigateToMediaItemDetails(context, row.target.libraryTitle));
                  },
                  child: Text(t.mediaMenu.viewDetails),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final requests = widget.requests;
    final busy = requests.loading || requests.updating;
    final rows = _readyRows(requests, _cleared);
    final showCleared = !_cleared && _readyRows(requests, true).isNotEmpty;
    final theme = Theme.of(context);
    final toolbar = Row(
      children: [
        const BackButton(),
        const SizedBox(width: 6),
        Expanded(child: Text(_cleared ? t.seerr.showCleared : t.seerr.readyToWatch, style: theme.textTheme.titleLarge)),
        AppMenuButton<_ReadyOption>(
          icon: const Icon(Icons.more_horiz),
          tooltip: t.common.options,
          adaptiveSheet: PlatformDetector.isMobile(context),
          anchorAlignment: AppMenuAnchorAlignment.end,
          entriesBuilder: (_) => [
            AppMenuItem(value: _ReadyOption.refresh, icon: Icons.refresh, label: t.common.refresh, enabled: !busy),
            AppMenuItem(
              value: _ReadyOption.cleared,
              icon: Icons.inventory_2_outlined,
              label: _cleared ? t.seerr.readyToWatch : t.seerr.showCleared,
            ),
          ],
          onSelected: (choice) async {
            switch (choice) {
              case _ReadyOption.refresh:
                await requests.refresh();
              case _ReadyOption.cleared:
                setState(() => _cleared = !_cleared);
            }
          },
        ),
      ],
    );
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4), child: toolbar),
            if (busy) const LinearProgressIndicator(),
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 640),
                  child: CustomScrollView(
                    slivers: [
                      if (ReadyToWatchNotifications.supported)
                        const SliverToBoxAdapter(child: _ReadyNotificationSwitch()),
                      if (rows.isNotEmpty || showCleared || _cleared)
                        SliverToBoxAdapter(
                          child: Wrap(alignment: WrapAlignment.end, children: [
                            if (showCleared || _cleared)
                              TextButton(onPressed: () => setState(() => _cleared = !_cleared), child: Text(_cleared ? t.seerr.readyToWatch : t.seerr.showCleared)),
                            if (rows.isNotEmpty)
                              TextButton.icon(
                                icon: Icon(_cleared ? Icons.unarchive_outlined : Icons.done_all),
                                label: Text(_cleared ? t.seerr.restoreCleared : t.seerr.clearReady),
                                onPressed: busy ? null : () => requests.clearReady(restore: _cleared),
                              ),
                          ]),
                        ),
                      if (widget.unavailable)
                        SliverToBoxAdapter(
                          child: Padding(padding: const EdgeInsets.all(16), child: Text(t.seerr.notInYourLibraries)),
                        ),
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                        sliver: SliverList.list(
                          children: [
                            if (requests.failed) Text(_seerrError(requests.loadError, t.seerr.requestHistoryFailed)),
                            if (rows.isEmpty && !busy && !requests.failed)
                              Text(t.seerr.noMyRequests, style: theme.textTheme.titleMedium),
                            if (rows.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: Text(_readyTitleCount(rows), style: theme.textTheme.labelLarge),
                              ),
                          ],
                        ),
                      ),
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        sliver: SliverList.builder(
                          itemCount: rows.length,
                          itemBuilder: (context, index) => _phoneCard(context, rows[index]),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

List<ReadyRequest> _readyRows(SeerrRequestsProvider requests, bool cleared) => [
  for (final entry in requests.entries)
    if (!requests.isArchived(entry))
      for (final target in entry.targets)
        if (requests.isReadyCleared(entry, target.key.season, target.key.episode) == cleared &&
            requests.canPlay(target.value))
          (entry: entry, season: target.key.season, episode: target.key.episode, target: target.value),
];

String _readyTitleCount(List<ReadyRequest> rows) =>
    t.discover.titleCount(n: rows.map((row) => row.entry).toSet().length);

String? _readySynopsis(ReadyRequest row) {
  final title = row.entry.title;
  final summary = row.episode == null ? title.overview ?? row.target.libraryTitle.summary : row.target.item.summary;
  return summary == null || summary.trim().isEmpty ? null : summary.trim();
}

bool _canUseReady(SeerrRequestsProvider requests, ReadyRequest row, bool cleared) =>
    requests.connected &&
    requests.entries.contains(row.entry) &&
    !requests.isArchived(row.entry) &&
    requests.isReadyCleared(row.entry, row.season, row.episode) == cleared &&
    requests.canPlay(row.target);

enum _ReadySlotOption { watched, toggleCleared }

class _ReadySlotActions extends StatefulWidget {
  const _ReadySlotActions({
    required this.requests,
    required this.row,
    required this.cleared,
    this.onChanged,
    this.watchFocus,
  });

  final SeerrRequestsProvider requests;
  final ReadyRequest row;
  final bool cleared;
  final VoidCallback? onChanged;
  final FocusNode? watchFocus;

  @override
  State<_ReadySlotActions> createState() => _ReadySlotActionsState();
}

class _ReadySlotActionsState extends State<_ReadySlotActions> {
  bool _marking = false;

  Future<void> _apply(_ReadySlotOption option) async {
    final requests = widget.requests;
    final row = widget.row;
    final cleared = widget.cleared;
    if (_marking || !_canUseReady(requests, row, cleared)) return;
    final connection = requests.connection;
    if (option == _ReadySlotOption.watched) {
      final item = row.season != null && row.episode == null ? row.entry.playableSeasons[row.season] : row.target.item;
      if (item == null) return;
      _marking = true;
      try {
        final outcome = await WatchActions.setWatched(context, item, watched: true, offline: false);
        if (outcome != WatchMarkOutcome.marked) throw StateError('Watch state was not updated');
      } catch (_) {
        if (mounted && identical(connection, requests.connection)) {
          await showErrorDialog(context, t.seerr.requestChangeFailed);
        }
        return;
      } finally {
        _marking = false;
      }
    }
    if (!identical(connection, requests.connection)) return;
    if (mounted) widget.onChanged?.call();
    await requests.setReadyCleared(row, cleared: !cleared);
  }

  @override
  Widget build(BuildContext context) {
    final row = widget.row;
    final canMark =
        !widget.cleared &&
        (row.season == null || row.episode != null || row.entry.playableSeasons.containsKey(row.season));
    final label = widget.cleared ? t.seerr.restoreRequest : t.common.clear;
    final icon = widget.cleared ? Icons.unarchive_outlined : Icons.remove_circle_outline;
    if (widget.onChanged != null) {
      return Wrap(
        alignment: WrapAlignment.spaceBetween,
        spacing: 12,
        runSpacing: 4,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              _TvReadyButton(
                node: widget.watchFocus,
                label: t.seerr.watchNow,
                icon: Icons.play_arrow_rounded,
                primary: true,
                onPressed: () {
                  if (_canUseReady(widget.requests, row, widget.cleared)) {
                    unawaited(_watch(context, widget.requests, row.target));
                  }
                },
              ),
              _TvReadyButton(
                label: t.mediaMenu.viewDetails,
                icon: Icons.info_outline,
                outlined: true,
                onPressed: () {
                  if (_canUseReady(widget.requests, row, widget.cleared)) {
                    unawaited(navigateToMediaItemDetails(context, row.target.libraryTitle));
                  }
                },
              ),
            ],
          ),
          Wrap(
            spacing: 6,
            runSpacing: 4,
            children: [
              if (canMark)
                _TvReadyButton(
                  label: t.mediaMenu.markAsWatched,
                  icon: Icons.check_circle_outline,
                  onPressed: () => unawaited(_apply(_ReadySlotOption.watched)),
                ),
              _TvReadyButton(
                label: label,
                icon: icon,
                onPressed: () => unawaited(_apply(_ReadySlotOption.toggleCleared)),
              ),
            ],
          ),
        ],
      );
    }
    return AppMenuButton<_ReadySlotOption>(
      tooltip: t.common.options,
      icon: const Icon(Icons.more_vert),
      anchorAlignment: AppMenuAnchorAlignment.end,
      adaptiveSheet: PlatformDetector.isMobile(context),
      entriesBuilder: (_) => [
        if (canMark)
          AppMenuItem(
            value: _ReadySlotOption.watched,
            icon: Icons.check_circle_outline,
            label: t.mediaMenu.markAsWatched,
          ),
        AppMenuItem(value: _ReadySlotOption.toggleCleared, icon: icon, label: label),
      ],
      onSelected: (option) => unawaited(_apply(option)),
    );
  }
}

class _RequestPoster extends StatelessWidget {
  const _RequestPoster({required this.title, required this.width, this.libraryTitle});

  final CatalogItem title;
  final MediaItem? libraryTitle;
  final double width;

  @override
  Widget build(BuildContext context) {
    final catalogPoster = title.posterUrl == null
        ? null
        : title.posterFor((width * MediaQuery.devicePixelRatioOf(context)).ceil());
    return ClipRRect(
      borderRadius: BorderRadius.circular(5),
      child: OptimizedMediaImage(
        width: width,
        height: width * 1.5,
        client: catalogPoster == null
            ? context.tryGetMediaClientForServer(serverIdOrNull(libraryTitle?.serverId))
            : null,
        imagePath: catalogPoster ?? libraryTitle?.thumbPath,
        imageType: ImageType.poster,
        fit: BoxFit.cover,
        fallbackIcon: Icons.movie_outlined,
      ),
    );
  }
}

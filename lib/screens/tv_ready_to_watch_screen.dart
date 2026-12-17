part of 'seerr_requests_screen.dart';

class _TvReadyToWatchScreen extends StatefulWidget {
  const _TvReadyToWatchScreen({super.key, required this.requests, required this.fromBell});

  final SeerrRequestsProvider requests;
  final bool fromBell;

  @override
  State<_TvReadyToWatchScreen> createState() => _TvReadyToWatchScreenState();
}

class _TvReadyToWatchScreenState extends State<_TvReadyToWatchScreen> {
  final _clearedFocus = FocusNode(debugLabel: 'Ready to watch: Show cleared');
  final _refreshFocus = FocusNode(debugLabel: 'Ready to watch: Refresh');
  final _cards = <String, GlobalKey<_TvReadyCardState>>{};
  bool _cleared = false;
  bool _initialFocus = false;

  @override
  void dispose() {
    _clearedFocus.dispose();
    _refreshFocus.dispose();
    super.dispose();
  }

  void _focusCard(String? id, {bool down = true}) {
    final card = _cards[id]?.currentState;
    if (card == null) {
      (widget.fromBell ? _refreshFocus : _clearedFocus).requestFocus();
      return;
    }
    card._watchFocus.requestFocus();
    unawaited(
      Scrollable.ensureVisible(
        card.context,
        alignmentPolicy: down
            ? ScrollPositionAlignmentPolicy.keepVisibleAtEnd
            : ScrollPositionAlignmentPolicy.keepVisibleAtStart,
        duration: FocusTheme.getAnimationDuration(context),
        curve: Curves.easeOutCubic,
      ),
    );
  }

  void _focusAfterChange(ReadyRequest row) {
    final rows = _readyRows(widget.requests, _cleared);
    final key = row.entry.key(row.season, row.episode);
    final index = rows.indexWhere((candidate) => candidate.entry.key(candidate.season, candidate.episode) == key);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || ModalRoute.of(context)?.isCurrent != true) return;
      final remaining = _readyRows(widget.requests, _cleared);
      if (remaining.isEmpty || index < 0) {
        _clearedFocus.requestFocus();
        return;
      }
      final next = remaining[index.clamp(0, remaining.length - 1)];
      _focusCard(next.entry.key(next.season, next.episode), down: index < remaining.length);
    });
  }

  @override
  Widget build(BuildContext context) {
    final requests = widget.requests;
    final rows = _readyRows(requests, _cleared);
    final ids = [for (final row in rows) row.entry.key(row.season, row.episode)];
    _cards.removeWhere((key, _) => !ids.contains(key));
    final indices = {
      for (final (index, id) in ids.indexed) _cards.putIfAbsent(id, GlobalKey<_TvReadyCardState>.new): index,
    };
    final busy = requests.loading || requests.updating;
    if (widget.fromBell && rows.isEmpty && !busy && ModalRoute.isCurrentOf(context) == true) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && ModalRoute.isCurrentOf(context) == true && widget.requests.ready.isEmpty) {
          Navigator.of(context).pop();
        }
      });
    }
    if (!_initialFocus && (rows.isNotEmpty || !busy)) {
      _initialFocus = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || ModalRoute.of(context)?.isCurrent != true) return;
        _focusCard(ids.firstOrNull);
      });
    }

    return Focus(
      canRequestFocus: false,
      onKeyEvent: (_, event) => handleBackKeyNavigation(context, event),
      child: Scaffold(
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final inset = (constraints.maxWidth * .05).clamp(20.0, 60.0);
              return Column(
                children: [
                  Padding(
                    padding: EdgeInsets.fromLTRB(inset, 34, inset, 0),
                    child: _TvRequestsHeader(
                      title: _cleared ? t.seerr.showCleared : t.seerr.readyToWatch,
                      subtitle: _readyTitleCount(rows),
                      onDown: ids.isEmpty ? null : () => _focusCard(ids.first),
                      actions: [
                        _TvReadyButton(
                          node: _refreshFocus,
                          label: requests.failed ? t.common.retry : t.common.refresh,
                          icon: Icons.refresh,
                          onDown: ids.isEmpty ? null : () => _focusCard(ids.first),
                          onPressed: busy ? null : () => unawaited(requests.refresh()),
                        ),
                        if (!widget.fromBell)
                          _TvReadyButton(
                            node: _clearedFocus,
                            label: _cleared ? t.seerr.readyToWatch : t.seerr.showCleared,
                            icon: Icons.inventory_2_outlined,
                            onDown: ids.isEmpty ? null : () => _focusCard(ids.first),
                            onPressed: () => setState(() => _cleared = !_cleared),
                          ),
                        if (rows.isNotEmpty)
                          _TvReadyButton(
                            label: _cleared ? t.seerr.restoreCleared : t.seerr.clearReady,
                            icon: _cleared ? Icons.unarchive_outlined : Icons.done_all,
                            onDown: () => _focusCard(ids.first),
                            onPressed: busy
                                ? null
                                : () {
                                    (widget.fromBell ? _refreshFocus : _clearedFocus).requestFocus();
                                    unawaited(requests.clearReady(restore: _cleared));
                                  },
                          ),
                      ],
                    ),
                  ),
                  if (busy) const LinearProgressIndicator(),
                  if (requests.failed || (rows.isEmpty && !busy))
                    Padding(
                      padding: EdgeInsets.fromLTRB(inset, 14, inset, 0),
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Text(
                          requests.failed
                              ? _seerrError(requests.loadError, t.seerr.requestHistoryFailed)
                              : t.seerr.noMyRequests,
                        ),
                      ),
                    ),
                  Expanded(
                    child: ListView.builder(
                      padding: EdgeInsets.fromLTRB(inset, 13, inset, 34),
                      scrollCacheExtent: const ScrollCacheExtent.pixels(400),
                      itemCount: rows.length,
                      findChildIndexCallback: (key) => indices[key],
                      itemBuilder: (context, index) {
                        final row = rows[index];
                        return _TvReadyCard(
                          key: _cards[ids[index]],
                          requests: requests,
                          row: row,
                          cleared: _cleared,
                          onChanged: () => _focusAfterChange(row),
                          onUp: () => _focusCard(index == 0 ? null : ids[index - 1], down: false),
                          onDown: () {
                            if (index + 1 < ids.length) _focusCard(ids[index + 1]);
                          },
                        );
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _TvRequestsHeader extends StatelessWidget {
  const _TvRequestsHeader({required this.title, required this.subtitle, required this.actions, this.onDown});

  final String title;
  final String subtitle;
  final List<Widget> actions;
  final VoidCallback? onDown;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 16,
          runSpacing: 8,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _TvReadyButton(
                  label: t.common.back,
                  icon: Directionality.of(context) == TextDirection.ltr ? Icons.arrow_back : Icons.arrow_forward,
                  iconOnly: true,
                  outlined: true,
                  onDown: onDown,
                  onPressed: () => Navigator.maybePop(context),
                ),
                const SizedBox(width: 14),
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700, letterSpacing: -.5),
                      ),
                      const SizedBox(height: 3),
                      Text(subtitle, style: TextStyle(fontSize: 13, color: theme.colorScheme.onSurfaceVariant)),
                    ],
                  ),
                ),
              ],
            ),
            Wrap(spacing: 6, runSpacing: 4, children: actions),
          ],
        ),
        const SizedBox(height: 14),
        const Divider(height: 1),
      ],
    );
  }
}

class _TvReadyCard extends StatefulWidget {
  const _TvReadyCard({
    super.key,
    required this.requests,
    required this.row,
    required this.cleared,
    required this.onChanged,
    required this.onUp,
    required this.onDown,
  });

  final SeerrRequestsProvider requests;
  final ReadyRequest row;
  final bool cleared;
  final VoidCallback onChanged;
  final VoidCallback onUp;
  final VoidCallback onDown;

  @override
  State<_TvReadyCard> createState() => _TvReadyCardState();
}

class _TvReadyCardState extends State<_TvReadyCard> {
  final _watchFocus = FocusNode(debugLabel: 'Ready to watch: Watch now');

  @override
  void dispose() {
    _watchFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final row = widget.row;
    final title = row.entry.title;
    final libraryTitle = row.target.libraryTitle;
    final directors = [
      ...?row.target.item.directors,
      for (final credit in title.credits ?? const <CatalogCredit>[])
        if (credit.role == CatalogCreditRole.director) credit.name,
    ].where((name) => name.trim().isNotEmpty).toSet().take(2).join(', ');
    final duration = row.season != null && row.episode == null ? null : row.target.item.durationMs;
    final genres = title.genres?.isNotEmpty == true ? title.genres : libraryTitle.genres;
    final metadata = [
      if ((title.year ?? libraryTitle.year) case final year?) '$year',
      if (row.season case final season?) _requestSlotLabel(season, row.episode),
      if (duration != null && duration > 0) formatDurationTextual(duration),
      if (row.entry.request.is4k == true) '4K',
      if (genres?.take(2).join(' / ') case final String genre when genre.isNotEmpty) genre,
      if (directors.isNotEmpty) '${t.discover.director}: $directors',
    ];
    return _TvRequestCard(
      key: ValueKey(row.entry.key(row.season, row.episode)),
      poster: _RequestPoster(title: title, libraryTitle: libraryTitle, width: 98),
      title: title.title.isEmpty ? libraryTitle.displayTitle : title.title,
      metadata: metadata.join(' · '),
      synopsis: _readySynopsis(row),
      actions: Focus(
        canRequestFocus: false,
        onKeyEvent: (_, event) {
          if (event is KeyUpEvent) return KeyEventResult.ignored;
          switch (event.logicalKey) {
            case LogicalKeyboardKey.arrowUp:
              widget.onUp();
            case LogicalKeyboardKey.arrowDown:
              widget.onDown();
            default:
              return KeyEventResult.ignored;
          }
          return KeyEventResult.handled;
        },
        child: _ReadySlotActions(
          requests: widget.requests,
          row: row,
          cleared: widget.cleared,
          watchFocus: _watchFocus,
          onChanged: widget.onChanged,
        ),
      ),
    );
  }
}

class _TvRequestCard extends StatelessWidget {
  const _TvRequestCard({
    super.key,
    required this.poster,
    required this.title,
    required this.metadata,
    required this.synopsis,
    required this.actions,
    this.status,
    this.slots = const [],
  });

  final Widget poster;
  final String title;
  final String metadata;
  final String? synopsis;
  final Widget actions;
  final Widget? status;
  final List<Widget> slots;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Color.alphaBlend(colors.onSurface.withValues(alpha: .035), theme.scaffoldBackgroundColor),
          border: Border.all(color: colors.outlineVariant),
          borderRadius: BorderRadius.circular(9),
        ),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(12, 12, 14, 12),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                poster,
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontSize: 23,
                          height: 1.12,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -.4,
                        ),
                      ),
                      if (status != null || metadata.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 5),
                          child: Wrap(
                            spacing: 12,
                            runSpacing: 4,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              ?status,
                              if (metadata.isNotEmpty)
                                Text(
                                  metadata,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(fontSize: 13, color: colors.onSurfaceVariant),
                                ),
                            ],
                          ),
                        ),
                      if (synopsis != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 7),
                          child: Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 545),
                              child: Text(
                                synopsis!,
                                style: theme.textTheme.bodyMedium?.copyWith(fontSize: 14, height: 1.35),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ),
                      const SizedBox(height: 8),
                      const Spacer(),
                      actions,
                      if (slots.isNotEmpty) ...[const Divider(height: 16), ...slots],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TvReadyButton extends StatelessWidget {
  const _TvReadyButton({
    required this.label,
    required this.icon,
    required this.onPressed,
    this.node,
    this.primary = false,
    this.outlined = false,
    this.iconOnly = false,
    this.onDown,
    this.onUp,
    this.autoScroll = false,
    this.autofocus = false,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onPressed;
  final FocusNode? node;
  final bool primary;
  final bool outlined;
  final bool iconOnly;
  final VoidCallback? onDown;
  final VoidCallback? onUp;
  final bool autoScroll;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return FocusableWrapper(
      focusNode: node,
      canRequestFocus: onPressed != null,
      descendantsAreFocusable: false,
      autoScroll: autoScroll,
      useComfortableZone: autoScroll,
      autofocus: autofocus,
      disableScale: true,
      delegateFocusBorder: true,
      onNavigateDown: onDown,
      onNavigateUp: onUp,
      onSelect: onPressed,
      child: Builder(
        builder: (context) {
          final focused = CardFocusScope.maybeOf(context) == true;
          final accent = colors.primary;
          final foreground = switch ((onPressed != null, primary, focused)) {
            (false, _, _) => colors.onSurfaceVariant,
            (true, true, true) => colors.onPrimary,
            (true, true, false) => accent,
            _ => colors.onSurface,
          };
          final stroke = focused ? (primary ? colors.onSurface : accent) : Colors.transparent;
          final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(6));
          return DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(7),
              border: Border.all(color: stroke, width: 2, strokeAlign: BorderSide.strokeAlignOutside),
            ),
            child: TextButton(
              onPressed: onPressed,
              style: TextButton.styleFrom(
                minimumSize: const Size(32, 32),
                padding: EdgeInsets.symmetric(horizontal: iconOnly ? 8 : 10, vertical: 6),
                visualDensity: VisualDensity.standard,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                shape: shape,
                side: BorderSide(
                  color: outlined
                      ? colors.outlineVariant
                      : primary && !focused
                      ? accent.withValues(alpha: .45)
                      : Colors.transparent,
                ),
                foregroundColor: foreground,
                backgroundColor: primary && focused
                    ? accent
                    : primary || focused
                    ? accent.withValues(alpha: .09)
                    : Colors.transparent,
                textStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              ),
              child: iconOnly
                  ? Tooltip(message: label, child: Icon(icon, size: 15))
                  : Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(icon, size: 14),
                        const SizedBox(width: 6),
                        Flexible(child: Text(label)),
                      ],
                    ),
            ),
          );
        },
      ),
    );
  }
}

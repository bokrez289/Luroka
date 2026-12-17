part of 'seerr_requests_screen.dart';

({bool hasReady, int unread}) tvReadyNoticeSummary(BuildContext context) {
  final hidden = context.watch<HiddenLibrariesProvider>();
  final online = context.select<MultiServerProvider, Set<String>>((servers) => servers.onlineServerIds.toSet());
  final requests = context.select<SeerrRequestsProvider?, ({bool hasReady, int unread})>(
    (requests) => (hasReady: requests?.ready.isNotEmpty ?? false, unread: requests?.unopenedCount ?? 0),
  );
  final favorites = context.select<TvFavoriteReadyNotices?, int>(
    (notices) =>
        notices?.value
            .where((row) => row.copies.any((copy) => online.contains(copy.serverId) && hidden.allowsItem(copy)))
            .length ??
        0,
  );
  return (hasReady: requests.hasReady || favorites > 0, unread: requests.unread + favorites);
}

Future<void> openTvReadyNotices(BuildContext context) async {
  final profile = context.read<ActiveProfileProvider>();
  final owner = profile.activeId;
  final hidden = context.read<HiddenLibrariesProvider>();
  final servers = context.read<MultiServerProvider>();
  final favorites = context.read<TvFavoriteReadyNotices?>();
  final requests = context.read<SeerrRequestsProvider?>();
  final connection = requests?.connection;

  bool current() =>
      context.mounted &&
      owner != null &&
      profile.activeId == owner &&
      !profile.isBinding &&
      !KidsProfileService.instance.isKids(owner) &&
      VideoPlayerScreenState.activeGlobalKey == null;
  bool canUse(MediaItem item) =>
      current() && hidden.allowsItem(item) && servers.onlineServerIds.contains(item.serverId);
  ReadyRequest? liveRequest(ReadyRequest row) {
    if (!current() || requests == null || !identical(connection, requests.connection)) return null;
    final key = row.entry.key(row.season, row.episode);
    return requests.ready.where((row) => row.entry.key(row.season, row.episode) == key).firstOrNull;
  }

  if (!current()) return;

  final favoriteRows =
      favorites?.value.where((row) => row.copies.any(canUse)).toList(growable: false) ?? const <FavoriteReadyNotice>[];
  final requestRows = requests?.unopened.toList(growable: false) ?? const <ReadyRequest>[];
  final notices = [
    for (final row in requestRows)
      _TvReadyNotice(
        title: row.entry.title,
        artwork: row.target.libraryTitle,
        line: t.seerr.requestIsReady(
          title: row.season == null
              ? row.target.libraryTitle.displayTitle
              : _requestSlotLabel(row.season!, row.episode),
        ),
        resolve: () => liveRequest(row)?.target.libraryTitle,
      ),
    for (final row in favoriteRows)
      _TvReadyNotice(
        title: row.title,
        artwork: row.copies.firstWhere(canUse),
        line: row.state.pendingAvailable
            ? t.favoriteAvailability.available
            : t.favoriteAvailability.newEpisodes(count: row.state.pendingEpisodes),
        resolve: () => row.copies.where(canUse).firstOrNull,
      ),
  ];

  if (notices.isEmpty) {
    if (requests?.ready.isNotEmpty == true) {
      await Navigator.of(
        context,
      ).push(MaterialPageRoute<void>(builder: (_) => const SeerrRequestsScreen._fromTvBell()));
    }
    return;
  }

  // Opening the inbox acknowledges that snapshot; alerts arriving while it is open stay unread.
  final acknowledgements = Future.wait([
    if (favoriteRows.isNotEmpty) favorites!.markOpened(favoriteRows),
    if (requestRows.isNotEmpty)
      requests!.markReady(opened: true, keys: requestRows.map((row) => row.entry.key(row.season, row.episode))),
  ]);
  int? unavailable;
  await showScopedDialog<void>(
    context: context,
    builder: (context) => StatefulBuilder(
      builder: (context, setState) => AlertDialog(
        title: Text(t.seerr.readyToWatch),
        content: SizedBox(
          width: 510,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: notices.length,
            itemBuilder: (_, index) {
              final notice = notices[index];
              return FocusableListTile(
                autofocus: index == 0,
                leading: _RequestPoster(title: notice.title, libraryTitle: notice.artwork, width: 30),
                title: Text(notice.displayTitle, maxLines: 2, overflow: TextOverflow.ellipsis),
                subtitle: Text(
                  unavailable == index ? t.seerr.notInYourLibraries : notice.line,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () {
                  if (!current() || ModalRoute.isCurrentOf(context) != true) return;
                  final item = notice.resolve();
                  if (item == null || !canUse(item)) {
                    setState(() => unavailable = index);
                    return;
                  }
                  unawaited(navigateToMediaItemDetails(context, item));
                },
              );
            },
          ),
        ),
        actions: [DialogActionButton(label: t.common.close, onPressed: () => Navigator.pop(context))],
      ),
    ),
  );
  await acknowledgements;
}

class _TvReadyNotice {
  const _TvReadyNotice({required this.title, required this.artwork, required this.line, required this.resolve});

  final CatalogItem title;
  final MediaItem artwork;
  final String line;
  final MediaItem? Function() resolve;

  String get displayTitle => title.title.isEmpty ? artwork.displayTitle : title.title;
}

class TvReadyNoticeIcon extends StatefulWidget {
  const TvReadyNoticeIcon({super.key, required this.count, required this.visible});

  final int count;
  final bool visible;

  @override
  State<TvReadyNoticeIcon> createState() => _TvReadyNoticeIconState();
}

class _TvReadyNoticeIconState extends State<TvReadyNoticeIcon> with SingleTickerProviderStateMixin {
  late final _pulse = AnimationController(vsync: this, duration: const Duration(milliseconds: 720));
  static final _scale = TweenSequence([
    TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.17).chain(CurveTween(curve: Curves.easeOut)), weight: 40),
    TweenSequenceItem(tween: Tween(begin: 1.17, end: 1.0).chain(CurveTween(curve: Curves.easeInOut)), weight: 60),
  ]);
  bool _pending = false;

  @override
  void initState() {
    super.initState();
    _pending = widget.count > 0;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _animateIfVisible();
  }

  @override
  void didUpdateWidget(TvReadyNoticeIcon oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.count > oldWidget.count) _pending = true;
    if (widget.count == 0) _pending = false;
    _animateIfVisible();
  }

  void _animateIfVisible() {
    if (!widget.visible) return;
    if (MediaQuery.disableAnimationsOf(context) || DevicePerformance.isReduced) {
      _pending = false;
      _pulse.stop();
    } else if (_pending) {
      _pending = false;
      _pulse.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final count = widget.count;
    return ScaleTransition(
      scale: MediaQuery.disableAnimationsOf(context) || DevicePerformance.isReduced
          ? const AlwaysStoppedAnimation(1.0)
          : _pulse.drive(_scale),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Badge(
          isLabelVisible: count > 0,
          label: Text(count > 99 ? '99+' : '$count'),
          backgroundColor: colors.primary,
          textColor: colors.onPrimary,
          child: Icon(Icons.notifications_none_rounded, color: count > 0 ? colors.primary : colors.onSurface),
        ),
      ),
    );
  }
}

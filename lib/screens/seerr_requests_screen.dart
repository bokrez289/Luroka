import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show ScrollCacheExtent;
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../focus/card_focus_scope.dart';
import '../focus/focus_theme.dart';
import '../focus/focusable_wrapper.dart';
import '../focus/input_mode_tracker.dart';
import '../focus/key_event_utils.dart';
import '../i18n/strings.g.dart';
import '../media/ids.dart';
import '../media/media_item.dart';
import '../media/media_rating.dart';
import '../models/catalog/catalog_item.dart';
import '../models/catalog/catalog_metadata.dart';
import '../profiles/active_profile_provider.dart';
import '../providers/catalog_sources_provider.dart';
import '../providers/hidden_libraries_provider.dart';
import '../providers/multi_server_provider.dart';
import '../providers/seerr_requests_provider.dart';
import '../services/device_performance.dart';
import '../services/kids_profile_service.dart';
import '../services/ready_to_watch_notifications.dart';
import '../services/seerr/seerr_client.dart';
import '../services/seerr/seerr_exceptions.dart';
import '../services/storage_service.dart';
import '../services/watch_actions.dart';
import '../utils/catalog_navigation_helper.dart';
import '../utils/dialogs.dart';
import '../utils/error_dialog.dart';
import '../utils/formatters.dart';
import '../utils/media_image_helper.dart';
import '../utils/media_navigation_helper.dart';
import '../utils/platform_detector.dart';
import '../utils/provider_extensions.dart';
import '../utils/video_player_navigation.dart';
import '../widgets/focusable_list_tile.dart';
import '../widgets/favorite_availability_monitor.dart';
import '../widgets/dialog_action_button.dart';
import '../widgets/focused_scroll_scaffold.dart';
import '../widgets/optimized_media_image.dart';
import '../widgets/media_rating_badge.dart';
import '../widgets/app_menu.dart';
import 'catalog_item_detail_screen.dart';
import 'favorites_screen.dart';
import 'video_player_screen.dart';

part 'ready_to_watch_screen.dart';
part 'tv_ready_to_watch_screen.dart';
part 'tv_ready_notices.dart';

String _seerrError(Object? error, String fallback) => switch (error) {
  TimeoutException() ||
  http.ClientException() ||
  SeerrApiException(statusCode: 502 || 503 || 504) => t.seerr.cantReachSeerr,
  SeerrPermissionException(:final display) || SeerrProxyException(:final display) => display,
  SeerrApiException(statusCode: 401 || 403) => t.seerr.permissionDenied,
  SeerrApiException(statusCode: 202) => t.seerr.nothingToRequest,
  SeerrApiException(statusCode: 404 || 409) => t.seerr.requestChanged,
  _ => fallback,
};

Future<void> _openInSeerr(BuildContext context, Uri page) async {
  try {
    if (await launchUrl(page, mode: LaunchMode.externalApplication)) return;
  } catch (_) {}
  if (!context.mounted) return;
  final copy = await showConfirmDialog(
    context,
    title: t.seerr.openInSeerr,
    message: page.toString(),
    confirmText: t.seerr.copySeerrLink,
  );
  if (copy && context.mounted) await Clipboard.setData(ClipboardData(text: page.toString()));
}

void openSeerrRequests(BuildContext context, {bool readyOnly = false, bool unavailable = false}) {
  final requests = context.read<SeerrRequestsProvider?>();
  if (requests?.connected != true) return;
  final keys = requests!.ready.map((row) => row.entry.key(row.season, row.episode)).toList();
  unawaited(requests.markReady(opened: true, keys: keys));
  unawaited(
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SeerrRequestsScreen(readyOnly: readyOnly, unavailable: unavailable),
      ),
    ),
  );
  unawaited(requests.refresh());
}

Future<void> _watch(BuildContext context, SeerrRequestsProvider requests, RequestPlayback target) async {
  if (!context.mounted || !requests.canPlay(target)) return;
  final connection = requests.connection;
  await navigateToVideoPlayer(
    context,
    metadata: target.item,
    selectedMediaIndex: target.versionIndex,
    selectedMediaSourceId: target.versionId,
    strictMediaSelection: target.versionId?.isNotEmpty == true,
    isLaunchCurrent: () => context.mounted && identical(connection, requests.connection) && requests.canPlay(target),
  );
}

class SeerrRequestsScreen extends StatefulWidget {
  const SeerrRequestsScreen({super.key, this.readyOnly = false, this.unavailable = false}) : _fromBell = false;
  const SeerrRequestsScreen._fromTvBell() : readyOnly = true, unavailable = false, _fromBell = true;

  final bool readyOnly;
  final bool unavailable;
  final bool _fromBell;

  @override
  State<SeerrRequestsScreen> createState() => _SeerrRequestsScreenState();
}

class _SeerrRequestsScreenState extends State<SeerrRequestsScreen> {
  bool _showArchived = false;
  final _refreshFocus = FocusNode(debugLabel: 'SeerrRequests:Refresh');

  @override
  void dispose() {
    _refreshFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final requests = context.watch<SeerrRequestsProvider?>();
    if (requests == null || !requests.connected) {
      return const FocusedScrollScaffold(title: SizedBox.shrink(), slivers: []);
    }
    final isTv = PlatformDetector.isTV();
    if (widget.readyOnly) {
      final key = ObjectKey(requests.connection);
      return isTv
          ? _TvReadyToWatchScreen(key: key, requests: requests, fromBell: widget._fromBell)
          : _ReadyToWatchScreen(key: key, requests: requests, unavailable: widget.unavailable);
    }
    final rows = [
      for (final entry in requests.entries)
        if (requests.isArchived(entry) == _showArchived) entry,
    ];
    final webPage = !isTv && requests.failed ? requests.webPage(null) : null;
    final busy = requests.loading || requests.updating;
    final theme = Theme.of(context);
    final heading = _showArchived ? t.seerr.showArchived : t.seerr.myRequests;
    final titleCount = t.discover.titleCount(n: rows.map((entry) => entry.title.entryIdentityKey).toSet().length);
    final archiveLabel = _showArchived ? t.seerr.myRequests : t.seerr.showArchived;
    final refreshLabel = requests.failed ? t.common.retry : t.common.refresh;
    final showReady =
        ReadyToWatchNotifications.supported ||
        requests.entries.any((entry) => entry.targets.any((row) => requests.canPlay(row.value)));
    final showArchive = !_showArchived && rows.any(requests.canArchive);
    void toggleArchive() => setState(() => _showArchived = !_showArchived);
    void openReady() => openSeerrRequests(context, readyOnly: true);
    void refresh() {
      final storage = context.read<StorageService?>();
      if (storage != null) storage.availabilityRefresh.value++;
      unawaited(requests.refresh());
    }
    Future<void> archiveCompleted() async {
      final connection = requests.connection;
      final agreed = await showConfirmDialog(
        context,
        title: t.seerr.archiveCompleted,
        message: t.seerr.archiveCompletedConfirm,
        confirmText: t.seerr.archiveCompleted,
      );
      if (!mounted ||
          !agreed ||
          connection == null ||
          !identical(connection, requests.connection) ||
          requests.loading ||
          requests.updating) {
        return;
      }
      if (isTv) _refreshFocus.requestFocus();
      await requests.archiveCompleted();
    }

    final header = isTv
        ? _TvRequestsHeader(
            title: heading,
            subtitle: titleCount,
            actions: [
              if (showReady)
                _TvReadyButton(label: t.seerr.readyToWatch, icon: Icons.play_circle_outline, onPressed: openReady),
              _TvReadyButton(
                node: _refreshFocus,
                label: refreshLabel,
                icon: Icons.refresh,
                onPressed: busy ? null : refresh,
              ),
              _TvReadyButton(
                label: archiveLabel,
                icon: Icons.inventory_2_outlined,
                autofocus: rows.isEmpty && !busy,
                onPressed: toggleArchive,
              ),
              if (showArchive)
                _TvReadyButton(
                  label: t.seerr.archiveCompleted,
                  icon: Icons.archive_outlined,
                  onPressed: busy ? null : () => unawaited(archiveCompleted()),
                ),
            ],
          )
        : Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            child: Row(
              children: [
                const BackButton(),
                const SizedBox(width: 6),
                Expanded(child: Text(heading, style: theme.textTheme.titleLarge)),
                AppMenuButton<VoidCallback>(
                  icon: const Icon(Icons.more_horiz),
                  tooltip: t.common.options,
                  adaptiveSheet: PlatformDetector.isMobile(context),
                  anchorAlignment: AppMenuAnchorAlignment.end,
                  entriesBuilder: (_) => [
                    AppMenuItem(value: refresh, label: refreshLabel, icon: Icons.refresh, enabled: !busy),
                    AppMenuItem(value: toggleArchive, label: archiveLabel, icon: Icons.inventory_2_outlined),
                    if (showArchive)
                      AppMenuItem(
                        value: () => unawaited(archiveCompleted()),
                        label: t.seerr.archiveCompleted,
                        icon: Icons.archive_outlined,
                        enabled: !busy,
                      ),
                  ],
                  onSelected: (action) => action(),
                ),
              ],
            ),
          );
    return Focus(
      canRequestFocus: false,
      onKeyEvent: (_, event) => handleBackKeyNavigation(context, event),
      child: Scaffold(
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final inset = isTv ? (constraints.maxWidth * .05).clamp(20.0, 60.0) : 16.0;
              return Column(
                children: [
                  if (isTv) Padding(padding: EdgeInsets.fromLTRB(inset, 34, inset, 0), child: header) else header,
                  if (busy) const LinearProgressIndicator(),
                  Expanded(
                    child: Center(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: isTv ? double.infinity : 640),
                        child: CustomScrollView(
                          slivers: [
                            SliverPadding(
                              padding: EdgeInsets.fromLTRB(inset, 13, inset, 0),
                              sliver: SliverList.list(
                                children: [
                                  if (!isTv && (rows.isNotEmpty || showReady))
                                    Wrap(
                                      alignment: WrapAlignment.spaceBetween,
                                      crossAxisAlignment: WrapCrossAlignment.center,
                                      spacing: 8,
                                      children: [
                                        Text(titleCount, style: theme.textTheme.labelLarge),
                                        if (showReady)
                                          TextButton.icon(
                                            onPressed: openReady,
                                            icon: const Icon(Icons.play_circle_outline),
                                            label: Text(t.seerr.readyToWatch),
                                          ),
                                      ],
                                    ),
                                  if (requests.failed || (!busy && rows.isEmpty))
                                    Text(
                                      requests.failed
                                          ? _seerrError(requests.loadError, t.seerr.requestHistoryFailed)
                                          : t.seerr.noMyRequests,
                                    ),
                                  if (webPage != null)
                                    TextButton.icon(
                                      icon: const Icon(Icons.open_in_new),
                                      label: Text(t.seerr.openInSeerr),
                                      onPressed: () {
                                        if (requests.webPage(null) == webPage) {
                                          unawaited(_openInSeerr(context, webPage));
                                        }
                                      },
                                    ),
                                ],
                              ),
                            ),
                            SliverPadding(
                              padding: EdgeInsets.fromLTRB(inset, 0, inset, 22),
                              sliver: SliverList.builder(
                                itemCount: rows.length,
                                itemBuilder: (context, index) {
                                  final entry = rows[index];
                                  return _RequestTile(
                                    key: ValueKey(entry.request.id),
                                    entry: entry,
                                    requests: requests,
                                    showCleared: _showArchived,
                                    autofocus: isTv && index == 0,
                                    onArchive: () {
                                      if (requests.loading || requests.updating) return;
                                      if (isTv) _refreshFocus.requestFocus();
                                      unawaited(requests.setArchived(entry, !_showArchived));
                                    },
                                  );
                                },
                              ),
                            ),
                            if (context.read<StorageService?>() case final StorageService storage when !_showArchived)
                              SliverPadding(
                                padding: EdgeInsets.fromLTRB(inset, 0, inset, 30),
                                sliver: ValueListenableBuilder(
                                  valueListenable: storage.catalogFavoritesChanges,
                                  builder: (context, _, _) {
                                    final profile = requests.profileId;
                                    bool current() => profile != null && storage.getActiveProfileId() == profile &&
                                        !KidsProfileService.instance.isKids(profile) && requests.connected;
                                    if (profile == null || !current()) return const SliverToBoxAdapter();
                                    final watches = storage.availabilityWatches(profile);
                                    return SliverList.list(children: [
                                      if (watches.isNotEmpty)
                                        Text(t.seerr.watchingAvailability, style: theme.textTheme.titleLarge),
                                      for (final item in watches)
                                        FocusableListTile(
                                          key: ValueKey(item.identityKey),
                                          leading: const Icon(Icons.notifications_active),
                                          title: Text(item.title),
                                          subtitle: Text(t.seerr.stopWatching),
                                          onTap: () async {
                                            if (!current()) return;
                                            final confirmed = await showConfirmDialog(context,
                                              title: t.seerr.stopWatching, message: item.title,
                                              confirmText: t.seerr.stopWatching);
                                            if (!context.mounted || !confirmed || !current()) return;
                                            if (isTv) _refreshFocus.requestFocus();
                                            try {
                                              await storage.setAvailabilityWatch(profile, item, false);
                                            } catch (_) {
                                              if (context.mounted) await showErrorDialog(context, t.seerr.watchFailed);
                                            }
                                          },
                                        ),
                                    ]);
                                  },
                                ),
                              ),
                          ],
                        ),
                      ),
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

class _RequestTile extends StatefulWidget {
  const _RequestTile({
    super.key,
    required this.entry,
    required this.requests,
    required this.showCleared,
    required this.onArchive,
    required this.autofocus,
  });

  final SeerrRequestEntry entry;
  final SeerrRequestsProvider requests;
  final bool showCleared;
  final VoidCallback onArchive;
  final bool autofocus;

  @override
  State<_RequestTile> createState() => _RequestTileState();
}

class _RequestTileState extends State<_RequestTile> {
  final _detailsFocus = FocusNode(debugLabel: 'My Requests: View details');
  final _firstSlotFocus = FocusNode(debugLabel: 'My Requests: First playable slot');
  bool _actionOpen = false;

  @override
  void dispose() {
    _detailsFocus.dispose();
    _firstSlotFocus.dispose();
    super.dispose();
  }

  Future<void> _manage(SeerrRequestAction action) async {
    final requests = widget.requests;
    final entry = widget.entry;
    final connection = requests.connection;
    bool current() => mounted && connection != null && identical(connection, requests.connection);
    if (_actionOpen || requests.loading || requests.updating || !requests.allows(entry, action)) return;
    setState(() => _actionOpen = true);
    try {
      var selected = const <int>[];
      if (action == SeerrRequestAction.cancel) {
        final confirmed = await showConfirmDialog(
          context,
          title: t.seerr.cancelRequest,
          message: t.seerr.cancelRequestConfirm,
          confirmText: t.seerr.cancelRequest,
          isDestructive: true,
        );
        if (!confirmed) return;
      } else if (action == SeerrRequestAction.editSeasons) {
        final options = await requests.editableSeasons(entry);
        if (!mounted || !current()) return;
        if (options.isEmpty) {
          await showErrorDialog(context, t.seerr.nothingToRequest);
          return;
        }
        final result = await _chooseSeasons(options, entry.seasons.keys.toSet(), current);
        if (result == null) return;
        selected = result;
      }
      if (!current()) return;
      await requests.manage(entry, action, seasons: selected);
    } catch (error) {
      if (mounted && current()) await showErrorDialog(context, _seerrError(error, t.seerr.requestChangeFailed));
    } finally {
      if (mounted) setState(() => _actionOpen = false);
    }
  }

  Future<List<int>?> _chooseSeasons(Set<int> options, Set<int> initial, bool Function() current) {
    final picked = {...initial};
    final seasons = options.toList()..sort();
    final keyboard = InputModeTracker.isKeyboardMode(context, listen: false);
    return showScopedDialog<List<int>>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, update) => AlertDialog(
          title: Text(t.seerr.editSeasons),
          scrollable: true,
          content: SizedBox(
            width: 360,
            child: Column(
              children: [
                for (final number in seasons)
                  FocusableCheckboxListTile(
                    key: ValueKey(number),
                    title: Text(t.common.seasonNumber(number: number)),
                    value: picked.contains(number),
                    autofocus: keyboard && number == seasons.first,
                    onChanged: (value) => update(() {
                      if (value == true) {
                        picked.add(number);
                      } else {
                        picked.remove(number);
                      }
                    }),
                  ),
              ],
            ),
          ),
          actions: [
            DialogActionButton(label: t.common.cancel, onPressed: () => Navigator.pop(context)),
            DialogActionButton(
              label: t.common.save,
              isPrimary: true,
              onPressed: picked.isEmpty || setEquals(picked, initial)
                  ? null
                  : () {
                      Navigator.pop(context, current() ? picked.toList() : null);
                    },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final requests = widget.requests;
    final entry = widget.entry;
    final connection = requests.connection;
    final tv = PlatformDetector.isTV();
    final theme = Theme.of(context);
    final mobile = PlatformDetector.isMobile(context);
    bool current() =>
        mounted && connection != null && identical(connection, requests.connection) && requests.entries.contains(entry);
    RequestPlayback? playable(int? season, [int? episode]) {
      final target = episode == null
          ? entry.playable[season]
          : entry.episodePlayback[(season: season, episode: episode)];
      return target != null && requests.canPlay(target) ? target : null;
    }

    void watch(RequestPlayback target) {
      if (current()) unawaited(_watch(context, requests, target));
    }

    void details() {
      if (!current()) return;
      final libraryTitle = requests.singleLibraryTitle(entry);
      if (libraryTitle != null) {
        unawaited(navigateToMediaItemDetails(context, libraryTitle));
      } else {
        unawaited(
          Navigator.of(
            context,
          ).push(MaterialPageRoute<void>(builder: (_) => CatalogItemDetailScreen(item: entry.title))),
        );
      }
    }

    final requestedEpisodes = entry.requestedEpisodes;
    final sortedSeasons = entry.seasons.keys.toList()..sort();
    final slots = [
      for (final season in sortedSeasons)
        for (final episode in (requestedEpisodes[season]?.toSet().toList()?..sort()) ?? const <int?>[null])
          (
            label: _requestSlotLabel(season, episode),
            progress: entry.seasons[season]!,
            target: playable(season, episode),
          ),
    ];
    final movie = slots.isEmpty && entry.seasons.isEmpty ? playable(null) : null;
    final missing = [
      if (entry.seasons.isEmpty && movie == null) entry.progress,
      for (final slot in slots)
        if (slot.target == null) slot.progress,
    ].any((progress) => progress == RequestProgress.availableInSeerr || progress == RequestProgress.partiallyAvailable);
    final readyCount = slots.where((slot) => slot.target != null).length;
    final firstPlayableSlot = slots.indexWhere((slot) => slot.target != null);
    final ready = movie != null || (slots.isNotEmpty && readyCount == slots.length);
    final overall = readyCount > 0 && !ready ? RequestProgress.partiallyAvailable : entry.progress;
    final page = tv ? null : requests.webPage(entry);
    final busy = _actionOpen || requests.loading || requests.updating;
    final catalog = entry.title;
    final libraryTitle = entry.targets.map((slot) => slot.value).where(requests.canPlay).firstOrNull?.libraryTitle;
    final title = catalog.title.isNotEmpty ? catalog.title : libraryTitle?.displayTitle ?? '#${entry.request.id}';
    final genres = catalog.genres?.isNotEmpty == true ? catalog.genres : libraryTitle?.genres;
    final directors = [
      ...?libraryTitle?.directors,
      for (final credit in catalog.credits ?? const <CatalogCredit>[])
        if (credit.role == CatalogCreditRole.director) credit.name,
    ].where((name) => name.trim().isNotEmpty).toSet().take(2).join(', ');
    final duration = movie?.item.durationMs ?? Duration(minutes: catalog.runtimeMinutes ?? 0).inMilliseconds;
    final metadata = [
      if ((catalog.year ?? libraryTitle?.year) case final year?) '$year',
      if (duration > 0) formatDurationTextual(duration),
      if (entry.request.is4k == true) '4K',
      if (genres?.take(2).join(' / ') case final String genre when genre.isNotEmpty) genre,
      if (directors.isNotEmpty) '${t.discover.director}: $directors',
    ].join(' · ');
    final summary = (catalog.overview ?? libraryTitle?.summary)?.trim();
    final synopsis = summary?.isNotEmpty == true ? summary : null;
    final poster = _RequestPoster(title: catalog, libraryTitle: libraryTitle, width: tv ? 98 : 76);
    final actions = <AppMenuItem<VoidCallback>>[
      if (missing)
        AppMenuItem(
          value: () => unawaited(requests.refresh()),
          label: t.seerr.checkLibrariesAgain,
          icon: Icons.refresh,
          enabled: !busy,
        ),
      for (final action in SeerrRequestAction.values)
        if (requests.allows(entry, action))
          AppMenuItem(
            value: () => unawaited(_manage(action)),
            label: switch (action) {
              SeerrRequestAction.editSeasons => t.seerr.editSeasons,
              SeerrRequestAction.cancel => t.seerr.cancelRequest,
              SeerrRequestAction.retry => t.seerr.retryRequest,
            },
            icon: switch (action) {
              SeerrRequestAction.editSeasons => Icons.edit_outlined,
              SeerrRequestAction.cancel => Icons.cancel_outlined,
              SeerrRequestAction.retry => Icons.refresh,
            },
            destructive: action == SeerrRequestAction.cancel,
            enabled: !busy,
          ),
      if (page != null)
        AppMenuItem(
          value: () {
            if (current() && requests.webPage(entry) == page) unawaited(_openInSeerr(context, page));
          },
          label: t.seerr.openInSeerr,
          icon: Icons.open_in_new,
        ),
      if (widget.showCleared || requests.canArchive(entry))
        AppMenuItem(
          value: widget.onArchive,
          label: widget.showCleared ? t.seerr.restoreRequest : t.seerr.archiveRequest,
          icon: widget.showCleared ? Icons.unarchive_outlined : Icons.archive_outlined,
          enabled: !busy,
        ),
    ];
    final status = _RequestStatus(progress: overall, ready: ready);
    final slotRows = [
      for (final (index, slot) in slots.indexed)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 3),
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 10,
            runSpacing: 4,
            children: [
              Text(slot.label, style: theme.textTheme.titleSmall),
              if (slot.target case final target?)
                if (tv)
                  _TvReadyButton(
                    node: index == firstPlayableSlot ? _firstSlotFocus : null,
                    label: t.seerr.watchNow,
                    icon: Icons.play_arrow_rounded,
                    primary: true,
                    autoScroll: true,
                    onUp: index == firstPlayableSlot ? _detailsFocus.requestFocus : null,
                    onPressed: () => watch(target),
                  )
                else
                  TextButton.icon(
                    icon: const Icon(Icons.play_arrow_rounded, size: 20),
                    label: Text(t.seerr.watchNow),
                    onPressed: () => watch(target),
                  )
              else
                _RequestStatus(progress: slot.progress),
            ],
          ),
        ),
    ];
    if (tv) {
      return _TvRequestCard(
        poster: poster,
        title: title,
        metadata: metadata,
        synopsis: synopsis,
        status: status,
        slots: slotRows,
        actions: Wrap(
          alignment: WrapAlignment.spaceBetween,
          spacing: 12,
          runSpacing: 4,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                if (movie != null)
                  _TvReadyButton(
                    label: t.seerr.watchNow,
                    icon: Icons.play_arrow_rounded,
                    primary: true,
                    autoScroll: true,
                    autofocus: widget.autofocus,
                    onPressed: () => watch(movie),
                  ),
                _TvReadyButton(
                  node: _detailsFocus,
                  label: t.mediaMenu.viewDetails,
                  icon: Icons.info_outline,
                  outlined: true,
                  autoScroll: true,
                  autofocus: widget.autofocus && movie == null,
                  onDown: firstPlayableSlot < 0 ? null : _firstSlotFocus.requestFocus,
                  onPressed: details,
                ),
              ],
            ),
            if (actions.isNotEmpty)
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: [
                  for (final action in actions)
                    _TvReadyButton(
                      label: action.label!,
                      icon: action.icon!,
                      autoScroll: true,
                      onPressed: action.enabled ? action.value : null,
                    ),
                ],
              ),
          ],
        ),
      );
    }
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      color: theme.colorScheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                poster,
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
                              padding: const EdgeInsets.only(top: 6),
                              child: Text(
                                title,
                                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                              ),
                            ),
                          ),
                          if (actions.isNotEmpty)
                            AppMenuButton<VoidCallback>(
                              icon: const Icon(Icons.more_vert),
                              tooltip: t.common.options,
                              adaptiveSheet: mobile,
                              anchorAlignment: AppMenuAnchorAlignment.end,
                              entriesBuilder: (_) => actions,
                              onSelected: (action) => action(),
                            ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      status,
                      if (metadata.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Text(
                          metadata,
                          style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
            if (synopsis != null)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Text(synopsis, maxLines: 2, overflow: TextOverflow.ellipsis, style: theme.textTheme.bodyMedium),
              ),
            if (slotRows.isNotEmpty) ...[const Divider(height: 16), ...slotRows],
            const Divider(height: 16),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              spacing: 8,
              runSpacing: 4,
              children: [
                if (movie != null)
                  FilledButton.tonalIcon(
                    style: FilledButton.styleFrom(minimumSize: const Size(0, 44)),
                    icon: const Icon(Icons.play_arrow_rounded, size: 20),
                    label: Text(t.seerr.watchNow),
                    onPressed: () => watch(movie),
                  ),
                TextButton(
                  style: TextButton.styleFrom(minimumSize: const Size(0, 44)),
                  onPressed: details,
                  child: Text(t.mediaMenu.viewDetails),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _RequestStatus extends StatelessWidget {
  const _RequestStatus({required this.progress, this.ready = false});

  final RequestProgress progress;
  final bool ready;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final (label, icon, foreground) = ready
        ? (t.seerr.readyToWatch, Icons.check_circle_outline, colors.primary)
        : switch (progress) {
            RequestProgress.pending => (t.seerr.awaitingApproval, Icons.schedule, colors.onSurfaceVariant),
            RequestProgress.processing => (t.seerr.statusProcessing, Icons.downloading, colors.onSurfaceVariant),
            RequestProgress.declined => (t.seerr.requestDeclined, Icons.block, colors.error),
            RequestProgress.failed => (t.seerr.requestFailedStatus, Icons.error_outline, colors.error),
            RequestProgress.needsAttention => (t.seerr.needsAttention, Icons.info_outline, colors.error),
            RequestProgress.availableInSeerr => (
              t.seerr.notInYourLibraries,
              Icons.video_library_outlined,
              colors.onSurfaceVariant,
            ),
            RequestProgress.partiallyAvailable => (
              t.seerr.statusPartiallyAvailable,
              Icons.timelapse,
              colors.onSurfaceVariant,
            ),
          };
    return DecoratedBox(
      decoration: BoxDecoration(color: foreground.withValues(alpha: .09), borderRadius: BorderRadius.circular(6)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 15, color: foreground),
            const SizedBox(width: 5),
            Flexible(
              child: Text(label, style: theme.textTheme.labelMedium?.copyWith(color: foreground)),
            ),
          ],
        ),
      ),
    );
  }
}

String _requestSlotLabel(int season, [int? episode]) =>
    episode == null ? t.common.seasonNumber(number: season) : t.seerr.seasonEpisode(season: season, episode: episode);

class SeerrRequestNotices extends StatefulWidget {
  const SeerrRequestNotices({super.key, required this.messengerKey, required this.navigatorKey});

  final GlobalKey<ScaffoldMessengerState> messengerKey;
  final GlobalKey<NavigatorState> navigatorKey;

  @override
  State<SeerrRequestNotices> createState() => _SeerrRequestNoticesState();
}

class _SeerrRequestNoticesState extends State<SeerrRequestNotices> with WidgetsBindingObserver {
  ScaffoldFeatureController<SnackBar, SnackBarClosedReason>? _shown;
  Object? _connection;
  ReadyNotificationTap? _pendingTap;
  bool _sending = false;
  bool _takingTap = false;
  Listenable? _notificationPreference;

  @override
  void initState() {
    super.initState();
    if (!ReadyToWatchNotifications.supported) return;
    VideoPlayerScreenState.playbackActive.addListener(_playbackChanged);
    ReadyToWatchNotifications.listenForTaps();
    ReadyToWatchNotifications.taps.addListener(_takeTap);
    WidgetsBinding.instance.addObserver(this);
    _notificationPreference = ReadyToWatchNotifications.preference..addListener(_refreshNotices);
    _takeTap();
  }

  @override
  void dispose() {
    VideoPlayerScreenState.playbackActive.removeListener(_playbackChanged);
    ReadyToWatchNotifications.taps.removeListener(_takeTap);
    _notificationPreference?.removeListener(_refreshNotices);
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  void _refreshNotices() => setState(() {});

  void _playbackChanged() {
    if (VideoPlayerScreenState.playbackActive.value) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _refreshNotices();
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _takeTap();
  }

  void _takeTap() async {
    if (_takingTap) return;
    _takingTap = true;
    final serial = ReadyToWatchNotifications.taps.value;
    final tap = await ReadyToWatchNotifications.takeOpened();
    _takingTap = false;
    if (!mounted) return;
    if (tap != null) {
      setState(() => _pendingTap = tap);
    } else if (_pendingTap != null) {
      setState(() {});
    }
    if (serial != ReadyToWatchNotifications.taps.value) _takeTap();
  }

  Future<void> _notifyPhone(SeerrRequestsProvider requests) async {
    final navigationContext = widget.navigatorKey.currentState?.overlay?.context;
    final profile = context.read<ActiveProfileProvider>();
    final tap = _pendingTap;
    if (tap != null &&
        profile.activeId != null &&
        !profile.isBinding &&
        navigationContext != null &&
        VideoPlayerScreenState.activeGlobalKey == null) {
      if (!ReadyToWatchNotifications.enabled ||
          profile.activeId != tap.profileId ||
          KidsProfileService.instance.isKids(tap.profileId)) {
        _pendingTap = null;
      } else if (tap.destination == ReadyNotificationDestination.favorites) {
        _pendingTap = null;
        final favorites = context.read<StorageService>();
        final CatalogItem? favorite;
        try {
          favorite = tap.favoriteKey == null
              ? null
              : favorites
                    .getCatalogFavorites(tap.profileId)
                    .where((item) => item.identityKey == tap.favoriteKey)
                    .firstOrNull;
        } on FormatException {
          return;
        }
        if (favorite != null) {
          unawaited(navigateToCatalogItem(navigationContext, favorite));
        } else {
          unawaited(
            Navigator.of(navigationContext).push(MaterialPageRoute<void>(builder: (_) => const FavoritesScreen())),
          );
        }
      } else if (requests.connected && requests.profileId == tap.profileId) {
        final key = tap.requestKey;
        if (key == null || !requests.loading) {
          _pendingTap = null;
          final row = key == null
              ? null
              : requests.ready.where((row) => row.entry.key(row.season, row.episode) == key).firstOrNull;
          if (row != null) {
            unawaited(requests.markReady(opened: true, keys: [key!]));
            unawaited(navigateToMediaItemDetails(navigationContext, row.target.libraryTitle));
          } else {
            openSeerrRequests(navigationContext, readyOnly: true, unavailable: key != null);
          }
        }
      }
    }
    final profileId = requests.profileId;
    final connection = requests.connection;
    if (_sending ||
        !ReadyToWatchNotifications.enabled ||
        profileId == null ||
        connection == null ||
        requests.loading ||
        VideoPlayerScreenState.activeGlobalKey != null) {
      return;
    }
    final notices = requests.notices;
    if (notices.isEmpty) return;
    final row = notices.first;
    final title = row.entry.title.title;
    final label = row.season == null ? title : '$title · ${_requestSlotLabel(row.season!, row.episode)}';
    _sending = true;
    try {
      final sent = await ReadyToWatchNotifications.show(
        profileId: profileId,
        title: t.seerr.readyToWatch,
        body: notices.length == 1 && title.isNotEmpty ? t.seerr.requestIsReady(title: label) : null,
        requestKey: notices.length == 1 ? row.entry.key(row.season, row.episode) : null,
      );
      if (sent && mounted && identical(connection, requests.connection)) {
        await requests.markReady(opened: false, keys: notices.map((row) => row.entry.key(row.season, row.episode)));
      }
    } finally {
      _sending = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (PlatformDetector.isTV()) return const SizedBox.shrink();
    if (ReadyToWatchNotifications.supported) {
      context.select<ActiveProfileProvider, (String?, bool)>((profile) => (profile.activeId, profile.isBinding));
    }
    final requests = context.watch<SeerrRequestsProvider>();
    final connection = requests.connection;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (ReadyToWatchNotifications.supported) {
        if (WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed) {
          unawaited(_notifyPhone(requests));
        }
        return;
      }
      final messenger = widget.messengerKey.currentState;
      if (!identical(_connection, connection)) {
        if (_shown != null) messenger?.clearSnackBars();
        _shown = null;
        _connection = connection;
      }
      if (connection == null || !identical(connection, requests.connection)) return;
      final navigationContext = widget.navigatorKey.currentState?.overlay?.context;
      if (_shown != null ||
          messenger == null ||
          navigationContext == null ||
          requests.loading ||
          WidgetsBinding.instance.lifecycleState != AppLifecycleState.resumed ||
          VideoPlayerScreenState.activeGlobalKey != null) {
        return;
      }
      final notices = requests.notices;
      if (notices.isEmpty) return;
      final row = notices.first;
      final title = row.entry.title.title;
      final single = notices.length == 1 && title.isNotEmpty;
      final label = switch (row.season) {
        final season? => '$title · ${_requestSlotLabel(season, row.episode)}',
        null => title,
      };
      _shown = messenger.showSnackBar(
        SnackBar(
          content: Text(single ? t.seerr.requestIsReady(title: label) : t.seerr.readyToWatch),
          duration: const Duration(seconds: 4),
          action: SnackBarAction(
            label: single ? t.seerr.watchNow : t.seerr.myRequests,
            onPressed: () {
              if (!navigationContext.mounted || !identical(connection, requests.connection)) return;
              if (single && requests.canPlay(row.target)) {
                unawaited(requests.markReady(opened: true, keys: [row.entry.key(row.season, row.episode)]));
                unawaited(_watch(navigationContext, requests, row.target));
              } else {
                openSeerrRequests(navigationContext, readyOnly: true);
              }
            },
          ),
        ),
      );
      final shown = _shown!;
      unawaited(
        shown.closed.then((_) {
          if (mounted && identical(shown, _shown)) setState(() => _shown = null);
        }),
      );
      unawaited(requests.markReady(opened: false, keys: notices.map((row) => row.entry.key(row.season, row.episode))));
    });
    return const SizedBox.shrink();
  }
}

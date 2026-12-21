import 'dart:async';
import '../services/kids_profile_service.dart';

import 'package:flutter/foundation.dart';

import '../media/ids.dart';
import '../media/media_hub.dart';
import '../media/library_change_event.dart';
import '../media/media_item.dart';
import '../media/home_progress.dart';
import '../media/media_server_client.dart';
import '../mixins/disposable_change_notifier_mixin.dart';
import '../mixins/event_aware.dart';
import '../services/settings_service.dart';
import '../services/data_aggregation_service.dart';
import '../services/system_shelf_service.dart';
import '../utils/app_logger.dart';
import '../utils/coalesced_load_coordinator.dart';
import '../utils/deletion_notifier.dart';
import '../utils/media_event_keys.dart';
import '../utils/global_key_utils.dart';
import '../utils/media_hub_ordering.dart';
import '../utils/watch_state_notifier.dart';
import '../utils/library_content_notifier.dart';
import '../utils/refresh_pacer.dart';
import 'hidden_libraries_provider.dart';
import 'libraries_provider.dart';
import 'multi_server_provider.dart';
import 'watch_state_store.dart';

enum DiscoverLoadState { initial, loading, loaded, error }

enum DiscoverRefreshOutcome {
  /// Both surfaces completed without a failed or cancelled server leg.
  refreshed,

  /// Some content refreshed, but at least one server leg failed or was cancelled.
  degraded,

  /// At least one server leg failed and none succeeded.
  failed,

  /// The pass was interrupted or had no attempted server legs.
  cancelled,
}

DiscoverRefreshOutcome _refreshOutcome({
  required Set<String> succeededServerIds,
  required Set<String> failedServerIds,
  required Set<String> cancelledServerIds,
  required bool cancelled,
}) {
  if (cancelled) return DiscoverRefreshOutcome.cancelled;
  if (failedServerIds.isNotEmpty) {
    return succeededServerIds.isEmpty ? DiscoverRefreshOutcome.failed : DiscoverRefreshOutcome.degraded;
  }
  if (cancelledServerIds.isNotEmpty) {
    return succeededServerIds.isEmpty ? DiscoverRefreshOutcome.cancelled : DiscoverRefreshOutcome.degraded;
  }
  return succeededServerIds.isEmpty ? DiscoverRefreshOutcome.cancelled : DiscoverRefreshOutcome.refreshed;
}

/// Owns the Discover tab's data: the Continue Watching row and the home hub
/// list, including the refresh policy that used to live in the screen —
/// durable watch events refresh only Continue Watching (one on-deck call,
/// zero hub refetches), playback progress patches the visible row in place,
/// deletions drop the item from every visible list in place and then refresh
/// only Continue Watching, hidden-library changes trigger a full reload,
/// library-order changes re-sort hubs in place without refetching, the
/// platform launcher shelf syncs from every on-deck update, a tab-shown or
/// app-resume older than [staleAfter] runs a full pass, and a server push
/// event ([LibraryContentNotifier]) runs a debounced full pass so new
/// server-side media surfaces while the app is open.
///
/// Lives inside the profile-keyed provider subtree, so a profile switch
/// resets it by construction. The screen is a consumer: it renders this
/// state and keeps only UI concerns (hero carousel, focus, spotlight).
class DiscoverProvider extends ChangeNotifier with DisposableChangeNotifierMixin {
  /// One extra item is fetched as a probe so
  /// [hasMoreContinueWatching] can show the "more" affordance without a
  /// second request.
  static const int continueWatchingPreviewLimit = 16;
  int get _previewLimit =>
      (SettingsService.instanceOrNull?.read(SettingsService.homeShelfItemCount) ?? 16).clamp(16, 48);
  int get _continueWatchingProbeLimit => _previewLimit + 1;
  Set<String> _hiddenProgress = const {};

  bool Function(MediaItem)? get _progressFilter {
    final hidden = _hiddenProgress;
    return hidden.isEmpty ? null : (item) => !hidden.contains(item.globalKey) && !hidden.contains(item.seriesGlobalKey);
  }

  void setHiddenHomeProgress(Set<String> keys) {
    if (setEquals(keys, _hiddenProgress)) return;
    _hiddenProgress = Set.of(keys);
    _lastContinueWatchingRefresh = null;
    if (_onDeckState != DiscoverLoadState.initial) unawaited(refreshContinueWatching());
  }

  /// Home hubs refetch when the tab is shown or the app resumes after this
  /// long. New media added server-side is otherwise invisible until a restart,
  /// because nothing pushes library changes to the client.
  static const Duration staleAfter = Duration(minutes: 15);

  DiscoverProvider(
    this._multiServer,
    this._hiddenLibraries,
    this._libraries, {
    required this.profileId,
    required this.isProfileBinding,
    WatchStateStore? watchStateStore,
    DateTime Function()? now,
    bool Function()? isRefreshBlocked,
    this.libraryEventDebounce = const Duration(seconds: 3),
    this.libraryEventBlockedRetry = const Duration(seconds: 15),
    this.libraryEventCooldown = const Duration(minutes: 2),
    Future<void> Function(String profileId, List<MediaItem>)? syncSystemShelf,
    Future<void> Function(String profileId, List<MediaServerClient> clients)? syncServerSources,
    // A private field cannot be a named initializing formal callers can pass.
    // ignore: prefer_initializing_formals
  }) : _watchStateStore = watchStateStore,
       _now = now ?? DateTime.now,
       _isRefreshBlocked = isRefreshBlocked ?? _neverBlocked,
       _syncSystemShelfOverride = syncSystemShelf,
       _syncServerSourcesOverride = syncServerSources {
    _loadCoordinator = CoalescedLoadCoordinator<String>(onFull: _loadOnce, onDelta: _loadDeltaOnce);
    _libraryEventPacer = RefreshPacer(
      debounce: libraryEventDebounce,
      cooldown: libraryEventCooldown,
      blockedRetry: libraryEventBlockedRetry,
      isBlocked: _isRefreshBlocked,
      runPass: _runLibraryEventRefresh,
    );
    // Late server connects (reconnect after outage, slow wave) refresh
    // discover the same way they refresh libraries. Removed in [dispose] so a
    // profile switch can't leave a stale listener on the app-global provider.
    _multiServer.addOnlineServersListener(syncToOnlineServers);
    _hiddenLibraries.addListener(_onHiddenLibrariesChanged);
    _lastSeenLibraryOrderKeys = _libraryOrderKeys();
    _libraries.addListener(_onLibrariesChanged);
    KidsProfileService.instance.addListener(_onKidsPolicyChanged);
    _watchStateSubscription = subscribeToHierarchicalEvents<WatchStateEvent>(
      notifier: WatchStateNotifier(),
      mounted: () => !isDisposed,
      serverId: () => null,
      globalKeys: () => _watchedGlobalKeys,
      itemIds: () => _watchedIds,
      onEvent: _onWatchStateChanged,
    );
    _deletionSubscription = subscribeToHierarchicalEvents<DeletionEvent>(
      notifier: DeletionNotifier(),
      mounted: () => !isDisposed,
      serverId: () => null,
      globalKeys: () => _deletionGlobalKeys,
      itemIds: () => _deletionIds,
      onEvent: _onDeletion,
    );
    _libraryEventSubscription = LibraryContentNotifier().stream.listen(_onLibraryContentChanged);
  }

  final MultiServerProvider _multiServer;
  final HiddenLibrariesProvider _hiddenLibraries;
  final LibrariesProvider _libraries;

  /// Injectable clock for the [staleAfter] check; tests advance it instead of
  /// sleeping — same seam as `ContentRefreshResumeGate`.
  final DateTime Function() _now;

  /// Server push arrived: defers while [_isRefreshBlocked] (active
  /// video playback — the playback path must stay quiet) and merges bursts
  /// from several servers into one coalesced full pass.
  final bool Function() _isRefreshBlocked;

  /// Debounce for merging push bursts; blocked-retry interval while playback
  /// holds the refresh; cooldown bounding pass frequency while a server keeps
  /// emitting (a bulk import batches `LibraryChanged` every ~30 s for its
  /// whole duration — without the cooldown that is a full fan-out per batch).
  /// All injectable so tests drive them with short real waits. A committed
  /// pull pass credits the cooldown through [RefreshPacer.notePass], so a
  /// push landing just after a stale-resume refresh defers instead of
  /// fanning out an identical load.
  final Duration libraryEventDebounce;
  final Duration libraryEventBlockedRetry;
  final Duration libraryEventCooldown;

  static bool _neverBlocked() => false;
  StreamSubscription<LibraryChangeEvent>? _libraryEventSubscription;
  late final RefreshPacer _libraryEventPacer;

  /// Authoritative fetches tell the store which items the server re-observed,
  /// so a stale local watch patch stops overriding fresh server state.
  /// Optional: tests and isolated subtrees may have no store.
  final WatchStateStore? _watchStateStore;
  final String? profileId;

  /// Watermark plus store identity captured before an authoritative request.
  /// Null when there is no store to reconcile against.
  ({int watermark, Object epoch})? _beginObservation() {
    final store = _watchStateStore;
    if (store == null) return null;
    return (watermark: store.observationWatermark, epoch: store.observationEpoch);
  }

  /// Tell the store which items a *successful and committed* pass re-observed,
  /// so their stale local watch patches stop overriding the fresh server rows.
  ///
  /// Only ever called once the same disposed / generation / exception checks
  /// that authorise committing those rows have passed. Recording earlier would
  /// suppress a patch whose fresh row was then discarded or rolled back,
  /// leaving an older snapshot on screen with nothing to correct it. A
  /// zero-success pass observed nothing and records nothing.
  void _recordObservations(
    ({int watermark, Object epoch})? observation,
    List<({MediaItem item, String? clientScope})> rows,
    Set<String> succeededServerIds,
  ) {
    final store = _watchStateStore;
    if (store == null || observation == null || succeededServerIds.isEmpty || rows.isEmpty) return;
    store.recordObservations(
      [
        for (final row in rows)
          if (succeededServerIds.contains(row.item.serverId)) row,
      ],
      watermark: observation.watermark,
      epoch: observation.epoch,
    );
  }

  /// Whether the profile binder is still wiring servers. No full pass or
  /// Continue Watching refresh fetches while it runs: a profile switch mounts
  /// the new session before the binder rotates the shared Plex clients to the
  /// new user's token, so a fetch here would return the previous user's rows
  ///. main_screen primes a load once binding settles. A bind that
  /// starts mid-pass keeps a zero-success pass in the loading state instead
  /// of flashing the empty placeholder.
  final bool Function() isProfileBinding;
  final Future<void> Function(String profileId, List<MediaItem>)? _syncSystemShelfOverride;
  final Future<void> Function(String profileId, List<MediaServerClient> clients)? _syncServerSourcesOverride;

  StreamSubscription<WatchStateEvent>? _watchStateSubscription;
  StreamSubscription<DeletionEvent>? _deletionSubscription;

  List<MediaItem> _onDeck = [];
  List<MediaHub> _hubs = [];
  bool _hasMoreContinueWatching = false;
  bool _hasMoreNextUp = false;
  bool _splitHomeProgress = false;
  DiscoverLoadState _onDeckState = DiscoverLoadState.initial;
  DiscoverLoadState _hubsState = DiscoverLoadState.initial;
  String? _errorMessage;
  int _loadGeneration = 0;
  int _contentRevision = 0;
  int _commitRevision = 0;
  DiscoverRefreshOutcome _lastOutcome = DiscoverRefreshOutcome.cancelled;
  Future<void>? _continueWatchingRefreshFuture;
  DateTime? _lastContinueWatchingRefresh;
  Object? _continueWatchingFreshScope;

  Object _continueWatchingScope() => (
    KidsProfileService.instance.activeId,
    Object.hashAllUnordered(
      _multiServer.onlineServerIds.map((id) => (id, _multiServer.getClientForServer(ServerId(id)))),
    ),
    Object.hashAllUnordered(_hiddenLibraries.hiddenLibraryKeys),
    _hiddenLibraries.selectedSourceLibraries == null
        ? null
        : Object.hashAllUnordered(_hiddenLibraries.selectedSourceLibraries!),
    _continueWatchingProbeLimit,
    _splitHomeProgress,
    _hiddenProgress,
  );

  void _markContinueWatchingFresh() {
    _lastContinueWatchingRefresh = DateTime.now();
    _continueWatchingFreshScope = _continueWatchingScope();
  }

  bool _continueWatchingRefreshQueued = false;

  Set<String> _lastSeenHiddenKeys = {};
  Set<String>? _lastSeenSelectedKeys;
  List<String> _lastSeenLibraryOrderKeys = const [];

  /// Online servers whose Continue Watching legs succeeded without a failure
  /// or cancellation in the current on-deck list. Tracked separately from hubs
  /// so a transient failure in one surface does not cache the other as loaded
  /// forever or force unnecessary refetches.
  Set<String> _loadedOnDeckServerIds = {};

  /// Online servers whose home-hub legs all succeeded in the current hub list.
  Set<String> _loadedHubServerIds = {};

  /// When the last full pass committed a fresh hub list. Left untouched by
  /// kept-previous-hubs failures, rollbacks, and delta merges, so a pass that
  /// did not actually replace the hubs stays stale and is retried.
  DateTime? _hubsLoadedAt;

  bool get hasFreshHome => _hubsLoadedAt != null && _now().difference(_hubsLoadedAt!) <= staleAfter;

  Set<String> get _fullyLoadedServerIds => _loadedOnDeckServerIds.intersection(_loadedHubServerIds);

  late final CoalescedLoadCoordinator<String> _loadCoordinator;

  Future<void>? _systemShelfSyncFuture;
  List<MediaItem>? _pendingSystemShelfItems;

  Object? _sourceContentKey;
  List<MediaItem> _sourceOnDeck = const [];
  List<MediaHub> _sourceHubs = const [];

  void _syncSourceContent() {
    final hidden = _hiddenLibraries.hiddenLibraryKeys;
    final key = (
      _onDeck,
      _hubs,
      Object.hashAllUnordered(hidden),
      Object.hashAllUnordered(_hiddenLibraries.selectedSourceLibraries ?? const <String>{}),
    );
    if (_sourceContentKey == key) return;
    _sourceContentKey = key;
    _sourceOnDeck = _withoutHiddenLibraries(_onDeck, hidden);
    _sourceHubs = _hubsWithoutHiddenLibraries(_hubs, hidden);
  }

  List<MediaItem> get onDeck {
    if (!_hiddenLibraries.hasSourceSelection && _hiddenLibraries.hiddenLibraryKeys.isEmpty) {
      return _onDeck.allowedForProfile(continueWatching: true).where(showHomeProgress).toList();
    }
    _syncSourceContent();
    return _sourceOnDeck.allowedForProfile(continueWatching: true).where(showHomeProgress).toList();
  }

  List<MediaHub> get hubs {
    if (!_hiddenLibraries.hasSourceSelection && _hiddenLibraries.hiddenLibraryKeys.isEmpty) {
      return KidsProfileService.instance.filterHubs(_hubs);
    }
    _syncSourceContent();
    return KidsProfileService.instance.filterHubs(_sourceHubs);
  }

  void _onKidsPolicyChanged() {
    _lastContinueWatchingRefresh = null;
    if (KidsProfileService.instance.activeId != profileId) return;
    safeNotifyListeners();
    unawaited(_syncSystemShelf(onDeck));
    if (!KidsProfileService.instance.isActiveKids) unawaited(refreshContinueWatching());
  }

  bool get hasMoreContinueWatching => _hasMoreContinueWatching;
  bool get hasMoreNextUp => _hasMoreNextUp;

  /// Changing presentation never blocks Home: show the current rows first,
  /// then refresh with independent per-row limits in the background.
  void setSplitHomeProgress(bool split) {
    if (_splitHomeProgress == split) return;
    final hadMore = _hasMoreContinueWatching || _hasMoreNextUp;
    _splitHomeProgress = split;
    _applyOnDeck(_onDeck);
    if (hadMore) {
      _hasMoreContinueWatching = true;
      if (split) _hasMoreNextUp = true;
    }
    if (_onDeckState != DiscoverLoadState.initial) unawaited(refreshContinueWatching());
  }

  /// Raw load failure (unlocalized); the screen wraps it for display.
  String? get errorMessage => _errorMessage;

  /// True until the first on-deck result (or error) of a [load] pass lands.
  bool get isLoading => _onDeckState == DiscoverLoadState.initial || _onDeckState == DiscoverLoadState.loading;

  bool get areHubsLoading => _hubsState == DiscoverLoadState.initial || _hubsState == DiscoverLoadState.loading;

  /// Bumped when a full pass lands *first* content — the initial load, or a
  /// recovery from an empty/error state. The screen resets the hero carousel
  /// and takes initial focus only on a bump; every other committed pass
  /// (background full pass, delta merge, Continue Watching refresh) swaps the
  /// data in place and the hero clamps instead of resetting, so a server push
  /// or stale-resume refetch never yanks the viewer's position.
  int get loadGeneration => _loadGeneration;

  /// Refresh when a server comes online *mid-session* (reconnect, late wave) —
  /// its hubs and continue-watching rows are otherwise missing until a manual
  /// refresh. During profile binding this is a no-op: servers bind in waves
  /// and main_screen primes one [load] when binding settles, so reacting to
  /// each wave would multiply the (expensive) hub fan-out at startup.
  ///
  /// Once a full pass has loaded, only the genuinely new servers are fetched
  /// and merged in; already-loaded servers are not refetched.
  Future<void> syncToOnlineServers(Set<String> onlineServerIds) {
    if (isDisposed || onlineServerIds.isEmpty || isProfileBinding()) return Future<void>.value();
    if (_onDeckState == DiscoverLoadState.loaded &&
        _hubsState == DiscoverLoadState.loaded &&
        _fullyLoadedServerIds.containsAll(onlineServerIds)) {
      return Future<void>.value();
    }
    // Nothing (or a failed pass) to merge into yet — run the full load.
    if (_onDeckState != DiscoverLoadState.loaded || _hubsState != DiscoverLoadState.loaded) return load();
    return _loadCoordinator.requestDelta(onlineServerIds.difference(_fullyLoadedServerIds));
  }

  /// Full load of Continue Watching + hubs. Concurrent calls coalesce into
  /// the in-flight pass plus at most one trailing pass (so a request that
  /// arrives mid-load still observes its own fresh fetch). A pass requested
  /// while the profile binder runs ends without fetching or touching state.
  Future<void> load() {
    if (isDisposed) return Future<void>.value();
    return _loadCoordinator.requestFull();
  }

  Future<DiscoverRefreshOutcome> refreshNow() async {
    if (isDisposed) return DiscoverRefreshOutcome.cancelled;
    await _loadCoordinator.requestFull();
    if (isDisposed) return DiscoverRefreshOutcome.cancelled;
    return _lastOutcome;
  }

  /// Whether a [load] pass is already running. The startup online-entry hook
  /// uses this to skip a prime that would only duplicate the load the screen
  /// started in `initState`.
  bool get isLoadInFlight => _loadCoordinator.isBusy;

  /// Allows optional Home features to wait for the current Home fetch without
  /// starting another one.
  Future<void>? get activeLoad => _loadCoordinator.inFlight;

  /// Starts a full reload when the committed hub list is older than
  /// [staleAfter]. Returns true while a full pass is running, queued, or was
  /// started here, so callers can skip a Continue Watching-only refresh the
  /// full pass already covers. A busy *delta* pass (online-server merge) does
  /// not count: it never refetches already-loaded servers' hubs, so stale
  /// hubs still queue the full pass behind it. A never-committed hub list is
  /// not stale: initial load, error retry, and reconnect are owned by
  /// `initState`, `primeRefresh`, and the online-servers listener.
  bool refreshIfStale() {
    if (isDisposed) return false;
    if (_loadCoordinator.isFullActive) return true;
    if (_hubsLoadedAt == null || hasFreshHome) return false;
    unawaited(load());
    return true;
  }

  /// A server pushed a library-content change. Pacing lives in
  /// [_libraryEventPacer]: bursts — several servers scanning at once, or a
  /// channel re-emitting — collapse into one debounced full pass; an active
  /// video playback defers the pass entirely (retried on a timer) so the
  /// playback path stays quiet; and passes run at most once per
  /// [libraryEventCooldown] so a long import updates the home screen
  /// periodically instead of continuously. The first event after a quiet
  /// period always refreshes promptly.
  void _onLibraryContentChanged(LibraryChangeEvent event) {
    if (isDisposed || !event.hasChanges) return;
    _libraryEventPacer.schedule();
  }

  bool _runLibraryEventRefresh() {
    if (isDisposed) return false;
    appLogger.d('DiscoverProvider: refreshing after server library change');
    unawaited(load());
    return true;
  }

  Future<void> _loadOnce() async {
    _lastContinueWatchingRefresh = null;
    final loadTimer = Stopwatch()..start();
    var loggedFirstHub = false;
    var outcome = DiscoverRefreshOutcome.cancelled;
    var passClearedExceptionBoundary = false;
    List<MediaItem>? systemShelfPassToken;
    // Observations are staged with the pass, not recorded as each leg lands:
    // suppressing a patch whose fresh row is then discarded or rolled back
    // would leave an older snapshot on screen with nothing to correct it.
    final pendingObservations = <({MediaItem item, String? clientScope})>[];
    final observedServerIds = <String>{};
    // Assigned inside the try, after the preparatory awaits, so the watermark
    // brackets the network calls rather than the whole method.
    ({int watermark, Object epoch})? observation;
    final succeededServerIds = <String>{};
    final failedServerIds = <String>{};
    final cancelledServerIds = <String>{};
    final previousOnDeck = _onDeck;
    final previousHubs = _hubs;
    final previousHasMoreContinueWatching = _hasMoreContinueWatching;
    final previousHasMoreNextUp = _hasMoreNextUp;
    final previousLoadedOnDeckServerIds = _loadedOnDeckServerIds;
    final previousLoadedHubServerIds = _loadedHubServerIds;
    final previousOnDeckState = _onDeckState;
    final previousHubsState = _hubsState;
    final previousLoadGeneration = _loadGeneration;
    final previousCommitRevision = _commitRevision;
    var expectedCommitRevision = previousCommitRevision;
    var onDeckFetchCompleted = false;
    var hubFetchCompleted = false;
    var replacedOnDeck = false;
    var acceptingPartial = true;
    var acceptingOnDeckPartial = true;

    // Shared tail of every settled hub pass: classify the outcome, bump the
    // load generation when a replaced on-deck committed, and mark the pass as
    // having cleared the exception boundary.
    void settlePassOutcome() {
      outcome = _refreshOutcome(
        succeededServerIds: succeededServerIds,
        failedServerIds: failedServerIds,
        cancelledServerIds: cancelledServerIds,
        cancelled: isProfileBinding(),
      );
      if (replacedOnDeck &&
          previousOnDeck.isEmpty &&
          _onDeck.isNotEmpty &&
          outcome != DiscoverRefreshOutcome.failed &&
          outcome != DiscoverRefreshOutcome.cancelled) {
        ++_loadGeneration;
      }
      passClearedExceptionBoundary = true;
    }

    try {
      // Yield to the microtask queue before the first notify so a load()
      // kicked off during build (the screen's initState) doesn't mark
      // listening widgets dirty mid-build.
      await null;
      if (isDisposed || isProfileBinding()) return;
      ++_contentRevision;
      appLogger.d('DiscoverProvider: loading content from all servers');
      _onDeckState = DiscoverLoadState.loading;
      _hubsState = DiscoverLoadState.loading;
      _errorMessage = null;
      safeNotifyListeners();

      if (!_multiServer.hasConnectedServers) throw Exception('No servers available');

      await _hiddenLibraries.ensureInitialized();
      if (isDisposed) return;
      _lastSeenHiddenKeys = Set.of(_hiddenLibraries.hiddenLibraryKeys);
      _lastSeenSelectedKeys = _hiddenLibraries.selectedSourceLibraries;

      final settings = await SettingsService.getInstance();
      if (isDisposed) return;
      final useGlobalHubs = settings.read(SettingsService.useGlobalHubs);
      final aggregation = _multiServer.aggregationService;

      // On-deck and hubs fetch in parallel; on-deck is published as soon as
      // it lands so the hero renders while hubs are still loading.
      //
      // The watermark is captured immediately before the requests, after
      // every preparatory await: a patch recorded later has a higher sequence
      // and must survive this pass's observations.
      observation = _beginObservation();
      final partialRevision = _contentRevision;
      final freshnessScope = _continueWatchingScope();
      final partialOwner = KidsProfileService.instance.activeId;
      final completedOnDeckLibraries = <String>{};
      final partialOnDeckCandidates = <String, MediaItem>{};
      final onDeckFuture = aggregation.getOnDeckFromAllServers(
        limit: _continueWatchingProbeLimit,
        splitRows: true,
        includeProgress: _progressFilter,
        hiddenLibraryKeys: _hiddenLibraries.hiddenLibraryKeys,
        selectedSourceLibraryKeys: _hiddenLibraries.selectedSourceLibraries,
        onPartialLibrary: (result) {
          if (!acceptingOnDeckPartial ||
              isDisposed ||
              isProfileBinding() ||
              _commitRevision != expectedCommitRevision ||
              partialRevision != _contentRevision ||
              partialOwner != KidsProfileService.instance.activeId) {
            return;
          }
          if (result.complete) {
            completedOnDeckLibraries.add(buildGlobalKey(ServerId(result.serverId), result.libraryId));
          }
          // A warm shelf commits once after reconciliation. Publishing every
          // network leg makes the focused card jump while the user browses.
          if (previousOnDeck.isNotEmpty || !_publishPartialOnDeck(result, partialOnDeckCandidates)) return;
          ++expectedCommitRevision;
          replacedOnDeck = true;
          _onDeckState = DiscoverLoadState.loaded;
          safeNotifyListeners();
        },
      );
      final hubsFuture = aggregation.getHubsFromAllServers(
        limit: _previewLimit,
        hiddenLibraryKeys: _hiddenLibraries.hiddenLibraryKeys,
        useGlobalHubs: useGlobalHubs,
        includePlaybackHubs: false,
        onPartialHubs: previousHubs.isEmpty
            ? (partial) {
                if (!acceptingPartial ||
                    isDisposed ||
                    isProfileBinding() ||
                    _commitRevision != expectedCommitRevision ||
                    partialRevision != _contentRevision ||
                    partialOwner != KidsProfileService.instance.activeId) {
                  return;
                }
                final rows = _filterDiscoverHubs(
                  _hubsWithoutHiddenLibraries(partial, _hiddenLibraries.hiddenLibraryKeys),
                );
                if (rows.isEmpty) return;
                if (!loggedFirstHub) {
                  loggedFirstHub = true;
                  appLogger.d('Home timing: first library rows ${loadTimer.elapsedMilliseconds}ms');
                }
                sortMediaHubsByLibraryOrder(rows, _libraries.libraries);
                _replaceHubs(rows);
                ++expectedCommitRevision;
                safeNotifyListeners();
              }
            : null,
      );

      // A pass in which zero servers succeeded is never authoritative: it
      // must not wipe existing content, and it may only commit "loaded,
      // empty" when the failure is settled — not a client-side abort
      // (teardown mid-fetch) and not mid-binding. In both of those cases a
      // follow-up load is guaranteed (binding-settle prime, or
      // syncToOnlineServers falling through to load() while not loaded).
      Future<void> commitOnDeck() async {
        final fetchedOnDeck = await onDeckFuture;
        acceptingOnDeckPartial = false;
        appLogger.d('Home timing: continue watching ${loadTimer.elapsedMilliseconds}ms');
        onDeckFetchCompleted = true;
        succeededServerIds.addAll(fetchedOnDeck.succeededServerIds);
        failedServerIds.addAll(fetchedOnDeck.failedServerIds);
        cancelledServerIds.addAll(fetchedOnDeck.cancelledServerIds);
        pendingObservations.addAll(fetchedOnDeck.observedItems);
        observedServerIds.addAll(fetchedOnDeck.succeededServerIds);
        if (isDisposed) return;
        if (fetchedOnDeck.succeededServerIds.isEmpty && _onDeck.isNotEmpty) {
          // Keep the stale rows; the empty succeeded set makes the next status
          // emission refetch every server.
          appLogger.w('DiscoverProvider: on-deck pass failed on all servers; keeping previous items');
          _onDeckState = DiscoverLoadState.loaded;
          _loadedOnDeckServerIds = _authoritativeSucceededServerIds(
            fetchedOnDeck.succeededServerIds,
            fetchedOnDeck.failedServerIds,
            fetchedOnDeck.cancelledServerIds,
          );
          safeNotifyListeners();
        } else if (fetchedOnDeck.succeededServerIds.isEmpty &&
            (fetchedOnDeck.cancelledServerIds.isNotEmpty || isProfileBinding())) {
          // Disrupted with nothing to show yet: stay in loading so the screen
          // keeps its skeleton instead of flashing the empty placeholder.
          // Don't return — the hubs fetch is still in flight below.
          appLogger.d('DiscoverProvider: on-deck pass disrupted with no prior content; keeping loading state');
        } else {
          final items = await _retainFailedOnDeckLibraries(
            aggregation,
            fetchedOnDeck,
            completedOnDeckLibraries,
            previousItems: previousOnDeck,
            limit: _continueWatchingProbeLimit,
          );
          if (isDisposed ||
              isProfileBinding() ||
              partialRevision != _contentRevision ||
              partialOwner != KidsProfileService.instance.activeId) {
            return;
          }
          _applyOnDeck(_excludingHiddenLibraries(items));
          if (fetchedOnDeck.succeededServerIds.isNotEmpty &&
              fetchedOnDeck.failedServerIds.isEmpty &&
              fetchedOnDeck.cancelledServerIds.isEmpty &&
              freshnessScope == _continueWatchingScope()) {
            _markContinueWatchingFresh();
          }
          ++expectedCommitRevision;
          replacedOnDeck = true;
          _onDeckState = DiscoverLoadState.loaded;
          _loadedOnDeckServerIds = _authoritativeSucceededServerIds(
            fetchedOnDeck.succeededServerIds,
            fetchedOnDeck.failedServerIds,
            fetchedOnDeck.cancelledServerIds,
          );
          systemShelfPassToken = List<MediaItem>.unmodifiable(_onDeck);
          safeNotifyListeners();
        }
      }

      Future<void> commitHubs() async {
        final fetchedHubs = await hubsFuture;
        appLogger.d('Home timing: all library rows ${loadTimer.elapsedMilliseconds}ms');
        acceptingPartial = false;
        hubFetchCompleted = true;
        succeededServerIds.addAll(fetchedHubs.succeededServerIds);
        failedServerIds.addAll(fetchedHubs.failedServerIds);
        pendingObservations.addAll(fetchedHubs.observedItems);
        observedServerIds.addAll(fetchedHubs.succeededServerIds);
        cancelledServerIds.addAll(fetchedHubs.cancelledServerIds);
        if (isDisposed) return;

        if (fetchedHubs.succeededServerIds.isEmpty && _hubs.isNotEmpty) {
          appLogger.w('DiscoverProvider: hub pass failed on all servers; keeping previous hubs');
          _hubsState = DiscoverLoadState.loaded;
          _loadedHubServerIds = _authoritativeSucceededServerIds(
            fetchedHubs.succeededServerIds,
            fetchedHubs.failedServerIds,
            fetchedHubs.cancelledServerIds,
          );
          safeNotifyListeners();
          return;
        }
        if (fetchedHubs.succeededServerIds.isEmpty &&
            (fetchedHubs.cancelledServerIds.isNotEmpty || isProfileBinding())) {
          appLogger.d('DiscoverProvider: hub pass disrupted with no prior content; keeping loading state');
          return;
        }

        final filteredHubs = _filterDiscoverHubs(fetchedHubs.hubs);
        // A server can answer some libraries while another library times out.
        // A partial pass is not evidence that the missing rows were deleted.
        final disrupted = {...fetchedHubs.failedServerIds, ...fetchedHubs.cancelledServerIds};
        if (disrupted.isNotEmpty) {
          final keys = {for (final hub in filteredHubs) (hub.serverId, hub.libraryId, hub.identifier ?? hub.id)};
          for (final hub in _hubsWithoutHiddenLibraries(_hubs, _hiddenLibraries.hiddenLibraryKeys)) {
            final key = (hub.serverId, hub.libraryId, hub.identifier ?? hub.id);
            if (disrupted.contains(hub.serverId) && keys.add(key)) filteredHubs.add(hub);
          }
        }
        sortMediaHubsByLibraryOrder(filteredHubs, _libraries.libraries);

        appLogger.d('DiscoverProvider: ${_onDeck.length} on-deck items, ${filteredHubs.length} hubs');
        _replaceHubs(filteredHubs);
        ++expectedCommitRevision;
        _hubsState = DiscoverLoadState.loaded;
        _loadedHubServerIds = _authoritativeSucceededServerIds(
          fetchedHubs.succeededServerIds,
          fetchedHubs.failedServerIds,
          fetchedHubs.cancelledServerIds,
        );
        _hubsLoadedAt = _now();
        // Credit this committed pass so a push event landing moments later
        // defers to the cooldown's trailing edge instead of refetching.
        _libraryEventPacer.notePass();
        safeNotifyListeners();
      }

      // Commit the two independent surfaces as soon as each finishes. Waiting
      // for Continue Watching first held completed library rows hostage whenever
      // a server's resume/Next Up request was slow or stalled.
      await Future.wait([commitOnDeck(), commitHubs()]);
      if (isDisposed) return;
      settlePassOutcome();
    } catch (e) {
      if (isDisposed) return;
      outcome = isProfileBinding() ? DiscoverRefreshOutcome.cancelled : DiscoverRefreshOutcome.failed;
      appLogger.e('Failed to load discover content', error: e);
      final hadPriorContent = previousOnDeck.isNotEmpty || previousHubs.isNotEmpty;
      if (!hadPriorContent) {
        _errorMessage = e.toString();
        _onDeckState = DiscoverLoadState.error;
        _hubsState = DiscoverLoadState.error;
        safeNotifyListeners();
        return;
      }

      if (_commitRevision == expectedCommitRevision) {
        _replaceOnDeck(
          _withoutHiddenLibraries(previousOnDeck, _hiddenLibraries.hiddenLibraryKeys),
          hasMore: previousHasMoreContinueWatching,
          hasMoreNextUp: previousHasMoreNextUp,
        );
        _replaceHubs(_hubsWithoutHiddenLibraries(previousHubs, _hiddenLibraries.hiddenLibraryKeys));
        _loadedOnDeckServerIds = Set<String>.of(previousLoadedOnDeckServerIds);
        _loadedHubServerIds = Set<String>.of(previousLoadedHubServerIds);
        _onDeckState = previousOnDeckState;
        _hubsState = previousHubsState;
        _loadGeneration = previousLoadGeneration;
      } else {
        _filterCurrentContentForHiddenLibraries();
      }

      final hiddenServerIds = _serverIdsForLibraryKeys(_hiddenLibraries.hiddenLibraryKeys);
      if (!onDeckFetchCompleted) {
        _loadedOnDeckServerIds = {};
      } else {
        _loadedOnDeckServerIds = Set<String>.of(_loadedOnDeckServerIds)
          ..removeAll(failedServerIds)
          ..removeAll(cancelledServerIds);
      }
      if (!hubFetchCompleted) {
        _loadedHubServerIds = {};
      } else {
        _loadedHubServerIds = Set<String>.of(_loadedHubServerIds)
          ..removeAll(failedServerIds)
          ..removeAll(cancelledServerIds);
      }
      _loadedOnDeckServerIds = Set<String>.of(_loadedOnDeckServerIds)..removeAll(hiddenServerIds);
      _loadedHubServerIds = Set<String>.of(_loadedHubServerIds)..removeAll(hiddenServerIds);
      _errorMessage = null;
      _onDeckState = DiscoverLoadState.loaded;
      _hubsState = DiscoverLoadState.loaded;
      safeNotifyListeners();
    } finally {
      acceptingPartial = false;
      acceptingOnDeckPartial = false;
      _lastOutcome = outcome;
      if (passClearedExceptionBoundary && _commitRevision == expectedCommitRevision && !isDisposed) {
        _recordObservations(observation, pendingObservations, observedServerIds);
        final shelfItems = systemShelfPassToken;
        if (shelfItems != null) unawaited(_syncSystemShelf(shelfItems));
      }
    }
  }

  /// Fetch Continue Watching + hubs from [serverIds] only (servers that came
  /// online after the last full pass) and merge them into the loaded state.
  /// Failures keep the loaded state and leave the ids un-loaded, so the next
  /// status emission retries them.
  Future<void> _loadDeltaOnce(Set<String> serverIds) async {
    ++_contentRevision;
    // A full pass may have covered these ids while they sat in the queue.
    final ids = serverIds.difference(_fullyLoadedServerIds);
    final onDeckIds = ids.difference(_loadedOnDeckServerIds);
    final hubIds = ids.difference(_loadedHubServerIds);
    if (onDeckIds.isEmpty && hubIds.isEmpty) return;
    appLogger.d('DiscoverProvider: merging content from newly-online servers $ids (onDeck=$onDeckIds, hubs=$hubIds)');

    try {
      await _hiddenLibraries.ensureInitialized();
      if (isDisposed) return;

      final settings = await SettingsService.getInstance();
      if (isDisposed) return;
      final useGlobalHubs = settings.read(SettingsService.useGlobalHubs);
      final aggregation = _multiServer.aggregationService;

      final observation = _beginObservation();
      final revision = _contentRevision;
      final owner = KidsProfileService.instance.activeId;
      var acceptingOnDeckPartial = true;
      final hadOnDeck = _onDeck.isNotEmpty;
      final partialOnDeckCandidates = <String, MediaItem>{};
      final Future<OnDeckAggregationResult?> onDeckFuture = onDeckIds.isEmpty
          ? Future<OnDeckAggregationResult?>.value()
          : aggregation.getOnDeckFromAllServers(
              limit: _continueWatchingProbeLimit,
              splitRows: true,
              includeProgress: _progressFilter,
              hiddenLibraryKeys: _hiddenLibraries.hiddenLibraryKeys,
              selectedSourceLibraryKeys: _hiddenLibraries.selectedSourceLibraries,
              serverIds: onDeckIds,
              onPartialLibrary: (result) {
                if (!acceptingOnDeckPartial ||
                    isDisposed ||
                    isProfileBinding() ||
                    revision != _contentRevision ||
                    owner != KidsProfileService.instance.activeId) {
                  return;
                }
                if (!hadOnDeck && _publishPartialOnDeck(result, partialOnDeckCandidates)) safeNotifyListeners();
              },
            );
      final Future<HubAggregationResult?> hubsFuture = hubIds.isEmpty
          ? Future<HubAggregationResult?>.value()
          : aggregation.getHubsFromAllServers(
              limit: _previewLimit,
              hiddenLibraryKeys: _hiddenLibraries.hiddenLibraryKeys,
              useGlobalHubs: useGlobalHubs,
              includePlaybackHubs: false,
              serverIds: hubIds,
            );

      final freshOnDeck = await onDeckFuture;
      acceptingOnDeckPartial = false;
      final freshHubs = await hubsFuture;
      if (isDisposed ||
          isProfileBinding() ||
          revision != _contentRevision ||
          owner != KidsProfileService.instance.activeId) {
        return;
      }
      // Staged, not recorded here: the merge below can still throw, and the
      // catch keeps the previous rows. Suppressing patches against rows that
      // were then discarded would strand an older snapshot on screen.
      final pendingObservations = <({MediaItem item, String? clientScope})>[];
      final observedServerIds = <String>{};

      if (freshOnDeck != null) {
        final hadMore = _hasMoreContinueWatching;
        final hadMoreNext = _hasMoreNextUp;
        final mergedOnDeck = await aggregation.mergeContinueWatching(
          _onDeck,
          freshOnDeck.items,
          limit: _continueWatchingProbeLimit,
          splitRows: true,
        );
        if (isDisposed ||
            isProfileBinding() ||
            revision != _contentRevision ||
            owner != KidsProfileService.instance.activeId) {
          return;
        }
        _applyOnDeck(_excludingHiddenLibraries(mergedOnDeck));
        // The stored list is already trimmed, so the merge can't see old items
        // past the cap — a previously-true "more" affordance stays true.
        if (hadMore) _hasMoreContinueWatching = true;
        if (hadMoreNext) _hasMoreNextUp = true;
        _loadedOnDeckServerIds = {..._loadedOnDeckServerIds, ...freshOnDeck.succeededServerIds}
          ..removeAll(freshOnDeck.failedServerIds)
          ..removeAll(freshOnDeck.cancelledServerIds);
        // No _loadGeneration bump: a delta behaves like the background Continue
        // Watching refresh (the hero clamps instead of resetting).
      }

      if (freshHubs != null) {
        final succeededHubIds = freshHubs.succeededServerIds;
        final mergedHubs = [
          ..._hubs.where((hub) => hub.serverId == null || !succeededHubIds.contains(hub.serverId)),
          ..._filterDiscoverHubs(freshHubs.hubs),
        ];
        sortMediaHubsByLibraryOrder(mergedHubs, _libraries.libraries);
        _replaceHubs(mergedHubs);
        _loadedHubServerIds = {..._loadedHubServerIds, ...succeededHubIds}
          ..removeAll(freshHubs.failedServerIds)
          ..removeAll(freshHubs.cancelledServerIds);
      }

      if (freshOnDeck != null) {
        pendingObservations.addAll(freshOnDeck.observedItems);
        observedServerIds.addAll(freshOnDeck.succeededServerIds);
      }
      if (freshHubs != null) {
        pendingObservations.addAll(freshHubs.observedItems);
        observedServerIds.addAll(freshHubs.succeededServerIds);
      }
      _recordObservations(observation, pendingObservations, observedServerIds);

      appLogger.d('DiscoverProvider: ${_onDeck.length} on-deck items, ${_hubs.length} hubs after merging $ids');
      safeNotifyListeners();
      unawaited(_syncSystemShelf(_onDeck));
    } catch (e) {
      if (isDisposed) return;
      // Keep the loaded state — stale rows beat an error flash.
      appLogger.w('DiscoverProvider: delta load failed for $ids', error: e);
    }
  }

  /// Playback-progress hubs duplicate the top Continue Watching row.
  List<MediaHub> _filterDiscoverHubs(List<MediaHub> hubs) {
    return hubs.where((hub) {
      final hubId = hub.identifier?.toLowerCase() ?? '';
      final title = hub.title.toLowerCase();
      return !hubId.contains('ondeck') &&
          !hubId.contains('continue') &&
          !hubId.contains('nextup') &&
          !title.contains('continue watching') &&
          !title.contains('on deck') &&
          !title.contains('next up');
    }).toList();
  }

  Set<String> _authoritativeSucceededServerIds(
    Set<String> succeededServerIds,
    Set<String> failedServerIds,
    Set<String> cancelledServerIds,
  ) {
    return Set<String>.of(succeededServerIds)
      ..removeAll(failedServerIds)
      ..removeAll(cancelledServerIds);
  }

  List<MediaItem> _withoutHiddenLibraries(List<MediaItem> items, Set<String> hiddenLibraryKeys) {
    if (hiddenLibraryKeys.isEmpty && !_hiddenLibraries.hasSourceSelection) return items;
    return items.where((item) {
      final libraryKey = item.libraryGlobalKey;
      return _hiddenLibraries.includesSource(item) && (libraryKey == null || !hiddenLibraryKeys.contains(libraryKey));
    }).toList();
  }

  List<MediaItem> _excludingHiddenLibraries(List<MediaItem> items) {
    final hidden = _hiddenLibraries.hiddenLibraryKeys;
    if (hidden.isEmpty) return items;
    return items.where((item) => item.libraryGlobalKey == null || !hidden.contains(item.libraryGlobalKey)).toList();
  }

  List<MediaHub> _hubsWithoutHiddenLibraries(List<MediaHub> hubs, Set<String> hiddenLibraryKeys) {
    if (hiddenLibraryKeys.isEmpty && !_hiddenLibraries.hasSourceSelection) return hubs;
    final filteredHubs = <MediaHub>[];
    for (final hub in hubs) {
      final filteredItems = hub.items.where((item) {
        var libraryKey = item.libraryGlobalKey;
        final libraryId = item.libraryId;
        final serverId = item.serverId ?? hub.serverId;
        if (libraryKey == null && libraryId != null && serverId != null) {
          libraryKey = buildGlobalKey(ServerId(serverId), libraryId);
        }
        final scoped = item.copyWith(serverId: serverId, libraryId: libraryId ?? hub.libraryId);
        return _hiddenLibraries.includesSource(scoped) &&
            (libraryKey == null || !hiddenLibraryKeys.contains(libraryKey));
      }).toList();
      if (filteredItems.isNotEmpty) {
        filteredHubs.add(
          filteredItems.length == hub.items.length
              ? hub
              : hub.copyWith(items: filteredItems, size: filteredItems.length),
        );
      }
    }
    return filteredHubs;
  }

  Set<String> _serverIdsForLibraryKeys(Set<String> libraryKeys) {
    final serverIds = <String>{};
    for (final key in libraryKeys) {
      final parsed = parseGlobalKey(key);
      if (parsed != null) serverIds.add(parsed.serverId);
    }
    return serverIds;
  }

  void _filterCurrentContentForHiddenLibraries() {
    final hiddenLibraryKeys = _hiddenLibraries.hiddenLibraryKeys;
    final filteredOnDeck = _withoutHiddenLibraries(_onDeck, hiddenLibraryKeys);
    if (filteredOnDeck.length != _onDeck.length) {
      _replaceOnDeck(filteredOnDeck, hasMore: _hasMoreContinueWatching);
    }
    final filteredHubs = _hubsWithoutHiddenLibraries(_hubs, hiddenLibraryKeys);
    if (!listEquals(filteredHubs, _hubs)) {
      _replaceHubs(filteredHubs);
    }
  }

  /// Background refresh of Continue Watching only. Mutations require a trailing
  /// pass; passive lifecycle refreshes can share work already in progress.
  Future<void> refreshContinueWatching({bool coalesce = false}) {
    if (!coalesce) _lastContinueWatchingRefresh = null;
    final active = _continueWatchingRefreshFuture;
    if (active != null) {
      if (!coalesce) _continueWatchingRefreshQueued = true;
      return active;
    }
    if (coalesce && _loadCoordinator.isFullActive) {
      return _loadCoordinator.inFlight ?? Future<void>.value();
    }
    if (coalesce &&
        !isProfileBinding() &&
        _continueWatchingFreshScope == _continueWatchingScope() &&
        _lastContinueWatchingRefresh != null &&
        DateTime.now().difference(_lastContinueWatchingRefresh!) < const Duration(seconds: 30)) {
      return Future<void>.value();
    }
    late final Future<void> refresh;
    refresh = _runContinueWatchingRefreshes().whenComplete(() {
      if (identical(_continueWatchingRefreshFuture, refresh)) {
        _continueWatchingRefreshFuture = null;
      }
    });
    _continueWatchingRefreshFuture = refresh;
    return refresh;
  }

  Future<void> _runContinueWatchingRefreshes() async {
    do {
      _continueWatchingRefreshQueued = false;
      // A reconnect can start a Home delta at the same time that a resume or
      // watch event requests this shelf. Avoid running two expensive library
      // fan-outs concurrently; the follow-up still observes actions that landed
      // after the Home pass started.
      while (true) {
        final active = _loadCoordinator.inFlight;
        if (active == null) break;
        await active;
        if (isDisposed) return;
      }
      await _refreshContinueWatchingOnce();
    } while (_continueWatchingRefreshQueued && !isDisposed);
  }

  Future<void> _refreshContinueWatchingOnce() async {
    try {
      if (isProfileBinding() || !_multiServer.hasConnectedServers) return;
      final revision = _contentRevision;
      final hiddenKeys = Set<String>.of(_hiddenLibraries.hiddenLibraryKeys);
      final freshnessScope = _continueWatchingScope();
      final observation = _beginObservation();
      final completedLibraries = <String>{};
      final previousOnDeck = List<MediaItem>.of(_onDeck);
      final partialOnDeckCandidates = <String, MediaItem>{};
      final owner = KidsProfileService.instance.activeId;
      var acceptingPartial = true;
      final fetched = await _multiServer.aggregationService.getOnDeckFromAllServers(
        limit: _continueWatchingProbeLimit,
        splitRows: true,
        includeProgress: _progressFilter,
        hiddenLibraryKeys: hiddenKeys,
        selectedSourceLibraryKeys: _hiddenLibraries.selectedSourceLibraries,
        onPartialLibrary: (result) {
          if (!acceptingPartial ||
              isDisposed ||
              isProfileBinding() ||
              revision != _contentRevision ||
              owner != KidsProfileService.instance.activeId) {
            return;
          }
          if (result.complete) completedLibraries.add(buildGlobalKey(ServerId(result.serverId), result.libraryId));
          if (previousOnDeck.isEmpty && _publishPartialOnDeck(result, partialOnDeckCandidates)) safeNotifyListeners();
        },
      );
      acceptingPartial = false;
      if (isDisposed) return;
      if (revision != _contentRevision) {
        // A newer mutation landed while this was in flight, so these rows are
        // discarded — recording them would suppress patches against data the
        // user never sees.
        _continueWatchingRefreshQueued = true;
        return;
      }
      _loadedOnDeckServerIds = _authoritativeSucceededServerIds(
        fetched.succeededServerIds,
        fetched.failedServerIds,
        fetched.cancelledServerIds,
      );
      if (fetched.succeededServerIds.isEmpty) {
        safeNotifyListeners();
        return;
      }
      final items = await _retainFailedOnDeckLibraries(
        _multiServer.aggregationService,
        fetched,
        completedLibraries,
        previousItems: previousOnDeck,
        limit: _continueWatchingProbeLimit,
      );
      if (isDisposed ||
          isProfileBinding() ||
          revision != _contentRevision ||
          owner != KidsProfileService.instance.activeId) {
        return;
      }
      _applyOnDeck(_excludingHiddenLibraries(items));
      if (fetched.failedServerIds.isEmpty &&
          fetched.cancelledServerIds.isEmpty &&
          freshnessScope == _continueWatchingScope()) {
        _markContinueWatchingFresh();
      }
      _recordObservations(observation, fetched.observedItems, fetched.succeededServerIds);
      safeNotifyListeners();
      unawaited(_syncSystemShelf(_onDeck));
    } catch (e) {
      appLogger.w('Failed to refresh Continue Watching', error: e);
    }
  }

  bool _publishPartialOnDeck(OnDeckLibraryResult result, Map<String, MediaItem> candidates) {
    final libraryKey = buildGlobalKey(ServerId(result.serverId), result.libraryId);
    final selected = _hiddenLibraries.selectedSourceLibraries;
    if (_hiddenLibraries.hiddenLibraryKeys.contains(libraryKey) ||
        (selected != null && !selected.contains(libraryKey))) {
      return false;
    }
    if (result.complete) {
      candidates.removeWhere((_, item) => item.serverId == result.serverId && item.libraryId == result.libraryId);
    }
    for (final item in result.items) {
      candidates[item.globalKey] = item;
    }
    // Keep the candidate pool independent of the trimmed, rendered preview.
    final rows = orderHomeProgress(candidates.values.where(showHomeProgress).toList());
    final hadMore = _hasMoreContinueWatching;
    final hadMoreNext = _hasMoreNextUp;
    _applyOnDeck(rows);
    if (hadMore) _hasMoreContinueWatching = true;
    if (hadMoreNext) _hasMoreNextUp = true;
    return true;
  }

  Future<List<MediaItem>> _retainFailedOnDeckLibraries(
    DataAggregationService aggregation,
    OnDeckAggregationResult fetched,
    Set<String> completedLibraries, {
    List<MediaItem> previousItems = const [],
    int? limit,
  }) async {
    final disrupted = {...fetched.failedServerIds, ...fetched.cancelledServerIds};
    if (disrupted.isEmpty) return fetched.items;
    // A fast partial result may temporarily fill the preview and evict a slow
    // library's rows. Retain from the pre-refresh snapshot as well as current
    // rows, so a later failure cannot make that eviction permanent.
    final candidates = <String, MediaItem>{
      for (final item in previousItems) item.globalKey: item,
      for (final item in _onDeck) item.globalKey: item,
    }.values.toList();
    final retained = _withoutHiddenLibraries(candidates, _hiddenLibraries.hiddenLibraryKeys).where((item) {
      if (!disrupted.contains(item.serverId)) return false;
      final library = item.libraryGlobalKey;
      return library == null || !completedLibraries.contains(library);
    }).toList();
    // The fetch already applied ordering, deduplication, and limits. If a
    // partial failure left no additional old items to retain, merging it with
    // itself repeats identity lookups (and their timeout) without changing
    // the result.
    final fetchedKeys = {for (final item in fetched.items) item.globalKey};
    if (retained.every((item) => fetchedKeys.contains(item.globalKey))) return fetched.items;
    return aggregation.mergeContinueWatching(fetched.items, retained, limit: limit, splitRows: true);
  }

  /// The full unlimited Continue Watching list for the hub's load-more path.
  Future<List<MediaItem>> loadAllContinueWatching() async {
    if (!_multiServer.hasConnectedServers) return const [];
    await _hiddenLibraries.ensureInitialized();
    if (isDisposed) return const [];
    final observation = _beginObservation();
    final completedLibraries = <String>{};
    final fetched = await _multiServer.aggregationService.getOnDeckFromAllServers(
      splitRows: true,
      includeProgress: _progressFilter,
      hiddenLibraryKeys: _hiddenLibraries.hiddenLibraryKeys,
      selectedSourceLibraryKeys: _hiddenLibraries.selectedSourceLibraries,
      onPartialLibrary: (result) {
        if (result.complete) completedLibraries.add(buildGlobalKey(ServerId(result.serverId), result.libraryId));
      },
    );
    // "View All" renders through the same overlay as the row it expands, so
    // it has to reconcile too or the stale patch simply reappears there.
    _recordObservations(observation, fetched.observedItems, fetched.succeededServerIds);
    final items = await _retainFailedOnDeckLibraries(_multiServer.aggregationService, fetched, completedLibraries);
    return items.where(showHomeProgress).toList();
  }

  /// Refetch a single item (post-edit refresh from a hub row) through its
  /// source server and swap it into whichever lists contain that qualified
  /// identity.
  Future<void> updateItem(MediaItem source) async {
    final serverId = source.serverId;
    if (serverId == null) return;

    try {
      final updated = await _multiServer.getClientForServer(ServerId(serverId))?.fetchItem(source.id);
      if (updated == null || isDisposed) return;
      _updateItemInLists(source.globalKey, updated);
      safeNotifyListeners();
    } catch (_) {
      // Silently fail — the item will refresh on the next full reload.
    }
  }

  void _updateItemInLists(String sourceGlobalKey, MediaItem updatedItem) {
    // MediaBrowser's single-item response may omit the library context that
    // Home attached when loading the shelf. Losing it makes the selected-source
    // filter hide the refreshed item until the next full Home reload.
    MediaItem preserveShelfContext(MediaItem previous) {
      if ((updatedItem.libraryId != null || previous.libraryId == null) &&
          (updatedItem.libraryTitle != null || previous.libraryTitle == null) &&
          (updatedItem.addedAt != null || previous.addedAt == null)) {
        return updatedItem;
      }
      return updatedItem.copyWith(
        libraryId: updatedItem.libraryId ?? previous.libraryId,
        libraryTitle: updatedItem.libraryTitle ?? previous.libraryTitle,
        addedAt: updatedItem.addedAt ?? previous.addedAt,
      );
    }

    final onDeckIndex = _onDeck.indexWhere((item) => item.globalKey == sourceGlobalKey);
    if (onDeckIndex != -1) {
      final previous = _onDeck[onDeckIndex];
      final refreshed = preserveShelfContext(previous);
      final progressMetadata = {
        for (final key in [homeProgressRoleKey, homeProgressRankKey, homeProgressStreamKey])
          if (previous.raw?[key] case final value?) key: value,
      };
      final preserved = progressMetadata.isEmpty
          ? refreshed
          : refreshed.copyWith(raw: {...?refreshed.raw, ...progressMetadata});
      _replaceOnDeck(List.of(_onDeck)..[onDeckIndex] = preserved, hasMore: _hasMoreContinueWatching);
    }

    List<MediaHub>? updatedHubs;
    for (var i = 0; i < _hubs.length; i++) {
      final hub = _hubs[i];
      final itemIndex = hub.items.indexWhere((item) => item.globalKey == sourceGlobalKey);
      if (itemIndex != -1) {
        final newItems = List<MediaItem>.from(hub.items);
        newItems[itemIndex] = preserveShelfContext(hub.items[itemIndex]);
        (updatedHubs ??= List.of(_hubs))[i] = hub.copyWith(items: newItems);
      }
    }
    if (updatedHubs != null) _replaceHubs(updatedHubs);
  }

  // Keep separate budgets even in combined mode so resume items cannot crowd
  // every Next Up episode out of the merged shelf.
  void _applyOnDeck(List<MediaItem> fetched) {
    if (_progressFilter case final include?) fetched = fetched.where(include).toList();
    final resumeCount = fetched.where((item) => !isHomeNextUp(item)).length;
    final nextCount = fetched.where(isHomeNextUp).length;
    _replaceOnDeck(
      limitHomeProgressRows(fetched, _previewLimit, split: true),
      hasMore: resumeCount > _previewLimit || (!_splitHomeProgress && nextCount > _previewLimit),
      hasMoreNextUp: _splitHomeProgress && nextCount > _previewLimit,
    );
  }

  void _replaceOnDeck(List<MediaItem> onDeck, {required bool hasMore, bool? hasMoreNextUp}) {
    _onDeck = onDeck;
    _hasMoreContinueWatching = hasMore;
    if (hasMoreNextUp != null) _hasMoreNextUp = hasMoreNextUp;
    ++_commitRevision;
  }

  void _replaceHubs(List<MediaHub> hubs) {
    _hubs = hubs;
    ++_commitRevision;
    final kids = KidsProfileService.instance;
    final owner = profileId;
    if (owner != null && kids.isActiveKids && kids.activeId == owner) {
      unawaited(kids.queueFamilyReview(owner, hubs.expand((hub) => hub.items))
          .catchError((Object _) => appLogger.w('Could not save Kids review queue')));
    }
  }

  // --- Event reactions -----------------------------------------------------

  /// Watch on-deck items and their parent shows/seasons (an episode's watch
  /// flip changes what Continue Watching should show for its series).
  Set<String>? get _watchedIds => hierarchicalEventIds(_onDeck);

  Set<String>? get _watchedGlobalKeys => hierarchicalEventGlobalKeys(_onDeck);

  void _onWatchStateChanged(WatchStateEvent event) {
    _lastContinueWatchingRefresh = null;
    if (event.changeType == WatchStateChangeType.progressUpdate && event.isNowWatched != true) {
      final viewOffset = event.viewOffset;
      final index = _onDeck.indexWhere((item) => item.globalKey == event.globalKey);
      if (viewOffset != null && index != -1 && _onDeck[index].viewOffsetMs != viewOffset) {
        _replaceOnDeck(
          List.of(_onDeck)..[index] = _onDeck[index].copyWith(viewOffsetMs: viewOffset),
          hasMore: _hasMoreContinueWatching,
        );
        safeNotifyListeners();
        unawaited(_syncSystemShelf(_onDeck));
      }
      return;
    }

    final serverId = event.serverId.value;
    if (event.changeType == WatchStateChangeType.removedFromContinueWatching) {
      _evictFromOnDeck((item) => item.serverId == serverId && item.id == event.itemId);
    } else if (event.changeType == WatchStateChangeType.watched ||
        (event.changeType == WatchStateChangeType.progressUpdate && event.isNowWatched == true)) {
      // Finished items have no business in Continue Watching, so drop the row
      // now instead of waiting a round trip for the refetch below to confirm
      // it. Marking a season or show watched takes its on-deck episode with
      // it, matching the parent-aware filter this subscription uses — the
      // series' successor comes back from the refetch.
      _evictFromOnDeck(
        (item) =>
            item.serverId == serverId &&
            (item.id == event.itemId || item.parentId == event.itemId || item.grandparentId == event.itemId),
      );
    }
    unawaited(refreshContinueWatching());
  }

  void _evictFromOnDeck(bool Function(MediaItem item) matches) {
    final remaining = _onDeck.where((item) => !matches(item)).toList();
    if (remaining.length == _onDeck.length) return;
    _replaceOnDeck(remaining, hasMore: _hasMoreContinueWatching);
    safeNotifyListeners();
    unawaited(_syncSystemShelf(_onDeck));
  }

  /// Everything on screen: the Continue Watching row plus every hub row.
  Iterable<MediaItem> get _visibleItems => _onDeck.followedBy(_hubs.expand((hub) => hub.items));

  /// Deletions can affect any visible list, so the filter covers on-deck and
  /// hub items plus their parents (a deleted season/show takes its visible
  /// episodes with it).
  Set<String>? get _deletionIds => hierarchicalEventIds(_visibleItems);

  Set<String>? get _deletionGlobalKeys => hierarchicalEventGlobalKeys(_visibleItems);

  void _onDeletion(DeletionEvent event) {
    // On-deck and hubs are server-backed: a download-only deletion leaves the
    // server item in place, so it must not evict anything here.
    if (event.isDownloadOnly) return;
    _lastContinueWatchingRefresh = null;

    // Scoped to the emitting server: backend-native ids (Plex rating keys are
    // small sequential integers) routinely collide across servers, and push
    // removals made this an automated event.
    bool affected(MediaItem item) =>
        item.serverId == event.serverId.value &&
        (item.id == event.itemId || item.parentId == event.itemId || item.grandparentId == event.itemId);

    var changed = false;
    final remainingOnDeck = _onDeck.where((item) => !affected(item)).toList();
    if (remainingOnDeck.length != _onDeck.length) {
      _replaceOnDeck(remainingOnDeck, hasMore: _hasMoreContinueWatching);
      changed = true;
    }
    List<MediaHub>? updatedHubs;
    for (var i = 0; i < _hubs.length; i++) {
      final hub = _hubs[i];
      final newItems = hub.items.where((item) => !affected(item)).toList();
      if (newItems.length != hub.items.length) {
        (updatedHubs ??= List.of(_hubs))[i] = hub.copyWith(items: newItems);
      }
    }
    if (updatedHubs != null) {
      _replaceHubs(updatedHubs);
      changed = true;
    }
    if (changed) safeNotifyListeners();
    if (event.origin == DeletionOrigin.local) {
      unawaited(refreshContinueWatching());
    }
  }

  void _onHiddenLibrariesChanged() {
    final currentKeys = _hiddenLibraries.hiddenLibraryKeys;
    final selected = _hiddenLibraries.selectedSourceLibraries;
    if (setEquals(currentKeys, _lastSeenHiddenKeys) && setEquals(selected, _lastSeenSelectedKeys)) {
      return;
    }
    _lastSeenHiddenKeys = Set.of(currentKeys);
    _lastSeenSelectedKeys = selected;
    unawaited(load());
  }

  void _onLibrariesChanged() {
    final currentKeys = _libraryOrderKeys();
    if (listEquals(currentKeys, _lastSeenLibraryOrderKeys)) return;
    _lastSeenLibraryOrderKeys = currentKeys;
    if (_hubs.isEmpty) return;

    final sortedHubs = List<MediaHub>.from(_hubs);
    if (!sortMediaHubsByLibraryOrder(sortedHubs, _libraries.libraries)) return;
    _replaceHubs(sortedHubs);
    safeNotifyListeners();
  }

  List<String> _libraryOrderKeys() => [for (final library in _libraries.libraries) library.globalKey];

  // --- Platform launcher shelf ----------------------------------------------

  /// Sync Continue Watching to the platform launcher shelf. Rapid updates
  /// coalesce: a sync that arrives while one is in flight queues exactly one
  /// follow-up pass with the latest items.
  Future<void> _syncSystemShelf(List<MediaItem> onDeck) async {
    onDeck = _withoutHiddenLibraries(
      onDeck,
      _hiddenLibraries.hiddenLibraryKeys,
    ).allowedForProfile(continueWatching: true).where(showHomeProgress).toList();
    if (isDisposed) return;
    final owner = profileId;
    if (owner == null) return;
    _pendingSystemShelfItems = List<MediaItem>.unmodifiable(onDeck);
    if (_systemShelfSyncFuture != null) {
      await _systemShelfSyncFuture;
      return;
    }

    final syncFuture = _drainSystemShelfSyncQueue();
    _systemShelfSyncFuture = syncFuture;
    await syncFuture;
  }

  Future<void> _drainSystemShelfSyncQueue() async {
    final owner = profileId;
    if (owner == null) return;
    try {
      while (_pendingSystemShelfItems != null) {
        final onDeck = _pendingSystemShelfItems!;
        _pendingSystemShelfItems = null;
        if (isDisposed) return;

        try {
          // tvOS pulls Continue Watching itself; hand the Top Shelf extension
          // the current online server sources before publishing items.
          final sourcesOverride = _syncServerSourcesOverride;
          final syncOverride = _syncSystemShelfOverride;
          if (sourcesOverride != null) {
            await sourcesOverride(owner, _onlineShelfSourceClients());
          } else if (syncOverride == null) {
            await SystemShelfService().syncServerSources(owner, _onlineShelfSourceClients());
          }
          if (isDisposed) return;
          if (syncOverride != null) {
            await syncOverride(owner, onDeck);
            continue;
          }
          final settings = await SettingsService.getInstance();
          if (isDisposed) return;
          final syncableOnDeck = onDeck
              .where((item) {
                final serverId = item.serverId;
                return serverId != null && _multiServer.getClientForServer(ServerId(serverId)) != null;
              })
              .toList(growable: false);
          await SystemShelfService().syncFromContinueWatching(
            owner,
            syncableOnDeck,
            _clientForShelfItem,
            hideSpoilers: settings.read(SettingsService.hideSpoilers),
          );
        } catch (e) {
          appLogger.w('Failed to sync system shelf', error: e);
        }
      }
    } finally {
      if (!isDisposed) _systemShelfSyncFuture = null;
    }
  }

  MediaServerClient _clientForShelfItem(ServerId serverId) {
    final direct = _multiServer.getClientForServer(serverId);
    if (direct != null) return direct;
    throw Exception('No owning client available for $serverId');
  }

  List<MediaServerClient> _onlineShelfSourceClients() =>
      _multiServer.serverManager.visibleOnlineClients.values.toList(growable: false);

  @override
  void dispose() {
    KidsProfileService.instance.removeListener(_onKidsPolicyChanged);
    _multiServer.removeOnlineServersListener(syncToOnlineServers);
    _hiddenLibraries.removeListener(_onHiddenLibrariesChanged);
    _libraries.removeListener(_onLibrariesChanged);
    _watchStateSubscription?.cancel();
    _watchStateSubscription = null;
    _deletionSubscription?.cancel();
    _deletionSubscription = null;
    _libraryEventSubscription?.cancel();
    _libraryEventSubscription = null;
    _libraryEventPacer.dispose();
    _loadCoordinator.dispose();
    _pendingSystemShelfItems = null;
    super.dispose();
  }
}

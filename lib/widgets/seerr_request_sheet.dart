import 'dart:async';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:provider/provider.dart';

import '../focus/dpad_navigator.dart';
import '../focus/focusable_button.dart';
import '../i18n/strings.g.dart';
import '../providers/seerr_requests_provider.dart';
import '../media/media_kind.dart';
import '../models/seerr/seerr_details.dart';
import '../models/seerr/seerr_media.dart';
import '../models/seerr/seerr_public_settings.dart';
import '../models/seerr/seerr_request.dart';
import '../models/seerr/seerr_session.dart';
import '../models/seerr/seerr_service.dart';
import '../models/catalog/catalog_item.dart';
import '../providers/seerr_account_provider.dart';
import '../services/catalog/seerr_catalog_source.dart';
import '../services/seerr/seerr_constants.dart';
import '../services/seerr/seerr_client.dart';
import '../services/seerr/seerr_exceptions.dart';
import '../services/storage_service.dart';
import '../services/kids_profile_service.dart';
import '../utils/app_logger.dart';
import '../utils/dialogs.dart';
import '../utils/error_dialog.dart';
import '../utils/platform_detector.dart';
import 'app_icon.dart';
import 'app_menu.dart';
import 'dialog_action_button.dart';
import 'loading_indicator_box.dart';
import 'focusable_list_tile.dart';
import 'overlay_sheet.dart';
import 'tv_surface.dart';
import 'stat_chip.dart';

/// Why the sheet closed itself; a caller surfaces it on its own scaffold
/// since the sheet is unmounting.
enum SeerrRequestSheetClose {
  submitted,

  /// The signed-in user lost permission to request this kind while open.
  permissionRevoked,
}

/// Open the Seerr request sheet for a title. Pops with a success snackbar
/// once the request is submitted, or an error snackbar when the sheet had to
/// close because the user's request permission went away.
Future<void> showSeerrRequestSheet(
  BuildContext context, {
  required SeerrCatalogSource source,
  required MediaKind kind,
  required int tmdbId,
  required String title,
  bool alreadyRequested = false,
  CatalogItem? availabilityItem,
  StorageService? availabilityStorage,
}) async {
  final storage = availabilityStorage ?? context.read<StorageService?>();
  final profile = availabilityItem == null ? null : storage?.getActiveProfileId();
  final account = context.read<SeerrAccountProvider?>();
  final close = await OverlaySheetController.showAdaptive<SeerrRequestSheetClose>(
    context,
    tvLayout: kind == MediaKind.movie || alreadyRequested ? TvSurfaceLayout.compact : TvSurfaceLayout.workspace,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => SeerrRequestSheet(source: source, kind: kind, tmdbId: tmdbId, title: title),
  );
  if (close == SeerrRequestSheetClose.permissionRevoked && context.mounted) {
    await showErrorDialog(context, t.seerr.permissionRevoked);
  } else if (close == SeerrRequestSheetClose.submitted && context.mounted) {
    ScaffoldMessenger.maybeOf(context)?.showSnackBar(SnackBar(content: Text(t.seerr.requestSubmitted)));
    if (availabilityItem != null && storage != null && profile != null &&
        storage.getActiveProfileId() == profile && !KidsProfileService.instance.isKids(profile) &&
        (account == null || identical(account.catalogClient, source.client))) {
      try {
        await storage.setAvailabilityWatch(profile, availabilityItem, true);
      } catch (error) {
        appLogger.w('Could not save request availability watch', error: error);
        if (context.mounted) await showErrorDialog(context, t.seerr.watchFailed);
      }
    }
    if (!context.mounted) return;
    final requests = context.read<SeerrRequestsProvider?>();
    if (requests != null) unawaited(requests.refresh());
  }
}

/// The full Seerr request flow, mirroring the web UI: per-season selection
/// with availability states, a 4K toggle, and the advanced destination
/// pickers — every section gated by the same instance settings and user
/// permissions Seerr itself checks.
class SeerrRequestSheet extends StatefulWidget {
  final SeerrCatalogSource source;
  final MediaKind kind;
  final int tmdbId;
  final String title;

  const SeerrRequestSheet({
    super.key,
    required this.source,
    required this.kind,
    required this.tmdbId,
    required this.title,
  });

  @override
  State<SeerrRequestSheet> createState() => _SeerrRequestSheetState();
}

class _SeerrRequestSheetState extends State<SeerrRequestSheet> {
  static const _largeRequestThreshold = 30;

  bool _loading = true;
  bool _loadFailed = false;

  SeerrPublicSettings? _settings;
  SeerrMediaInfo? _mediaInfo;

  /// TV only: requestable seasons (specials and empty seasons dropped).
  List<SeerrSeason> _seasons = const [];
  final Set<int> _selectedSeasons = {};
  final Map<int, List<int>> _selectedEpisodes = {};
  List<FocusNode> _seasonFocusNodes = const [];
  List<FocusNode> _episodeFocusNodes = const [];
  final _seasonListFocus = FocusScopeNode(
    debugLabel: 'seerr_season_list',
    directionalTraversalEdgeBehavior: TraversalEdgeBehavior.parentScope,
    traversalEdgeBehavior: TraversalEdgeBehavior.parentScope,
  );
  late final FocusNode _requestButtonFocusNode;
  final _nextEpisodeFocus = FocusNode(debugLabel: 'seerr_next_episode');
  final _nextFiveFocus = FocusNode(debugLabel: 'seerr_next_five_episodes');
  bool _selectingPreset = false;
  String? _presetError;

  bool _is4k = false;

  /// TV only: the TMDB anime keyword is present, so Seerr routes the series
  /// to the Sonarr instance's anime defaults (profile, folder, language,
  /// tags) and the sheet must seed its overrides from those.
  bool _isAnime = false;

  /// Advanced options (REQUEST_ADVANCED): all configured instances of the
  /// matching service; the pickers filter by the 4K toggle.
  List<SeerrServiceInstance> _allServers = const [];
  SeerrServiceInstance? _server;
  SeerrServiceDetail? _serverDetail;
  bool _serverDetailLoading = false;

  /// Bumped on every destination adoption (including null and the 4K
  /// round-trip). A detail load that lands for an older generation is
  /// dropped outright: an id-only check would let A→B→A or 4K on→off apply
  /// the first A response over the second's in-flight load.
  int _serverSelectionGeneration = 0;
  int? _profileId;
  String? _rootFolder;
  int? _languageProfileId;

  /// Null until the service detail reports the instance's default tags; a
  /// null is omitted from the payload so Seerr applies its own defaults.
  List<int>? _tags;
  bool _tagsExpanded = false;

  bool _submitting = false;
  String? _errorText;

  /// The sheet never retargets selections or an in-flight write to a new
  /// account client, even if that replacement is already connected.
  SeerrAccountProvider? _account;
  bool get _connected => _account == null || identical(_account!.catalogClient, widget.source.client);

  /// The permission mask the sheet's state was last reconciled against, so
  /// a grant or revocation while open is applied as a transition (servers
  /// loaded, 4K/destination reset) rather than re-derived from scratch.
  int? _reconciledPermissions;
  bool _closing = false;
  int _authorityGeneration = 0;
  int _serverListGeneration = 0;
  final FocusNode _variantFocusNode = FocusNode(debugLabel: 'seerr_variant');
  final FocusNode _advancedFocusNode = FocusNode(debugLabel: 'seerr_advanced');

  bool get _isMovie => widget.kind == MediaKind.movie;
  bool get _tvShow => !_isMovie && PlatformDetector.isTV();
  bool get _wideTvShow => _tvShow && MediaQuery.sizeOf(context).width >= 520;

  int get _permissions => widget.source.client.session.permissions;

  bool get _advancedAllowed => seerrHasPermission(_permissions, [SeerrPermission.requestAdvanced]);

  bool get _can4k {
    final settings = _settings;
    if (settings == null) return false;
    final enabled = _isMovie ? settings.movie4kEnabled : settings.series4kEnabled;
    return enabled &&
        seerrHasPermission(_permissions, [
          SeerrPermission.request4k,
          _isMovie ? SeerrPermission.request4kMovie : SeerrPermission.request4kTv,
        ]);
  }

  bool get _partialSeasons => _settings?.partialRequestsEnabled ?? true;
  bool get _canChooseEpisodes => !_isMovie && _settings?.supportsEpisodeRequests == true;

  List<SeerrServiceInstance> get _serversForVariant => [..._allServers.where((s) => s.is4k == _is4k)];

  @override
  void initState() {
    super.initState();
    _requestButtonFocusNode = FocusNode(debugLabel: 'seerr_request_submit');
    unawaited(_load());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // The client's session is updated in place (bind-time refresh, silent
    // re-auth, a denied request's /auth/me probe); the provider's notify is
    // what tells the sheet to look again. Nullable: hosts without the
    // profile session scope (tests) still reconcile after a denied submit.
    _account = context.watch<SeerrAccountProvider?>();
    _reconcileAuthority();
  }

  /// Observe transitions even during loads/submits so late picker responses
  /// cannot survive a revoke→grant round-trip. Only permission-driven closure
  /// waits for the immutable in-flight request to settle.
  void _reconcileAuthority() {
    if (!_connected) {
      _scheduleAuthorityClose();
      return;
    }
    final permissions = _permissions;
    final previous = _reconciledPermissions;
    _reconciledPermissions = permissions;
    if (previous != permissions) {
      _authorityGeneration++;
      final hadAdvanced = previous != null && seerrHasPermission(previous, [SeerrPermission.requestAdvanced]);
      if (hadAdvanced != _advancedAllowed) _serverListGeneration++;
      final restoreFocus =
          (!_advancedAllowed && _advancedFocusNode.hasFocus) || (!_can4k && _variantFocusNode.hasFocus);
      if (!_advancedAllowed && hadAdvanced) {
        setState(() {
          _allServers = const [];
          _tagsExpanded = false;
        });
        _adoptServer(null);
      } else if (_advancedAllowed && !hadAdvanced && !_loading && !_loadFailed) {
        unawaited(_loadServers());
      }
      if (_is4k && !_can4k) _toggle4k(false);
      if (restoreFocus) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted || !_connected || !widget.source.canRequest(widget.kind)) return;
          if (_canSubmit) {
            _focusRequestButton();
          } else {
            _focusFirstSeasonChoice();
          }
        });
      }
    }
    if (!_submitting && !widget.source.canRequest(widget.kind)) _scheduleAuthorityClose();
  }

  void _scheduleAuthorityClose() {
    if (_closing) return;
    _closing = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _closing = false;
      if (!mounted) return;
      if (!_connected) {
        OverlaySheetController.closeAdaptive(context);
      } else if (!_submitting && !widget.source.canRequest(widget.kind)) {
        OverlaySheetController.closeAdaptive(context, SeerrRequestSheetClose.permissionRevoked);
      }
    });
  }

  @override
  void dispose() {
    for (final node in [..._seasonFocusNodes, ..._episodeFocusNodes]) {
      node.dispose();
    }
    _requestButtonFocusNode.dispose();
    _seasonListFocus.dispose();
    _nextEpisodeFocus.dispose();
    _nextFiveFocus.dispose();
    _variantFocusNode.dispose();
    _advancedFocusNode.dispose();
    super.dispose();
  }

  void _replaceSeasonFocusNodes(List<SeerrSeason> seasons) {
    for (final node in [..._seasonFocusNodes, ..._episodeFocusNodes]) {
      node.dispose();
    }
    _seasonFocusNodes = [
      for (final season in seasons)
        FocusNode(
          debugLabel: 'seerr_season_${season.seasonNumber}',
          onKeyEvent: (node, event) => _handleSeasonKey(season.seasonNumber, event),
        ),
    ];
    _episodeFocusNodes = [
      for (final season in seasons) FocusNode(debugLabel: 'seerr_season_${season.seasonNumber}_episodes'),
    ];
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _loadFailed = false;
    });
    final client = widget.source.client;
    final authorityGeneration = _authorityGeneration;
    final serverListGeneration = ++_serverListGeneration;
    _reconciledPermissions = _permissions;
    try {
      final (settings, servers) = await (
        client.getPublicSettings(),
        _advancedAllowed
            ? (_isMovie ? client.getRadarrServices() : client.getSonarrServices())
            : Future.value(const <SeerrServiceInstance>[]),
      ).wait;
      if (!mounted || !_connected) return;

      SeerrMediaInfo? mediaInfo;
      var seasons = const <SeerrSeason>[];
      var isAnime = false;
      if (_isMovie) {
        mediaInfo = (await client.getMovie(widget.tmdbId)).mediaInfo;
      } else {
        final tv = await client.getTv(widget.tmdbId);
        mediaInfo = tv.mediaInfo;
        seasons = [
          for (final season in tv.seasons ?? const <SeerrSeason>[])
            if ((season.seasonNumber > 0 ||
                    (season.seasonNumber == 0 && settings.supportsEpisodeRequests && settings.enableSpecialEpisodes)) &&
                (season.episodeCount ?? 0) > 0)
              season,
        ]..sort((a, b) => a.seasonNumber.compareTo(b.seasonNumber));
        isAnime = tv.keywords?.any((k) => k.id == SeerrConstants.animeKeywordId) ?? false;
      }
      if (!mounted || !_connected) return;
      _replaceSeasonFocusNodes(seasons);
      setState(() {
        _settings = settings;
        _mediaInfo = mediaInfo;
        _seasons = seasons;
        _isAnime = isAnime;
        _allServers =
            authorityGeneration == _authorityGeneration &&
                serverListGeneration == _serverListGeneration &&
                _advancedAllowed
            ? servers
            : const [];
        _loading = false;
      });
      _selectDefaultServer();
      if (PlatformDetector.isTV()) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted || !_connected) return;
          if (_canSubmit) {
            _focusRequestButton();
          } else if (_hasEpisodePresets) {
            _nextFiveFocus.requestFocus();
          } else if (!_isMovie && _partialSeasons) {
            _focusFirstSeasonChoice();
          }
        });
      }
      if (_advancedAllowed &&
          (authorityGeneration != _authorityGeneration || serverListGeneration != _serverListGeneration)) {
        unawaited(_loadServers());
      }
    } catch (e) {
      appLogger.w('Seerr: request sheet load failed for tmdb ${widget.tmdbId}', error: e);
      if (!mounted || !_connected) return;
      setState(() {
        _loading = false;
        _loadFailed = true;
      });
    }
    _reconcileAuthority();
  }

  /// Servers-only reload for an advanced grant that landed after [_load]
  /// skipped them; degrades like a failed detail load (defaults apply).
  Future<void> _loadServers() async {
    final generation = ++_serverListGeneration;
    final client = widget.source.client;
    final List<SeerrServiceInstance> servers;
    try {
      servers = _isMovie ? await client.getRadarrServices() : await client.getSonarrServices();
    } catch (e) {
      appLogger.w('Seerr: service list load failed', error: e);
      return;
    }
    if (!mounted || !_connected || !_advancedAllowed || generation != _serverListGeneration) return;
    setState(() => _allServers = servers);
    _selectDefaultServer();
  }

  void _selectDefaultServer() {
    final candidates = _serversForVariant;
    final next = candidates.firstWhereOrNull((s) => s.isDefault) ?? candidates.firstOrNull;
    _adoptServer(next);
  }

  /// The instance default the web requester preselects: the anime value when
  /// the series is an anime and the instance configures one, else the
  /// standard value.
  int? _defaultProfileId(SeerrServiceInstance? server) =>
      (_isAnime ? server?.activeAnimeProfileId : null) ?? server?.activeProfileId;

  String? _defaultRootFolder(SeerrServiceInstance? server) =>
      (_isAnime ? server?.activeAnimeDirectory : null) ?? server?.activeDirectory;

  int? _defaultLanguageProfileId(SeerrServiceInstance? server) =>
      (_isAnime ? server?.activeAnimeLanguageProfileId : null) ?? server?.activeLanguageProfileId;

  List<int>? _defaultTags(SeerrServiceInstance? server) => _isAnime ? server?.activeAnimeTags : server?.activeTags;

  void _adoptServer(SeerrServiceInstance? server) {
    final generation = ++_serverSelectionGeneration;
    final loadsDetail = server != null && _advancedAllowed;
    setState(() {
      _server = server;
      _serverDetail = null;
      _serverDetailLoading = loadsDetail;
      _profileId = _defaultProfileId(server);
      _rootFolder = _defaultRootFolder(server);
      _languageProfileId = _defaultLanguageProfileId(server);
      // The list endpoint reports no usable tags; wait for the detail.
      _tags = null;
    });
    if (loadsDetail) unawaited(_loadServerDetail(server, generation));
  }

  Future<void> _loadServerDetail(SeerrServiceInstance server, int generation) async {
    final client = widget.source.client;
    final SeerrServiceDetail detail;
    try {
      detail = _isMovie ? await client.getRadarrService(server.id) : await client.getSonarrService(server.id);
    } catch (e) {
      // Advanced pickers degrade to server defaults; the request still works.
      appLogger.w('Seerr: service detail load failed', error: e);
      if (!mounted || !_connected || generation != _serverSelectionGeneration) return;
      setState(() => _serverDetailLoading = false);
      return;
    }
    if (!mounted || !_connected || !_advancedAllowed || generation != _serverSelectionGeneration) return;
    // Runs once per accepted generation (adoption reset every default), so
    // `??=` only fills what the list endpoint left null and an explicit
    // `activeTags: []` hydrates to `[]`; user edits made afterwards are the
    // last write.
    setState(() {
      _serverDetail = detail;
      _serverDetailLoading = false;
      _profileId ??= _defaultProfileId(detail.server);
      _rootFolder ??= _defaultRootFolder(detail.server);
      _languageProfileId ??= _defaultLanguageProfileId(detail.server);
      if (detail.tags != null) _tags = [...?_defaultTags(detail.server)];
    });
  }

  void _toggle4k(bool value) {
    setState(() {
      _is4k = value;
      _selectedSeasons.removeWhere(_seasonBlocked);
      _selectedEpisodes.clear();
      _presetError = null;
    });
    _selectDefaultServer();
  }

  // ---------- Availability ----------

  /// Requests that still hold a claim on the title, matching the current 4K
  /// variant: waiting for approval or approved and in the pipeline. Declined,
  /// failed, and completed requests must not block re-requesting.
  Iterable<SeerrRequest> get _activeRequests => (_mediaInfo?.requests ?? const <SeerrRequest>[]).where(
    (r) =>
        (r.is4k ?? false) == _is4k &&
        (r.status == SeerrRequestStatus.pending || r.status == SeerrRequestStatus.approved),
  );

  /// Failed requests for the current 4K variant. A failed arr push can leave
  /// the media status Processing/Pending upstream while the request itself is
  /// Failed, so a scope whose only claim is a failed request must stay
  /// re-requestable (mirrors `SeerrCatalogSource._requestState` precedence).
  Iterable<SeerrRequest> get _failedRequests => (_mediaInfo?.requests ?? const <SeerrRequest>[]).where(
    (r) => (r.is4k ?? false) == _is4k && r.status == SeerrRequestStatus.failed,
  );

  static bool _coversSeason(SeerrRequest request, int seasonNumber) =>
      request.seasons?.any((s) => s.seasonNumber == seasonNumber) ?? false;

  /// Read live: `_load`'s getPublicSettings call refreshes the session's
  /// product before any status renders.
  SeerrProduct get _product => widget.source.client.session.product;

  SeerrMediaStatus _variantStatus(int? statusCode, int? status4kCode) =>
      SeerrMediaStatus.resolve(_is4k ? status4kCode : statusCode, _product);

  /// Why this title/season can't be requested, or null when it can.
  String? _blockedLabel(SeerrMediaStatus status, {required bool coveredByRequest, required bool coveredByFailed}) {
    return switch (status) {
      SeerrMediaStatus.available => t.seerr.statusAvailable,
      SeerrMediaStatus.partiallyAvailable => t.seerr.statusPartiallyAvailable,
      // Processing/Pending with no live request backing it is a stale
      // pipeline status left behind by a failed arr push — re-requestable.
      SeerrMediaStatus.processing || SeerrMediaStatus.pending when coveredByFailed && !coveredByRequest => null,
      SeerrMediaStatus.processing => t.seerr.statusProcessing,
      SeerrMediaStatus.pending => t.seerr.statusRequested,
      // Blocklisted titles cannot be requested at all; deleted ones may be
      // re-requested, so they fall through like unknown.
      SeerrMediaStatus.blocklisted => t.seerr.statusBlocklisted,
      SeerrMediaStatus.unknown || SeerrMediaStatus.deleted when coveredByRequest => t.seerr.statusRequested,
      SeerrMediaStatus.unknown || SeerrMediaStatus.deleted => null,
    };
  }

  /// Movies block at the title level; shows block per season.
  String? get _movieBlockedLabel {
    final info = _mediaInfo;
    if (info == null) return null;
    return _blockedLabel(
      _variantStatus(info.statusCode, info.status4kCode),
      coveredByRequest: _activeRequests.isNotEmpty,
      coveredByFailed: _failedRequests.isNotEmpty,
    );
  }

  String? _seasonBlockedLabel(int seasonNumber) {
    final info = _mediaInfo;
    if (info == null) return null;
    final season = info.seasons?.firstWhereOrNull((s) => s.seasonNumber == seasonNumber);
    final covered = _activeRequests.any((r) => _coversSeason(r, seasonNumber));
    return _blockedLabel(
      _variantStatus(season?.statusCode, season?.status4kCode),
      coveredByRequest: covered,
      coveredByFailed: _failedRequests.any((r) => _coversSeason(r, seasonNumber)),
    );
  }

  bool _seasonBlocked(int seasonNumber) => _seasonBlockedLabel(seasonNumber) != null;

  Iterable<SeerrRequestSeason> _activeSeasonRequests(int number) => _activeRequests
      .expand((request) => request.seasons ?? const <SeerrRequestSeason>[])
      .where(
        (season) =>
            season.seasonNumber == number &&
            (season.status == null ||
                season.status == SeerrRequestStatus.pending ||
                season.status == SeerrRequestStatus.approved),
      );

  bool _episodesAllowed(int number) {
    if (!_canChooseEpisodes) return false;
    final titleStatus = _variantStatus(_mediaInfo?.statusCode, _mediaInfo?.status4kCode);
    final season = _mediaInfo?.seasons?.firstWhereOrNull((row) => row.seasonNumber == number);
    final seasonStatus = _variantStatus(season?.statusCode, season?.status4kCode);
    return titleStatus != SeerrMediaStatus.blocklisted &&
        titleStatus != SeerrMediaStatus.available &&
        seasonStatus != SeerrMediaStatus.available &&
        seasonStatus != SeerrMediaStatus.blocklisted &&
        !_activeSeasonRequests(number).any((row) => row.episodeNumbers == null);
  }

  List<int> get _requestableSeasons => [
    for (final season in _seasons)
      if (!_seasonBlocked(season.seasonNumber)) season.seasonNumber,
  ];

  bool get _hasEpisodePresets =>
      _seasons.any((season) => season.seasonNumber > 0 && _episodesAllowed(season.seasonNumber));

  ({int count, bool estimated}) get _episodeSelection {
    final wholeSeasons = _partialSeasons ? _selectedSeasons : _requestableSeasons;
    final total = _wholeSeasonEpisodeCount(wholeSeasons);
    return (count: total + _selectedEpisodes.values.map((episodes) => episodes.length).sum, estimated: total > 0);
  }

  int _wholeSeasonEpisodeCount(Iterable<int> seasons) =>
      _seasons.where((season) => seasons.contains(season.seasonNumber)).map((season) => season.episodeCount ?? 0).sum;

  Set<int> _requestedEpisodeNumbers(int season) => {
    for (final row in _activeSeasonRequests(season)) ...?row.episodeNumbers,
  };

  Future<void> _selectNextEpisodes(int limit) async {
    if (!_connected ||
        _selectingPreset ||
        _submitting ||
        !_hasEpisodePresets ||
        !widget.source.canRequest(widget.kind)) {
      return;
    }
    final authority = _authorityGeneration;
    final is4k = _is4k;
    bool current() => mounted && _connected && _authorityGeneration == authority && _is4k == is4k;
    setState(() {
      _selectingPreset = true;
      _presetError = null;
      _errorText = null;
    });
    final selections = <int, List<int>>{};
    var remaining = limit;
    try {
      for (final season in _seasons) {
        final number = season.seasonNumber;
        if (number == 0 || !_episodesAllowed(number)) continue;
        final requested = _requestedEpisodeNumbers(number);
        final episodes = await widget.source.client.getTvSeasonEpisodes(widget.tmdbId, number);
        if (!current()) return;
        final next = [
          for (final episode in episodes)
            if (_episodeBlockedLabel(episode, is4k: is4k, requested: requested) == null) episode.number,
        ].take(remaining).toList();
        if (next.isEmpty) continue;
        selections[number] = next;
        remaining -= next.length;
        if (remaining == 0) break;
      }
      if (selections.isEmpty) {
        setState(() => _presetError = t.seerr.nothingToRequest);
        return;
      }
      setState(() {
        _selectedSeasons.clear();
        _selectedEpisodes
          ..clear()
          ..addAll(selections);
      });
    } catch (_) {
      if (current()) setState(() => _presetError = t.seerr.episodeListFailed);
    } finally {
      if (mounted) {
        setState(() => _selectingPreset = false);
        if (current() && PlatformDetector.isTV()) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!current() || ModalRoute.isCurrentOf(context) == false) return;
            if (_presetError == null && _canSubmit) {
              _focusRequestButton();
            } else {
              (limit == 1 ? _nextEpisodeFocus : _nextFiveFocus).requestFocus();
            }
          });
        }
      }
    }
  }

  bool get _nothingToRequest => _isMovie
      ? _movieBlockedLabel != null
      : _requestableSeasons.isEmpty && !_seasons.any((season) => _episodesAllowed(season.seasonNumber));

  bool get _canSubmit {
    if (!_connected || _submitting || _selectingPreset || _loading || _loadFailed || _nothingToRequest) return false;
    if (!_isMovie && _partialSeasons && _selectedSeasons.isEmpty && _selectedEpisodes.isEmpty) return false;
    return true;
  }

  // ---------- Submit ----------

  Future<void> _submit() async {
    if (!_canSubmit) return;
    // The gates were derived when the sheet was built; the mask may have
    // moved since (a refresh landing between build and press). Seerr would
    // refuse anyway — fail locally, localized, without the round-trip.
    if (!_connected || !widget.source.canRequest(widget.kind) || (_is4k && !_can4k)) {
      setState(() => _errorText = t.seerr.permissionRevoked);
      _reconcileAuthority();
      return;
    }
    setState(() {
      _submitting = true;
      _errorText = null;
    });
    final advanced = _advancedAllowed && _server != null;
    final payload = SeerrRequestPayload(
      mediaType: _isMovie ? 'movie' : 'tv',
      mediaId: widget.tmdbId,
      seasons: !_isMovie && _partialSeasons && _selectedEpisodes.isEmpty ? (_selectedSeasons.toList()..sort()) : null,
      seasonRequests: _selectedEpisodes.isEmpty
          ? null
          : {for (final season in _selectedSeasons) season: null, ..._selectedEpisodes},
      is4k: _is4k,
      serverId: advanced ? _server?.id : null,
      profileId: advanced ? _profileId : null,
      rootFolder: advanced ? _rootFolder : null,
      languageProfileId: advanced ? _languageProfileId : null,
      tags: advanced ? _tags : null,
    );
    String? errorText;
    try {
      await widget.source.client.createRequest(payload);
      if (!mounted || !_connected) return;
      // The sheet may be hosted by an OverlaySheetHost (no route of its own),
      // so a bare Navigator.pop would pop the screen underneath instead.
      OverlaySheetController.closeAdaptive(context, SeerrRequestSheetClose.submitted);
      return;
    } on SeerrApiException catch (e) {
      errorText = e.message;
    } on SeerrPermissionException catch (e) {
      // The client adopted the probe's mask before throwing; the reconcile
      // below closes the sheet (request permission gone) or trims it (4K or
      // advanced gone) from that authority.
      errorText = e.display;
    } on SeerrProxyException catch (e) {
      errorText = e.display;
    } catch (e) {
      appLogger.w('Seerr: request submit failed', error: e);
      errorText = t.seerr.requestFailed(error: '$e');
    }
    if (!mounted || !_connected) return;
    setState(() {
      _submitting = false;
      _errorText = errorText;
    });
    _reconcileAuthority();
  }

  bool get _hasVisibleAdvancedControls {
    if (!_advancedAllowed || _serversForVariant.isEmpty) return false;
    final detail = _serverDetail;
    return _serversForVariant.length > 1 ||
        (detail?.profiles?.isNotEmpty ?? false) ||
        (detail?.rootFolders?.isNotEmpty ?? false) ||
        (detail?.languageProfiles?.isNotEmpty ?? false) ||
        (detail?.tags?.isNotEmpty ?? false);
  }

  void _focusRequestButton() {
    _requestButtonFocusNode.requestFocus();
    final buttonContext = _requestButtonFocusNode.context;
    if (buttonContext == null) return;
    unawaited(
      Scrollable.ensureVisible(
        buttonContext,
        alignment: 0.9,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      ),
    );
  }

  void _focusFirstSeasonChoice() {
    for (var index = 0; index < _seasons.length; index++) {
      final number = _seasons[index].seasonNumber;
      if (!_seasonBlocked(number)) {
        _seasonFocusNodes[index].requestFocus();
        return;
      }
      if (_episodesAllowed(number)) {
        _episodeFocusNodes[index].requestFocus();
        return;
      }
    }
    if (_canChooseEpisodes && _can4k) _variantFocusNode.requestFocus();
  }

  KeyEventResult _handleSeasonKey(int seasonNumber, KeyEvent event) {
    if (_tvShow || _canChooseEpisodes || !event.isActionable || !event.logicalKey.isDownKey) {
      return KeyEventResult.ignored;
    }
    if (_requestableSeasons.lastOrNull != seasonNumber || _can4k || _hasVisibleAdvancedControls || !_canSubmit) {
      return KeyEventResult.ignored;
    }
    _focusRequestButton();
    return KeyEventResult.handled;
  }

  // ---------- UI ----------

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final showRequest = !_loading && !_loadFailed && !_nothingToRequest;
    final horizontalPadding = _tvShow ? 22.0 : 16.0;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(horizontalPadding, _tvShow ? 16 : 8, horizontalPadding, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                t.seerr.request,
                style: _tvShow
                    ? theme.textTheme.labelLarge?.copyWith(color: theme.colorScheme.onSurfaceVariant)
                    : theme.textTheme.titleLarge,
              ),
              const SizedBox(height: 2),
              Text(
                widget.title,
                style: _tvShow
                    ? theme.textTheme.headlineSmall
                    : theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        Flexible(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(horizontalPadding, 4, horizontalPadding, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (_loading)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 32),
                    child: Center(child: LoadingIndicatorBox()),
                  )
                else if (_loadFailed)
                  _buildLoadError(theme)
                else if (showRequest) ...[
                  if (!_isMovie && _partialSeasons) ..._buildSeasonSection(theme),
                  if (_can4k) _build4kToggle(),
                  if (_advancedAllowed && _serversForVariant.isNotEmpty)
                    Focus(
                      focusNode: _advancedFocusNode,
                      canRequestFocus: false,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: _buildAdvancedSection(theme),
                      ),
                    ),
                ] else ...[
                  _buildNothingToRequest(theme),
                  if (_canChooseEpisodes && _can4k) _build4kToggle(),
                ],
              ],
            ),
          ),
        ),
        if (showRequest) ...[
          const Divider(height: 1),
          Padding(
            padding: EdgeInsets.fromLTRB(horizontalPadding, 12, horizontalPadding, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (_errorText case final String error)
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 72),
                    child: SingleChildScrollView(
                      primary: false,
                      child: Text(error, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.error)),
                    ),
                  ),
                if (_wideTvShow)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(flex: 2, child: _buildEpisodeSelectionSummary(theme)),
                      const SizedBox(width: 20),
                      Flexible(
                        child: Align(
                          alignment: AlignmentDirectional.bottomEnd,
                          child: _buildRequestButton(minimumWidth: 152),
                        ),
                      ),
                    ],
                  )
                else ...[
                  if (!_isMovie) _buildEpisodeSelectionSummary(theme),
                  _buildRequestButton(),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildRequestButton({double minimumWidth = 0}) {
    final isLtr = Directionality.of(context) == TextDirection.ltr;
    void returnToSeason() {
      final season = _seasonListFocus.focusedChild;
      if (season != null && season.canRequestFocus) {
        season.requestFocus();
      } else {
        _requestButtonFocusNode.focusInDirection(isLtr ? TraversalDirection.left : TraversalDirection.right);
      }
    }

    return FocusableButton(
      focusNode: _requestButtonFocusNode,
      useBackgroundFocus: true,
      onNavigateLeft: _tvShow && _partialSeasons && isLtr ? returnToSeason : null,
      onNavigateRight: _tvShow && _partialSeasons && !isLtr ? returnToSeason : null,
      onPressed: _canSubmit ? _submit : null,
      child: FilledButton.icon(
        onPressed: _canSubmit ? _submit : null,
        style: minimumWidth == 0 ? null : FilledButton.styleFrom(minimumSize: Size(minimumWidth, 48)),
        icon: _submitting ? const LoadingIndicatorBox() : const AppIcon(Symbols.download_rounded, fill: 1),
        label: Text(t.seerr.request),
      ),
    );
  }

  Widget _build4kToggle() => FocusableSwitchListTile(
    focusNode: _variantFocusNode,
    value: _is4k,
    onChanged: _submitting || _selectingPreset ? null : _toggle4k,
    title: Text(t.seerr.request4k),
    secondary: const AppIcon(Symbols.four_k_rounded, fill: 1),
    contentPadding: EdgeInsets.zero,
  );

  Widget _buildLoadError(ThemeData theme) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 16),
    child: Column(
      children: [
        Text(t.seerr.requestsLoadFailed, style: theme.textTheme.bodyMedium),
        const SizedBox(height: 12),
        FocusableButton(
          autofocus: true,
          onPressed: () => unawaited(_load()),
          child: OutlinedButton(onPressed: () => unawaited(_load()), child: Text(t.common.retry)),
        ),
      ],
    ),
  );

  Widget _buildNothingToRequest(ThemeData theme) {
    final label = _isMovie ? _movieBlockedLabel : null;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          AppIcon(Symbols.check_circle_rounded, fill: 1, color: theme.colorScheme.primary),
          const SizedBox(width: 10),
          Expanded(child: Text(label ?? t.seerr.nothingToRequest, style: theme.textTheme.bodyMedium)),
        ],
      ),
    );
  }

  List<Widget> _buildSeasonSection(ThemeData theme) {
    final requestable = _requestableSeasons;
    final allSelected = requestable.isNotEmpty && requestable.every(_selectedSeasons.contains);
    final colors = theme.colorScheme;
    final allSeasons = FocusableCheckboxListTile(
      value: allSelected,
      onChanged: _submitting || _selectingPreset
          ? null
          : (checked) => setState(() {
              if (checked ?? false) {
                _selectedSeasons.addAll(requestable);
                _selectedEpisodes.removeWhere((season, _) => _selectedSeasons.contains(season));
              } else {
                _selectedSeasons.clear();
              }
            }),
      title: Text(t.seerr.allSeasons),
      subtitle: _tvShow ? Text('≈ ${t.explore.episodeCount(n: _wholeSeasonEpisodeCount(requestable))}') : null,
      contentPadding: EdgeInsets.zero,
      controlAffinity: ListTileControlAffinity.leading,
    );
    final tiles = [
      if (!_tvShow && requestable.isNotEmpty) allSeasons,
      for (var index = 0; index < _seasons.length; index++) _buildSeasonTile(theme, _seasons[index], index),
      if (_tvShow && requestable.isNotEmpty) ...[const Divider(height: 12), allSeasons],
    ];
    return [
      if (_hasEpisodePresets) ...[
        Wrap(
          spacing: _tvShow ? 12 : 8,
          runSpacing: 4,
          children: [
            DialogActionButton(
              focusNode: _nextFiveFocus,
              label: t.seerr.nextFiveEpisodes,
              isPrimary: true,
              style: _tvShow
                  ? FilledButton.styleFrom(minimumSize: const Size(0, 46))
                  : FilledButton.styleFrom(
                      backgroundColor: colors.primary.withValues(alpha: 0.18),
                      foregroundColor: colors.primary,
                    ),
              icon: _tvShow ? const AppIcon(Symbols.playlist_add_check_rounded) : null,
              onNavigateDown: _tvShow ? _focusFirstSeasonChoice : null,
              onPressed: _submitting || _selectingPreset ? null : () => unawaited(_selectNextEpisodes(5)),
            ),
            DialogActionButton(
              focusNode: _nextEpisodeFocus,
              label: t.seerr.nextEpisode,
              onNavigateDown: _tvShow ? _focusFirstSeasonChoice : null,
              style: _tvShow
                  ? TextButton.styleFrom(
                      minimumSize: const Size(0, 46),
                      foregroundColor: colors.onSurface,
                      backgroundColor: colors.surfaceContainerHighest,
                    )
                  : null,
              onPressed: _submitting || _selectingPreset ? null : () => unawaited(_selectNextEpisodes(1)),
            ),
          ],
        ),
        if (_selectingPreset) const LinearProgressIndicator(),
        if (_presetError case final error?)
          Text(error, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.error)),
        const SizedBox(height: 8),
      ],
      Text(t.seerr.seasons, style: theme.textTheme.titleSmall),
      if (_tvShow)
        FocusScope(
          node: _seasonListFocus,
          onKeyEvent: (_, event) {
            final towardRequest = Directionality.of(context) == TextDirection.ltr
                ? LogicalKeyboardKey.arrowRight
                : LogicalKeyboardKey.arrowLeft;
            if (!event.isActionable || event.logicalKey != towardRequest || !_canSubmit) {
              return KeyEventResult.ignored;
            }
            _focusRequestButton();
            return KeyEventResult.handled;
          },
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: tiles),
        )
      else
        ...tiles,
      const SizedBox(height: 8),
    ];
  }

  Widget _buildEpisodeSelectionSummary(ThemeData theme) {
    final (:count, :estimated) = _episodeSelection;
    if (count == 0 && !_tvShow) return const SizedBox.shrink();
    final episodes = t.explore.episodeCount(n: count);
    final label = estimated
        ? t.seerr.episodeSelectionEstimate(episodes: episodes)
        : t.seerr.episodeSelectionCount(episodes: episodes);
    return Semantics(
      liveRegion: true,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: theme.textTheme.titleSmall),
            if (count > _largeRequestThreshold)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  t.seerr.largeEpisodeRequest(limit: _largeRequestThreshold),
                  style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSeasonTile(ThemeData theme, SeerrSeason season, int index) {
    final number = season.seasonNumber;
    final blockedLabel = _seasonBlockedLabel(number);
    final episodeCount = season.episodeCount;
    final episodePicker = _episodesAllowed(number);
    final narrowMobile = !PlatformDetector.isTV() && MediaQuery.sizeOf(context).width < 600;
    final inlinePicker = _wideTvShow;
    final seasonFocus = _seasonFocusNodes[index];
    final episodeFocus = _episodeFocusNodes[index];
    final checkbox = FocusableCheckboxListTile(
      focusNode: seasonFocus,
      value: (blockedLabel != null && !episodePicker) || _selectedSeasons.contains(number),
      onChanged: blockedLabel != null || _submitting || _selectingPreset
          ? null
          : (checked) => setState(() {
              if (checked ?? false) {
                _selectedSeasons.add(number);
                _selectedEpisodes.remove(number);
              } else {
                _selectedSeasons.remove(number);
              }
            }),
      title: Text(season.name ?? t.common.seasonNumber(number: number)),
      subtitle: (episodeCount == null && (blockedLabel == null || !narrowMobile))
          ? null
          : Text(
              [
                if (episodeCount != null) t.explore.episodeCount(n: episodeCount),
                if (narrowMobile && blockedLabel != null) blockedLabel,
              ].join(' · '),
            ),
      secondary: blockedLabel == null || narrowMobile ? null : StatChip(label: blockedLabel),
      contentPadding: EdgeInsets.zero,
      controlAffinity: ListTileControlAffinity.leading,
    );
    if (!episodePicker) return checkbox;
    final selected = _selectedEpisodes[number];
    final summary = selected == null ? null : '${selected.take(4).join(', ')}${selected.length > 4 ? ', …' : ''}';
    final picker = DialogActionButton(
      focusNode: episodeFocus,
      icon: const AppIcon(Symbols.playlist_add_check_rounded),
      label: summary == null ? t.seerr.chooseEpisodes : t.seerr.episodesSelected(episodes: summary),
      style: inlinePicker
          ? TextButton.styleFrom(
              foregroundColor: theme.colorScheme.onSurface,
              backgroundColor: selected == null
                  ? theme.colorScheme.surfaceContainerHighest
                  : theme.colorScheme.primary.withValues(alpha: 0.16),
            )
          : null,
      onPressed: _submitting || _selectingPreset ? null : () => unawaited(_chooseEpisodes(season)),
    );
    if (inlinePicker) {
      final isLtr = Directionality.of(context) == TextDirection.ltr;
      final towardPicker = isLtr ? LogicalKeyboardKey.arrowRight : LogicalKeyboardKey.arrowLeft;
      final towardSeason = isLtr ? LogicalKeyboardKey.arrowLeft : LogicalKeyboardKey.arrowRight;
      return Focus(
        canRequestFocus: false,
        onKeyEvent: (_, event) {
          if (!event.isActionable) return KeyEventResult.ignored;
          if (event.logicalKey == towardPicker && seasonFocus.hasFocus && episodeFocus.canRequestFocus) {
            episodeFocus.requestFocus();
            return KeyEventResult.handled;
          }
          if (event.logicalKey == towardSeason && episodeFocus.hasFocus && checkbox.onChanged != null) {
            seasonFocus.requestFocus();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: Row(
          children: [
            Expanded(flex: 3, child: checkbox),
            const SizedBox(width: 12),
            Flexible(
              flex: 2,
              child: Align(alignment: AlignmentDirectional.centerEnd, child: picker),
            ),
          ],
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        checkbox,
        Padding(padding: const EdgeInsetsDirectional.only(start: 36, bottom: 4), child: picker),
      ],
    );
  }

  Future<void> _chooseEpisodes(SeerrSeason season) async {
    final number = season.seasonNumber;
    final is4k = _is4k;
    final requested = _requestedEpisodeNumbers(number);
    final selected = await showScopedDialog<List<int>>(
      context: context,
      builder: (context) => _SeerrEpisodePicker(
        title: season.name ?? t.common.seasonNumber(number: number),
        load: () => widget.source.client.getTvSeasonEpisodes(widget.tmdbId, number),
        is4k: is4k,
        requested: requested,
        initial: _selectedEpisodes[number] ?? const [],
      ),
    );
    if (!mounted ||
        !_connected ||
        !widget.source.canRequest(widget.kind) ||
        _is4k != is4k ||
        !_episodesAllowed(number) ||
        selected == null) {
      return;
    }
    setState(() {
      if (selected.isEmpty) {
        _selectedEpisodes.remove(number);
      } else {
        _selectedSeasons.remove(number);
        _selectedEpisodes[number] = selected;
      }
    });
  }

  /// Option label, marking the instance default the way the web requester
  /// does (`Anime (Default)`).
  String _describeOption(String name, {required bool isDefault}) =>
      isDefault ? t.seerr.defaultOption(name: name) : name;

  String _tagsSummary(List<SeerrServiceTag> tags) {
    final selected = _tags ?? const <int>[];
    final labels = [
      for (final tag in tags)
        if (selected.contains(tag.id)) tag.label ?? '#${tag.id}',
    ];
    return labels.isEmpty ? t.seerr.noTags : labels.join(', ');
  }

  void _toggleTag(List<SeerrServiceTag> tags, int id, bool checked) {
    final selected = {...?_tags};
    if (checked) {
      selected.add(id);
    } else {
      selected.remove(id);
    }
    // Keep the arr's tag order so the payload is stable across toggles.
    setState(() {
      _tags = [
        for (final tag in tags)
          if (selected.contains(tag.id)) tag.id,
      ];
    });
  }

  List<Widget> _buildAdvancedSection(ThemeData theme) {
    final authorityGeneration = _authorityGeneration;
    final selectionGeneration = _serverSelectionGeneration;
    bool canSelect() =>
        mounted &&
        _connected &&
        _advancedAllowed &&
        !_submitting &&
        authorityGeneration == _authorityGeneration &&
        selectionGeneration == _serverSelectionGeneration;
    final servers = _serversForVariant;
    final server = _serverDetail?.server ?? _server;
    final detail = _serverDetail;
    final profiles = detail?.profiles ?? const <SeerrServiceProfile>[];
    final folders = detail?.rootFolders ?? const <SeerrRootFolder>[];
    final languages = detail?.languageProfiles ?? const <SeerrServiceProfile>[];
    final tags = detail?.tags ?? const <SeerrServiceTag>[];
    final defaultProfileId = _defaultProfileId(server);
    final defaultRootFolder = _defaultRootFolder(server);
    final defaultLanguageProfileId = _defaultLanguageProfileId(server);
    String describeProfile(SeerrServiceProfile p) =>
        _describeOption(p.name ?? '#${p.id}', isDefault: p.id == defaultProfileId);
    String describeFolder(SeerrRootFolder f) =>
        _describeOption(f.path ?? '#${f.id}', isDefault: f.path == defaultRootFolder);
    String describeLanguage(SeerrServiceProfile p) =>
        _describeOption(p.name ?? '#${p.id}', isDefault: p.id == defaultLanguageProfileId);
    return [
      const SizedBox(height: 8),
      Row(
        children: [
          Text(t.seerr.advancedOptions, style: theme.textTheme.titleSmall),
          if (_serverDetailLoading) ...[const SizedBox(width: 10), const LoadingIndicatorBox(size: 14)],
        ],
      ),
      if (servers.length > 1)
        _PickerTile<SeerrServiceInstance>(
          icon: Symbols.dns_rounded,
          label: t.seerr.destinationServer,
          value: _server?.name ?? '',
          options: servers,
          describe: (s) => s.name ?? '#${s.id}',
          isSelected: (s) => s.id == _server?.id,
          enabled: !_submitting,
          onSelected: (server) {
            if (canSelect()) _adoptServer(server);
          },
        ),
      if (profiles.isNotEmpty)
        _PickerTile<SeerrServiceProfile>(
          icon: Symbols.high_quality_rounded,
          label: t.seerr.qualityProfile,
          value: profiles.where((p) => p.id == _profileId).map(describeProfile).firstOrNull ?? '',
          options: profiles,
          describe: describeProfile,
          isSelected: (p) => p.id == _profileId,
          enabled: !_submitting,
          onSelected: (p) {
            if (canSelect()) setState(() => _profileId = p.id);
          },
        ),
      if (folders.isNotEmpty)
        _PickerTile<SeerrRootFolder>(
          icon: Symbols.folder_rounded,
          label: t.seerr.rootFolder,
          value: folders.where((f) => f.path == _rootFolder).map(describeFolder).firstOrNull ?? _rootFolder ?? '',
          options: folders,
          describe: describeFolder,
          isSelected: (f) => f.path == _rootFolder,
          enabled: !_submitting,
          onSelected: (f) {
            if (canSelect()) setState(() => _rootFolder = f.path);
          },
        ),
      if (languages.isNotEmpty)
        _PickerTile<SeerrServiceProfile>(
          icon: Symbols.language_rounded,
          label: t.seerr.languageProfile,
          value: languages.where((p) => p.id == _languageProfileId).map(describeLanguage).firstOrNull ?? '',
          options: languages,
          describe: describeLanguage,
          isSelected: (p) => p.id == _languageProfileId,
          enabled: !_submitting,
          onSelected: (p) {
            if (canSelect()) setState(() => _languageProfileId = p.id);
          },
        ),
      // Tags stay inline rather than on a nested sheet page: the host builds
      // only the top page, so pushing one would dispose this state and drop
      // the season/4K/picker selections on the way back.
      if (tags.isNotEmpty) ...[
        FocusableListTile(
          leading: const AppIcon(Symbols.label_rounded, fill: 1),
          title: Text(t.seerr.tags),
          subtitle: Text(_tagsSummary(tags), maxLines: 1, overflow: TextOverflow.ellipsis),
          trailing: AppIcon(_tagsExpanded ? Symbols.expand_less_rounded : Symbols.expand_more_rounded, fill: 1),
          contentPadding: EdgeInsets.zero,
          enabled: !_submitting,
          onTap: () => setState(() => _tagsExpanded = !_tagsExpanded),
        ),
        if (_tagsExpanded)
          for (final tag in tags)
            FocusableCheckboxListTile(
              value: _tags?.contains(tag.id) ?? false,
              onChanged: _submitting ? null : (checked) => _toggleTag(tags, tag.id, checked ?? false),
              title: Text(tag.label ?? '#${tag.id}'),
              contentPadding: const EdgeInsetsDirectional.only(start: 40),
              controlAffinity: ListTileControlAffinity.leading,
            ),
      ],
      if (_isAnime) ...[
        const SizedBox(height: 8),
        Text(
          t.seerr.animeNote,
          style: theme.textTheme.bodySmall?.copyWith(
            fontStyle: FontStyle.italic,
            color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
          ),
        ),
      ],
    ];
  }
}

String? _episodeBlockedLabel(SeerrSeasonEpisode episode, {required bool is4k, required Set<int> requested}) {
  if (is4k ? episode.available4k : episode.available) return t.seerr.statusAvailable;
  if (requested.contains(episode.number)) return t.seerr.statusRequested;
  return null;
}

class _SeerrEpisodePicker extends StatefulWidget {
  const _SeerrEpisodePicker({
    required this.title,
    required this.load,
    required this.is4k,
    required this.requested,
    required this.initial,
  });

  final String title;
  final Future<List<SeerrSeasonEpisode>> Function() load;
  final bool is4k;
  final Set<int> requested;
  final List<int> initial;

  @override
  State<_SeerrEpisodePicker> createState() => _SeerrEpisodePickerState();
}

class _SeerrEpisodePickerState extends State<_SeerrEpisodePicker> {
  late Future<List<SeerrSeasonEpisode>> _episodes = widget.load();
  late final _selected = widget.initial.toSet();
  final _episodeScope = FocusScopeNode(debugLabel: 'seerr_episode_list');
  final _saveFocus = FocusNode(debugLabel: 'seerr_episode_save');

  @override
  void dispose() {
    _episodeScope.dispose();
    _saveFocus.dispose();
    super.dispose();
  }

  String? _blocked(SeerrSeasonEpisode episode) =>
      _episodeBlockedLabel(episode, is4k: widget.is4k, requested: widget.requested);

  @override
  Widget build(BuildContext context) => FutureBuilder<List<SeerrSeasonEpisode>>(
    future: _episodes,
    builder: (context, snapshot) {
      final episodes = snapshot.data ?? const <SeerrSeasonEpisode>[];
      final selectable = episodes
          .where((episode) => _blocked(episode) == null)
          .map((episode) => episode.number)
          .toSet();
      final isTv = PlatformDetector.isTV();
      final size = MediaQuery.sizeOf(context);
      final narrowMobile = !isTv && size.width < 600;
      final isLtr = Directionality.of(context) == TextDirection.ltr;
      final canSave = snapshot.connectionState == ConnectionState.done && !snapshot.hasError;
      final sideActions = isTv && canSave && size.width >= 700 && size.height >= 400 && episodes.isNotEmpty;
      final towardSave = isLtr ? LogicalKeyboardKey.arrowRight : LogicalKeyboardKey.arrowLeft;
      final returnToList = selectable.isEmpty ? null : () => _episodeScope.focusedChild?.requestFocus();
      final cancel = DialogActionButton(label: t.common.cancel, onPressed: () => Navigator.pop(context));
      final save = DialogActionButton(
        focusNode: _saveFocus,
        label: t.common.save,
        isPrimary: true,
        onNavigateLeft: sideActions && isLtr ? returnToList : null,
        onNavigateRight: sideActions && !isLtr ? returnToList : null,
        onNavigateUp: isTv && !sideActions ? returnToList : null,
        onPressed: canSave ? () => Navigator.pop(context, _selected.intersection(selectable).toList()..sort()) : null,
      );
      final list = FocusScope(
        node: _episodeScope,
        onKeyEvent: (_, event) {
          if (!isTv || !canSave || !event.isActionable || event.logicalKey != towardSave) {
            return KeyEventResult.ignored;
          }
          _saveFocus.requestFocus();
          return KeyEventResult.handled;
        },
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final episode in episodes)
              FocusableCheckboxListTile(
                autofocus: episode.number == selectable.firstOrNull && isTv,
                title: Text(
                  episode.title?.trim().isNotEmpty == true
                      ? t.common.episodeNumberTitle(number: episode.number, title: episode.title!)
                      : t.showSchedule.episode(number: episode.number),
                ),
                subtitle: switch (_blocked(episode)) {
                  final String label => Text(label),
                  null => null,
                },
                value: _selected.contains(episode.number) && selectable.contains(episode.number),
                onChanged: !selectable.contains(episode.number)
                    ? null
                    : (checked) => setState(() {
                        if (checked == true) {
                          _selected.add(episode.number);
                        } else {
                          _selected.remove(episode.number);
                        }
                      }),
              ),
          ],
        ),
      );
      return AlertDialog(
        insetPadding: narrowMobile ? const EdgeInsets.symmetric(horizontal: 12, vertical: 24) : null,
        contentPadding: narrowMobile ? const EdgeInsets.fromLTRB(16, 12, 16, 0) : null,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(t.seerr.chooseEpisodes),
            Text(widget.title, style: Theme.of(context).textTheme.titleSmall),
          ],
        ),
        scrollable: !sideActions,
        content: SizedBox(
          width: sideActions ? 560 : 420,
          child: snapshot.connectionState != ConnectionState.done
              ? const Center(heightFactor: 1.5, child: LoadingIndicatorBox())
              : snapshot.hasError
              ? Text(t.seerr.episodeListFailed)
              : episodes.isEmpty
              ? Text(t.seerr.nothingToRequest)
              : sideActions
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxHeight: size.height * 0.55),
                        child: SingleChildScrollView(primary: false, child: list),
                      ),
                    ),
                    const SizedBox(width: 20),
                    SizedBox(
                      width: 144,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          save,
                          cancel,
                          const SizedBox(height: 8),
                          Semantics(
                            liveRegion: true,
                            child: Text(
                              t.seerr.episodeSelectionCount(
                                episodes: t.explore.episodeCount(n: _selected.intersection(selectable).length),
                              ),
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )
              : list,
        ),
        actions: sideActions
            ? null
            : [
                cancel,
                if (snapshot.hasError)
                  DialogActionButton(label: t.common.retry, onPressed: () => setState(() => _episodes = widget.load())),
                save,
              ],
      );
    },
  );
}

/// A "current value" row that opens an [showAppMenu] of options, anchored to
/// itself — the same dpad-safe pattern as the watchlist source chooser.
class _PickerTile<T> extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final List<T> options;
  final String Function(T) describe;
  final bool Function(T) isSelected;
  final bool enabled;
  final ValueChanged<T> onSelected;

  const _PickerTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.options,
    required this.describe,
    required this.isSelected,
    required this.enabled,
    required this.onSelected,
  });

  Future<void> _open(BuildContext context) async {
    final box = context.findRenderObject() as RenderBox?;
    if (box == null) return;
    final anchorRect = box.localToGlobal(Offset.zero) & box.size;
    final picked = await showAppMenu<T>(
      context,
      anchorRect: anchorRect,
      focusFirstItem: true,
      entries: [
        for (final option in options)
          AppMenuItem<T>(value: option, label: describe(option), selected: isSelected(option)),
      ],
    );
    if (!context.mounted) return;
    if (picked != null) onSelected(picked);
  }

  @override
  Widget build(BuildContext context) {
    return FocusableListTile(
      leading: AppIcon(icon, fill: 1),
      title: Text(label),
      subtitle: value.isEmpty ? null : Text(value, maxLines: 1, overflow: TextOverflow.ellipsis),
      trailing: const AppIcon(Symbols.unfold_more_rounded, fill: 1),
      contentPadding: EdgeInsets.zero,
      enabled: enabled,
      onTap: () => unawaited(_open(context)),
    );
  }
}

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:luroka/widgets/app_icon.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

import '../../connection/connection.dart';
import '../../connection/connection_registry.dart';
import '../../exceptions/media_server_exceptions.dart';
import '../../focus/card_focus_scope.dart';
import '../../focus/focusable_button.dart';
import '../../focus/focusable_text_field.dart';
import '../../focus/focusable_wrapper.dart';
import '../../i18n/strings.g.dart';
import '../../media/media_browser_dialect.dart';
import '../../mixins/controller_disposer_mixin.dart';
import '../../profiles/active_profile_binder.dart';
import '../../profiles/active_profile_provider.dart';
import '../../profiles/profile.dart';
import '../../profiles/profile_connection.dart';
import '../../services/jellyfin_auth_header.dart';
import '../../services/jellyfin_auth_service.dart';
import '../../services/jellyfin_endpoint_discovery.dart';
import '../../services/jellyfin_lan_discovery_service.dart';
import '../../services/storage_service.dart';
import '../../theme/mono_tokens.dart';
import '../../utils/app_logger.dart';
import '../../utils/device_identity.dart';
import '../../utils/platform_detector.dart';
import '../../widgets/connection_setup_scaffold.dart';
import '../../widgets/onboarding_scaffold.dart';
import '../../widgets/backend_badge.dart';
import '../../focus/key_event_utils.dart';
import '../../widgets/loading_indicator_box.dart';
import '../../widgets/quick_connect_code_panel.dart';
import '../profile/profile_switch_screen.dart';
import 'async_form_state_mixin.dart';
import 'connection_persistence.dart';
import 'quick_connect_flow_mixin.dart';
import 'tv_server_pairing_dialog.dart';

@visibleForTesting
Future<String> resolveJellyfinClientVersion({Future<PackageInfo> Function()? packageInfoLoader}) async {
  const fallbackVersion = '1.0';
  try {
    final packageInfo = await (packageInfoLoader == null ? PackageInfo.fromPlatform() : packageInfoLoader());
    final version = packageInfo.version.trim();
    if (version.isNotEmpty) return version;
    appLogger.w('Package version is empty; using Jellyfin client version $fallbackVersion');
  } catch (error, stackTrace) {
    appLogger.w(
      'Failed to resolve package version; using Jellyfin client version $fallbackVersion',
      error: error,
      stackTrace: stackTrace,
    );
  }
  return fallbackVersion;
}

@visibleForTesting
bool shouldCreateLocalJellyfinProfile({
  required Profile? targetProfile,
  required Profile? activeProfile,
  required bool hasProfiles,
}) {
  return targetProfile == null && activeProfile == null && !hasProfiles;
}

@visibleForTesting
bool shouldPromptForJellyfinProfileSelection({
  required Profile? targetProfile,
  required Profile? activeProfile,
  required bool hasProfiles,
}) {
  return targetProfile == null && activeProfile == null && hasProfiles;
}

/// A pasted explicit protocol wins over the selector. Strip repeated prefixes
/// so pasting a full address into a prefixed field cannot duplicate the scheme.
@visibleForTesting
List<String> mediaBrowserAddresses(String input, {required String scheme}) => [
  for (final raw in JellyfinEndpointDiscovery.parseUserEnteredUrls(input))
    if (raw.trim().isNotEmpty) _withServerScheme(raw.trim(), scheme),
];

String _withServerScheme(String input, String selectedScheme) {
  final prefix = RegExp(r'^(https?)://', caseSensitive: false);
  var value = input;
  var scheme = selectedScheme;
  while (true) {
    final match = prefix.firstMatch(value);
    if (match == null) break;
    scheme = match.group(1)!.toLowerCase();
    value = value.substring(match.end).trimLeft();
  }
  return '$scheme://$value';
}

/// Three-step form to add a Jellyfin or Emby server:
/// 1. Probe URL candidates (`/System/Info/Public`).
/// 2. Username + password (`/Users/AuthenticateByName`) or Quick Connect
/// when supported by the selected [dialect].
/// 3. Persist via [ConnectionRegistry] and create a [ProfileConnection]
/// row binding the server to [targetProfile] (or the active profile,
/// if not provided). When the target *is* the active profile we also
/// register the client with the manager so libraries refresh
/// immediately; otherwise the binder picks it up on the next switch.
class AddJellyfinScreen extends StatefulWidget {
  /// When set, the new MediaBrowser connection is bound to this profile via a
  /// [ProfileConnection] row. When null, falls back to the currently active
  /// profile (typical for the global Connections screen entry point).
  final Profile? targetProfile;
  final MediaBrowserDialect dialect;
  final bool onboarding;
  final FutureOr<JellyfinConnectionAuthService> Function()? _authServiceFactory;
  final FutureOr<List<DiscoveredJellyfinServer>> Function()? _localDiscoveryFactory;

  const AddJellyfinScreen({
    super.key,
    this.targetProfile,
    this.dialect = MediaBrowserDialect.jellyfin,
    this.onboarding = false,
    @visibleForTesting this._authServiceFactory,
    @visibleForTesting this._localDiscoveryFactory,
  });

  @override
  State<AddJellyfinScreen> createState() => _AddJellyfinScreenState();
}

class _AddJellyfinScreenState extends State<AddJellyfinScreen>
    with AsyncFormStateMixin, QuickConnectFlowMixin, ControllerDisposerMixin {
  late final _urlController = createTextEditingController();
  late final _usernameController = createTextEditingController();
  late final _passwordController = createTextEditingController();
  final _urlFocus = FocusNode(debugLabel: 'AddJellyfin:Url');
  final _pairFocus = FocusNode(debugLabel: 'AddJellyfin:PairPhone');
  final _httpsFocus = FocusNode(debugLabel: 'AddJellyfin:Https');
  final _httpFocus = FocusNode(debugLabel: 'AddJellyfin:Http');
  final _findServerFocus = FocusNode(debugLabel: 'AddJellyfin:FindServer');
  final _changeServerFocus = FocusNode(debugLabel: 'AddJellyfin:ChangeServer');
  final _usernameFocus = FocusNode(debugLabel: 'AddJellyfin:Username');
  // Owned so the username field can advance focus on Enter; mobile keyboards
  // act on `textInputAction: next` automatically but TV remotes / hardware
  // keyboards need the explicit `onFieldSubmitted` handler below.
  final _passwordFocus = FocusNode(debugLabel: 'AddJellyfin:Password');
  final _passwordInput = TvTextInputController();
  final _signInFocus = FocusNode(debugLabel: 'AddJellyfin:SignIn');
  final _quickConnectFocus = FocusNode(debugLabel: 'AddJellyfin:QuickConnect');
  final _cancelQuickConnectFocus = FocusNode(debugLabel: 'AddJellyfin:CancelQuickConnect');
  final _discoveredServerFocusNodes = <String, FocusNode>{};
  final _formKey = GlobalKey<FormState>();

  JellyfinServerInfo? _serverInfo;
  JellyfinEndpointRaceResult? _serverEndpoint;
  List<DiscoveredJellyfinServer> _localServers = const [];
  bool _isDiscoveringLocalServers = true;
  bool _quickConnectEnabled = false;
  String _scheme = 'https';
  int _localDiscoveryAttemptId = 0;
  bool _manual = false;
  bool _nearby = false;
  bool get _choosing => widget.onboarding && !_manual && _serverInfo == null;

  @override
  void initState() {
    super.initState();
    if (!widget.onboarding) unawaited(_discoverLocalServers());
  }

  @override
  void dispose() {
    // Short-circuit any in-flight Quick Connect poll so it doesn't try to
    // setState after the widget is gone.
    endQuickConnectFlow();
    _urlFocus.dispose();
    _pairFocus.dispose();
    _httpsFocus.dispose();
    _httpFocus.dispose();
    _findServerFocus.dispose();
    _changeServerFocus.dispose();
    _usernameFocus.dispose();
    _passwordFocus.dispose();
    _signInFocus.dispose();
    _quickConnectFocus.dispose();
    _cancelQuickConnectFocus.dispose();
    for (final node in _discoveredServerFocusNodes.values) {
      node.dispose();
    }
    super.dispose();
  }

  Future<void> _discoverLocalServers() async {
    final attemptId = ++_localDiscoveryAttemptId;
    try {
      List<Connection> existingConnections = const <Connection>[];
      try {
        existingConnections = await context.read<ConnectionRegistry>().list();
      } on ProviderNotFoundException {
        // No ConnectionRegistry in the tree (tests / isolated subtrees).
      }
      final existing = existingConnections
          .whereType<JellyfinConnection>()
          .where((c) => c.dialect == widget.dialect)
          .map(
            (c) => DiscoveredJellyfinServer(
              address: c.baseUrl,
              id: c.serverMachineId,
              name: c.serverName,
              dialect: c.dialect,
            ),
          );

      final factory = widget._localDiscoveryFactory;
      final lanServers = factory != null
          ? await factory()
          : await JellyfinLanDiscoveryService().discover(
              dialect: widget.dialect,
              responseWindow: const Duration(milliseconds: 1300),
            );
      if (!mounted || attemptId != _localDiscoveryAttemptId) return;

      // Deduplicate by machine ID
      final combined = [...existing, ...lanServers];
      final seen = <String>{};
      final servers = JellyfinLanDiscoveryService.sortDiscoveredServers(combined.where((s) => seen.add(s.id)));
      setState(() {
        _localServers = servers;
        _isDiscoveringLocalServers = false;
        _syncDiscoveredServerFocusNodes(servers);
      });
    } catch (e, st) {
      appLogger.w('Add ${widget.dialect.productName} local discovery failed', error: e, stackTrace: st);
      if (!mounted || attemptId != _localDiscoveryAttemptId) return;
      setState(() => _isDiscoveringLocalServers = false);
    }
  }

  void _syncDiscoveredServerFocusNodes(List<DiscoveredJellyfinServer> servers) {
    for (final server in servers) {
      _discoveredServerFocusNodes.putIfAbsent(
        server.id,
        () => FocusNode(debugLabel: 'AddJellyfin:Discovered:${server.id}'),
      );
    }
  }

  void _clearResolvedServer() {
    _serverEndpoint = null;
    _serverInfo = null;
    _quickConnectEnabled = false;
  }

  Future<void> _useDiscoveredServer(DiscoveredJellyfinServer server) async {
    if (busy) return;
    setState(() {
      _urlController.text = server.address;
      _scheme = Uri.tryParse(server.address)?.scheme == 'http' ? 'http' : 'https';
      _clearResolvedServer();
    });
    await _probe();
  }

  Future<void> _probe() async {
    final addresses = _enteredUrls();
    final input = JellyfinEndpointDiscovery.buildUserInputCandidates(addresses, dialect: widget.dialect);
    // Keep the traditional default-port fallback for an explicitly selected
    // plain-HTTP host while respecting HTTPS for the default selection.
    final extra = <String>[];
    for (final address in addresses) {
      final uri = Uri.tryParse(address);
      if (uri != null && uri.scheme == 'http' && uri.host.isNotEmpty && !uri.hasPort) {
        extra.add(uri.replace(port: JellyfinEndpointDiscovery.defaultPort).toString());
      }
    }
    if (input.probeBaseUrls.isEmpty) {
      setErrorText(t.addServer.enterMediaBrowserUrlError(product: widget.dialect.productName));
      return;
    }
    final autoStartQuickConnect = await runAsync<bool>(
      () async {
        final auth = await _buildAuthService();
        final endpoint = await auth.raceEndpoints(
          [...input.probeBaseUrls, ...extra],
          baseUrlsToPersist: input.explicitBaseUrls,
          baseUrlValidationGroups: input.validationBaseUrlGroups,
        );
        final serverDialect = endpoint.serverInfo.dialect ?? widget.dialect;
        final qcEnabled = widget.dialect.supportsQuickConnect && serverDialect.supportsQuickConnect
            ? await auth.isQuickConnectEnabled(endpoint.activeBaseUrl)
            : false;
        if (!mounted) return false;
        setState(() {
          _serverEndpoint = endpoint;
          _serverInfo = endpoint.serverInfo;
          _quickConnectEnabled = qcEnabled;
          _urlController.text = endpoint.baseUrls.join('\n');
        });
        // On TV, typing a username/password with a remote is misery — auto-jump
        // to Quick Connect when the server supports it. Mirrors the
        // PlatformDetector.isTV() default in add_plex_account_screen.dart.
        final autoStart = qcEnabled && PlatformDetector.isTV();
        if (!autoStart) requestFocusAfterFrame(_usernameFocus);
        return autoStart;
      },
      errorMapper: (e) =>
          e is MediaServerUrlException ? e.display ?? e.message : t.addServer.couldNotReachServer(error: e.toString()),
    );
    // Sequenced after the probe's runAsync so busy stays set straight through
    // /QuickConnect/Initiate. Started from inside the probe body, the probe's
    // `finally` cleared busy mid-initiate, re-enabling the form — the focus
    // fallback from the removed tile/button then landed on the URL field and
    // auto-opened the TV keyboard over the Quick Connect panel.
    if (autoStartQuickConnect == true && mounted) await _startQuickConnect();
  }

  Future<void> _signIn() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final info = _serverInfo;
    final endpoint = _serverEndpoint;
    if (info == null || endpoint == null) {
      await _probe();
      return;
    }
    await runAsync<void>(
      () async {
        final auth = await _buildAuthService();
        final storage = await StorageService.getInstance();
        final deviceId = await storage.getOrCreateClientIdentifier();

        final connection = await auth.authenticateByName(
          baseUrl: endpoint.activeBaseUrl,
          baseUrls: endpoint.baseUrls,
          username: _usernameController.text,
          password: _passwordController.text,
          deviceId: deviceId,
          serverInfo: info,
        );

        if (!mounted) return;
        await _persistAndExit(connection);
      },
      errorMapper: (e) {
        if (e is MediaServerAuthException) return e.display ?? e.message;
        appLogger.e('Add ${widget.dialect.productName} failed', error: e);
        return t.addServer.signInFailed(error: e.toString());
      },
    );
  }

  Future<void> _pairWithPhone() async {
    final active = context.read<ActiveProfileProvider>();
    final owner = active.activeId;
    final generation = active.identityMutationGeneration;
    final connection = await showTvServerPairing(context, widget.dialect);
    if (!mounted || connection == null) return;
    if (active.activeId != owner || active.identityMutationGeneration != generation) {
      setErrorText(t.auth.pairingProfileChanged);
      return;
    }
    await runAsync<void>(() => _persistAndExit(connection), errorMapper: (_) => t.household.saveFailed);
  }

  Future<void> _startQuickConnect() async {
    final info = _serverInfo;
    final endpoint = _serverEndpoint;
    if (info == null || endpoint == null) return;
    if (!widget.dialect.supportsQuickConnect || !(info.dialect ?? widget.dialect).supportsQuickConnect) return;
    final attemptId = beginQuickConnectAttempt();
    await runAsync<void>(
      () async {
        final auth = await _buildAuthService();
        final storage = await StorageService.getInstance();
        final deviceId = await storage.getOrCreateClientIdentifier();

        final initiation = await auth.initiateQuickConnect(baseUrl: endpoint.activeBaseUrl, deviceId: deviceId);
        if (!isCurrentQuickConnectAttempt(attemptId)) return;
        // Show the waiting panel without a spinner — opt-out of busy mid-flow
        // so the user-visible state matches "we're polling, nothing for you to do".
        showQuickConnectCode(initiation.code);
        requestFocusAfterFrame(_cancelQuickConnectFocus);
        setBusy(false);

        final connection = await auth.authenticateByQuickConnect(
          baseUrl: endpoint.activeBaseUrl,
          baseUrls: endpoint.baseUrls,
          secret: initiation.secret,
          deviceId: deviceId,
          serverInfo: info,
          shouldCancel: () => quickConnectAborted(attemptId),
        );

        if (!isCurrentQuickConnectAttempt(attemptId)) return;
        if (connection == null) {
          // Either user cancelled or the secret expired before approval.
          // Cancellation is silent; expiry surfaces an error.
          hideQuickConnectCode();
          if (!quickConnectCancelled) setErrorText(t.auth.quickConnectExpired);
          return;
        }
        await _persistAndExit(connection);
      },
      errorMapper: (e) {
        if (e is MediaServerAuthException) return e.display ?? e.message;
        appLogger.e('Jellyfin Quick Connect failed', error: e);
        return t.addServer.quickConnectFailed(error: e.toString());
      },
      shouldApplyState: () => isCurrentQuickConnectAttempt(attemptId),
    );
    // Clear the QC panel after any error so the form re-shows.
    if (isCurrentQuickConnectAttempt(attemptId) && errorText != null && quickConnectCode != null) {
      hideQuickConnectCode();
    }
  }

  void _focusFirstDiscoveredServerOrFind() {
    if (_localServers.isEmpty) {
      _findServerFocus.requestFocus();
      return;
    }
    _discoveredServerFocusNodes[_localServers.first.id]?.requestFocus();
  }

  void _focusLastDiscoveredServerOrUrl() {
    if (_localServers.isEmpty) {
      _urlFocus.requestFocus();
      return;
    }
    _discoveredServerFocusNodes[_localServers.last.id]?.requestFocus();
  }

  List<String> _enteredUrls() => mediaBrowserAddresses(_urlController.text, scheme: _scheme);

  void _advanceToPassword() {
    if (!PlatformDetector.isTV()) {
      _passwordFocus.requestFocus();
      return;
    }
    // Let the username IME finish closing before opening the next session.
    _passwordInput.focusInputWithoutOpening();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && !busy && _serverInfo != null && _passwordFocus.hasFocus) {
          _passwordInput.focusAndOpenTextInput();
        }
      });
    });
  }

  /// Shared persistence path for both username/password and Quick Connect:
  /// atomically provision the optional first-run profile, connection, and
  /// ownership row, then bind and pop only after durable success.
  Future<void> _persistAndExit(JellyfinConnection connection) async {
    if (!mounted) return;
    final activeProvider = context.read<ActiveProfileProvider>();
    await activeProvider.initialize();
    if (!mounted) return;
    final targetProfile = widget.targetProfile;
    var boundProfile = targetProfile ?? activeProvider.active;
    if (shouldPromptForJellyfinProfileSelection(
      targetProfile: targetProfile,
      activeProfile: activeProvider.active,
      hasProfiles: activeProvider.profiles.isNotEmpty,
    )) {
      await Navigator.of(
        context,
        rootNavigator: true,
      ).push<bool>(MaterialPageRoute(builder: (_) => const ProfileSwitchScreen(requireSelection: true)));
      if (!mounted) return;
      boundProfile = activeProvider.active;
      if (boundProfile == null) {
        setErrorText(t.messages.noProfilesAvailable);
        return;
      }
    }

    Profile? firstRunProfile;
    if (shouldCreateLocalJellyfinProfile(
      targetProfile: targetProfile,
      activeProfile: boundProfile,
      hasProfiles: activeProvider.profiles.isNotEmpty,
    )) {
      final now = DateTime.now();
      firstRunProfile = Profile.local(
        id: 'local-${const Uuid().v4()}',
        displayName: connection.userName.isNotEmpty ? connection.userName : connection.serverName,
        sortOrder: now.millisecondsSinceEpoch,
        createdAt: now,
      );
      boundProfile = firstRunProfile;
    }

    final bindProfile = boundProfile;
    if (bindProfile == null) {
      setErrorText(t.messages.noProfilesAvailable);
      return;
    }

    await persistAndBindConnection(
      context: context,
      connection: connection,
      bindToProfile: ProfileConnection(
        profileId: bindProfile.id,
        connectionId: connection.id,
        userToken: connection.accessToken,
        userIdentifier: connection.userId,
        tokenAcquiredAt: DateTime.now(),
      ),
      firstRunProfile: firstRunProfile,
    );

    final boundToActive = bindProfile.id == activeProvider.activeId;
    if (!mounted) return;
    if (boundToActive) {
      await context.read<ActiveProfileBinder>().rebindIfActive(bindProfile.id);
    }

    if (!mounted) return;
    Navigator.of(context).pop(true);
  }

  Future<JellyfinConnectionAuthService> _buildAuthService() async {
    final authServiceFactory = widget._authServiceFactory;
    if (authServiceFactory != null) return await authServiceFactory();
    final clientVersion = await resolveJellyfinClientVersion();
    final identity = await DeviceIdentityService.resolve();
    return JellyfinConnectionAuthService(
      clientName: jellyfinClientName(identity),
      clientVersion: clientVersion,
      deviceName: jellyfinDeviceName(identity),
      dialect: widget.dialect,
    );
  }

  @override
  Widget build(BuildContext context) {
    final accent = widget.dialect == MediaBrowserDialect.emby ? const Color(0xff52b54b) : const Color(0xff9b7bda);
    final returnToMethods = widget.onboarding && (_manual || _nearby || _serverInfo != null);
    return PopScope(
      canPop: !returnToMethods,
      onPopInvokedWithResult: (popped, _) {
        if (popped || busy || !returnToMethods) return;
        if (quickConnectCode != null) {
          cancelQuickConnect();
          return;
        }
        setErrorText(null);
        setState(() {
          _usernameController.clear();
          _passwordController.clear();
          _clearResolvedServer();
          _manual = _nearby = false;
        });
      },
      child: Focus(
        canRequestFocus: false,
        onKeyEvent: (_, event) => handleBackKeyNavigation(context, event),
        child: ConnectionSetupScaffold(
          title: t.addServer.addMediaBrowserTitle(product: widget.dialect.productName),
          wideForm: widget.onboarding && _manual && _serverInfo == null,
          description: _choosing
              ? t.onboarding.method
              : _serverInfo != null
              ? t.onboarding.serverSignInHint
              : widget.onboarding
              ? ''
              : t.onboarding.serverAddressHint,
          emblem: BackendBadge(backend: widget.dialect.backend, size: 32, color: accent),
          child: Builder(
            builder: (context) {
              final theme = Theme.of(context);
              if (_choosing) return _methods(theme);
              return widget.dialect.supportsQuickConnect && quickConnectCode != null
                  ? QuickConnectCodePanel(
                      code: quickConnectCode!,
                      cancelFocusNode: _cancelQuickConnectFocus,
                      onCancel: cancelQuickConnect,
                      errorText: errorText,
                    )
                  : Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (MediaQuery.viewInsetsOf(context).bottom == 0 &&
                              (!widget.onboarding || _serverInfo != null)) ...[
                            Text(
                              _serverInfo == null ? t.onboarding.serverAddressTitle : t.onboarding.serverAccountTitle,
                              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 16),
                          ],
                          ..._buildBodyChildren(theme),
                        ],
                      ),
                    );
            },
          ),
        ),
      ),
    );
  }

  Widget _methods(ThemeData theme) {
    final pair = serverPairingEnabled && PlatformDetector.isTV();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (pair && !_nearby) ...[
          StudioChoice(
            label: t.auth.setUpWithPhone,
            hint: t.onboarding.scanHint,
            leading: const Icon(Icons.qr_code_rounded),
            autofocus: true,
            onPressed: busy ? null : _pairWithPhone,
          ),
          const SizedBox(height: 14),
        ],
        StudioChoice(
          label: _nearby ? t.common.refresh : t.onboarding.nearby,
          hint: _nearby ? null : t.onboarding.nearbyHint(product: widget.dialect.productName),
          leading: const Icon(Icons.wifi_rounded),
          autofocus: !pair,
          focusNode: _pairFocus,
          onPressed: busy || (_nearby && _isDiscoveringLocalServers)
              ? null
              : () async {
                  setErrorText(null);
                  setState(() {
                    _nearby = true;
                    _isDiscoveringLocalServers = true;
                  });
                  await _discoverLocalServers();
                  if (mounted && _nearby && _choosing && PlatformDetector.isTV()) {
                    requestFocusAfterFrame(
                      _localServers.isEmpty ? _findServerFocus : _discoveredServerFocusNodes[_localServers.first.id]!,
                    );
                  }
                },
        ),
        if (_nearby) ...[
          ..._buildLocalDiscoverySection(theme),
          if (!_isDiscoveringLocalServers && _localServers.isEmpty)
            Padding(padding: const EdgeInsets.only(top: 16), child: Text(t.onboarding.noNearby)),
        ],
        const SizedBox(height: 14),
        StudioChoice(
          label: t.onboarding.serverAddressTitle,
          hint: t.onboarding.manualHint,
          leading: const Icon(Icons.link_rounded),
          focusNode: _findServerFocus,
          onPressed: busy
              ? null
              : () {
                  setErrorText(null);
                  setState(() {
                    _manual = true;
                    _nearby = false;
                  });
                  if (PlatformDetector.isTV()) requestFocusAfterFrame(_urlFocus);
                },
        ),
        if (busy) const Center(child: CircularProgressIndicator()),
        ...buildInlineError(theme),
      ],
    );
  }

  List<Widget> _buildBodyChildren(ThemeData theme) {
    final inline =
        widget.onboarding &&
        _serverInfo == null &&
        MediaQuery.sizeOf(context).width >= 740 &&
        MediaQuery.orientationOf(context) == Orientation.landscape &&
        MediaQuery.textScalerOf(context).scale(14) <= 18;
    final submit = FocusableButton(
      focusNode: _findServerFocus,
      unfocusedOpacity: 1,
      borderRadius: 12,
      onNavigateUp: widget.onboarding ? () => _urlFocus.requestFocus() : _focusLastDiscoveredServerOrUrl,
      onNavigateLeft: inline ? () => _urlFocus.requestFocus() : null,
      onPressed: busy ? null : _probe,
      child: FilledButton.icon(
        onPressed: busy ? null : _probe,
        iconAlignment: IconAlignment.end,
        icon: busy ? const LoadingIndicatorBox() : const Icon(Icons.arrow_forward_rounded),
        label: Text(t.profiles.continueButton),
      ),
    );
    final address = FocusableTextFormField(
      controller: _urlController,
      focusNode: _urlFocus,
      // URL entry uses the native single-line IME even when pasted addresses wrap.
      tvTextInputPresentation: TvTextInputPresentation.platform,
      autofocus: true,
      tvTextInputAutoOpenBehavior: deferredUrlFieldAutoOpen,
      keyboardType: TextInputType.url,
      minLines: 1,
      maxLines: 4,
      autocorrect: false,
      enableSuggestions: false,
      enabled: !busy,
      onChanged: (_) {
        if (_serverInfo == null && _serverEndpoint == null && !_quickConnectEnabled) return;
        setState(() {
          _manual = widget.onboarding;
          _clearResolvedServer();
        });
      },
      onNavigateLeft: inline ? () => _httpsFocus.requestFocus() : null,
      onNavigateRight: inline ? () => _findServerFocus.requestFocus() : null,
      onNavigateUp: _serverInfo == null && !busy
          ? () => (inline || _scheme == 'https' ? _httpsFocus : _httpFocus).requestFocus()
          : null,
      onNavigateDown: _serverInfo == null
          ? widget.onboarding
                ? () => _findServerFocus.requestFocus()
                : _focusFirstDiscoveredServerOrFind
          : () => _changeServerFocus.requestFocus(),
      textInputAction: TextInputAction.go,
      onFieldSubmitted: busy ? null : (_) => _probe(),
      decoration: InputDecoration(
        labelText: inline ? t.onboarding.serverAddressTitle : t.addServer.serverUrls,
        filled: inline ? true : null,
        fillColor: inline ? const Color(0xff20293d) : null,
        focusedBorder: inline
            ? OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xffff9878), width: 2),
              )
            : null,
        hintText: widget.dialect.exampleBaseUrl.replaceFirst(RegExp(r'^https?://'), ''),
        helperText: !inline && _serverInfo == null ? t.addServer.serverUrlsHelper : null,
        helperMaxLines: 8,
        errorMaxLines: 8,
        prefixIcon: inline ? null : const AppIcon(Symbols.link_rounded, fill: 1),
      ),
      validator: (_) => _enteredUrls().isEmpty ? t.addServer.required : null,
    );
    if (inline) {
      return [
        const SizedBox(height: 12),
        Row(
          children: [
            Material(
              color: theme.colorScheme.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(12),
              child: DropdownButton<String>(
                focusNode: _httpsFocus,
                value: _scheme,
                underline: const SizedBox.shrink(),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                items: [
                  for (final protocol in ['https', 'http'])
                    DropdownMenuItem(value: protocol, child: Text('$protocol://')),
                ],
                onChanged: busy
                    ? null
                    : (value) {
                        if (value != null) setState(() => _scheme = value);
                      },
              ),
            ),
            const SizedBox(width: 8),
            Expanded(flex: 2, child: address),
            const SizedBox(width: 14),
            Flexible(child: submit),
          ],
        ),
        const SizedBox(height: 12),
        Text(t.addServer.serverUrlsHelper, style: theme.textTheme.bodyMedium),
        ...buildInlineError(theme),
      ];
    }
    return [
      if (_serverInfo == null) ...[
        if (!widget.onboarding && serverPairingEnabled && PlatformDetector.isTV()) ...[
          FocusableButton(
            focusNode: _pairFocus,
            onNavigateDown: () => _httpsFocus.requestFocus(),
            onPressed: busy ? null : _pairWithPhone,
            child: OutlinedButton.icon(
              onPressed: busy ? null : _pairWithPhone,
              icon: const Icon(Icons.qr_code_rounded),
              label: Text(t.auth.setUpWithPhone),
            ),
          ),
          const SizedBox(height: 12),
        ],
        Wrap(
          spacing: 10,
          runSpacing: 8,
          children: [
            for (final scheme in ['https', 'http'])
              FocusableWrapper(
                focusNode: scheme == 'https' ? _httpsFocus : _httpFocus,
                canRequestFocus: !busy,
                disableScale: true,
                borderRadius: 24,
                descendantsAreFocusable: false,
                onNavigateLeft: scheme == 'http' ? () => _httpsFocus.requestFocus() : null,
                onNavigateRight: scheme == 'https' ? () => _httpFocus.requestFocus() : null,
                onNavigateUp: !widget.onboarding && serverPairingEnabled && PlatformDetector.isTV()
                    ? _pairFocus.requestFocus
                    : null,
                onNavigateDown: () => _urlFocus.requestFocus(),
                onSelect: busy ? null : () => setState(() => _scheme = scheme),
                child: ChoiceChip(
                  key: ValueKey('server-scheme-$scheme'),
                  label: Text('$scheme://'),
                  selected: _scheme == scheme,
                  onSelected: busy ? null : (_) => setState(() => _scheme = scheme),
                ),
              ),
          ],
        ),
        const SizedBox(height: 12),
      ],
      address,
      if (_serverInfo == null) ...[
        if (!widget.onboarding) ..._buildLocalDiscoverySection(theme),
        const SizedBox(height: 16),
        submit,
      ] else ...[
        const SizedBox(height: 16),
        _buildServerCard(theme),
        const SizedBox(height: 16),
        FocusableTextFormField(
          controller: _usernameController,
          focusNode: _usernameFocus,
          autocorrect: false,
          enableSuggestions: false,
          enabled: !busy,
          onNavigateUp: () => _changeServerFocus.requestFocus(),
          textInputAction: TextInputAction.next,
          onFieldSubmitted: busy ? null : (_) => _advanceToPassword(),
          decoration: InputDecoration(
            labelText: t.addServer.username,
            prefixIcon: const AppIcon(Symbols.person_rounded, fill: 1),
          ),
          validator: (v) => v == null || v.trim().isEmpty ? t.addServer.required : null,
        ),
        const SizedBox(height: 12),
        FocusableTextFormField(
          controller: _passwordController,
          focusNode: _passwordFocus,
          tvTextInputController: _passwordInput,
          obscureText: true,
          enabled: !busy,
          textInputAction: TextInputAction.done,
          onFieldSubmitted: busy ? null : (_) => _signIn(),
          decoration: InputDecoration(
            labelText: t.addServer.password,
            prefixIcon: const AppIcon(Symbols.lock_rounded, fill: 1),
          ),
          // Empty passwords are valid on some MediaBrowser servers, so don't
          // require a value.
        ),
        const SizedBox(height: 16),
        FocusableButton(
          focusNode: _signInFocus,
          useBackgroundFocus: true,
          onPressed: busy ? null : _signIn,
          child: FilledButton.icon(
            onPressed: busy ? null : _signIn,
            icon: busy ? const LoadingIndicatorBox() : const AppIcon(Symbols.login_rounded, fill: 1),
            label: Text(t.addServer.signIn),
          ),
        ),
        if (widget.dialect.supportsQuickConnect && _quickConnectEnabled) ...[
          const SizedBox(height: 12),
          FocusableButton(
            focusNode: _quickConnectFocus,
            useBackgroundFocus: true,
            onPressed: busy ? null : _startQuickConnect,
            child: OutlinedButton.icon(
              onPressed: busy ? null : _startQuickConnect,
              icon: const AppIcon(Symbols.tap_and_play_rounded, fill: 1),
              label: Text(t.auth.useQuickConnect),
            ),
          ),
        ],
      ],
      ...buildInlineError(theme),
    ];
  }

  Widget _buildServerCard(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(tokens(context).radiusMd),
      ),
      child: Row(
        children: [
          const AppIcon(Symbols.cloud_done_rounded, fill: 1),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(_serverInfo!.serverName, style: theme.textTheme.titleSmall),
                Text(
                  '${widget.dialect.productName} ${_serverInfo!.version}',
                  style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.7)),
                ),
              ],
            ),
          ),
          Flexible(
            child: FocusableButton(
              focusNode: _changeServerFocus,
              useBackgroundFocus: true,
              onNavigateUp: () => _urlFocus.requestFocus(),
              onNavigateDown: () => _usernameFocus.requestFocus(),
              onPressed: busy
                  ? null
                  : () => setState(() {
                      _clearResolvedServer();
                    }),
              child: TextButton(
                onPressed: busy
                    ? null
                    : () => setState(() {
                        _clearResolvedServer();
                      }),
                child: Text(t.addServer.change),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildLocalDiscoverySection(ThemeData theme) {
    if (_isDiscoveringLocalServers) {
      return [
        const SizedBox(height: 16),
        Row(
          children: [
            const LoadingIndicatorBox(size: 16),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                t.addServer.searchingLocalMediaBrowserServers(product: widget.dialect.productName),
                style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.7)),
              ),
            ),
          ],
        ),
      ];
    }

    if (_localServers.isEmpty) return const [];
    final tokensRef = tokens(context);
    return [
      const SizedBox(height: 16),
      Text(
        t.addServer.localMediaBrowserServers(product: widget.dialect.productName),
        style: theme.textTheme.titleSmall,
      ),
      const SizedBox(height: 8),
      for (final (i, server) in _localServers.indexed) ...[
        if (i > 0) SizedBox(height: tokensRef.groupGap),
        _DiscoveredJellyfinServerTile(
          server: server,
          borderRadius: groupItemRadii(context, i, _localServers.length),
          focusNode: _discoveredServerFocusNodes[server.id],
          onNavigateUp: () {
            final index = _localServers.indexOf(server);
            if (index <= 0) {
              (widget.onboarding ? _pairFocus : _urlFocus).requestFocus();
              return;
            }
            _discoveredServerFocusNodes[_localServers[index - 1].id]?.requestFocus();
          },
          onNavigateDown: () {
            final index = _localServers.indexOf(server);
            if (index < 0 || index == _localServers.length - 1) {
              _findServerFocus.requestFocus();
              return;
            }
            _discoveredServerFocusNodes[_localServers[index + 1].id]?.requestFocus();
          },
          onTap: busy ? null : () => unawaited(_useDiscoveredServer(server)),
        ),
      ],
      const SizedBox(height: 8),
    ];
  }
}

class _DiscoveredJellyfinServerTile extends StatelessWidget {
  final DiscoveredJellyfinServer server;
  final BorderRadius borderRadius;
  final FocusNode? focusNode;
  final VoidCallback? onNavigateUp;
  final VoidCallback? onNavigateDown;
  final VoidCallback? onTap;

  const _DiscoveredJellyfinServerTile({
    required this.server,
    required this.borderRadius,
    required this.focusNode,
    required this.onNavigateUp,
    required this.onNavigateDown,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return FocusableWrapper(
      focusNode: focusNode,
      disableScale: true,
      // Border drawn by CardFocusBorder so it paints over the opaque Material.
      delegateFocusBorder: true,
      descendantsAreFocusable: false,
      onSelect: onTap,
      onNavigateUp: onNavigateUp,
      onNavigateDown: onNavigateDown,
      child: CardFocusBorder(
        borderRadii: borderRadius,
        strokeAlign: BorderSide.strokeAlignInside,
        child: Material(
          color: theme.colorScheme.surfaceContainerHighest,
          borderRadius: borderRadius,
          child: InkWell(
            onTap: onTap,
            borderRadius: borderRadius,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  const AppIcon(Symbols.dns_rounded, fill: 1),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: .start,
                      mainAxisSize: .min,
                      children: [
                        Text(server.name, style: theme.textTheme.titleSmall),
                        const SizedBox(height: 2),
                        Text(
                          server.address,
                          maxLines: 1,
                          overflow: .ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  const AppIcon(Symbols.chevron_right_rounded, fill: 1),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

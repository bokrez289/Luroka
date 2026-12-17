import '../../providers/multi_server_provider.dart';
import '../../services/jellyfin_client.dart';
import '../../media/ids.dart';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

import '../../i18n/strings.g.dart';
import '../../media/media_browser_dialect.dart';
import '../../profiles/active_profile_provider.dart';
import '../../services/kids_profile_service.dart';
import '../../services/jellyfin_lan_discovery_service.dart';
import '../../services/pairing_phone_auth.dart';
import '../../services/secure_server_pairing_client.dart';
import '../../services/cloud_backup_recovery.dart';
import '../../services/seerr/seerr_auth_service.dart';
import '../secure_transfer_qr_scanner.dart';

/// Experimental phone half of server pairing. The invitation can be pasted
/// until native QR/deep-link integration is ready.
class PhoneServerPairingScreen extends StatefulWidget {
  const PhoneServerPairingScreen({
    super.key,
    this.initialInvitation,
    this.relay,
    this.serverHttp,
    this.restoreOnly = false,
  });
  final bool restoreOnly;
  final Uri? initialInvitation;
  @visibleForTesting
  final ServerPairingClient? relay;
  @visibleForTesting
  final http.Client? serverHttp;
  @override
  State<PhoneServerPairingScreen> createState() => _PhoneServerPairingScreenState();
}

class _PhoneServerPairingScreenState extends State<PhoneServerPairingScreen> {
  late final _relay = widget.relay ?? ServerPairingClient();
  late final _serverHttp = widget.serverHttp ?? http.Client();
  late final _invite = TextEditingController(text: widget.initialInvitation?.toString());
  final _server = TextEditingController();
  final _username = TextEditingController();
  final _password = TextEditingController();
  final _recovery = TextEditingController();
  late bool _recoveryTransfer = widget.restoreOnly;
  PhonePairingAttempt? _attempt;
  String _backend = 'jellyfin';
  String _scheme = 'https';
  bool _confirmed = false;
  bool _busy = false;
  bool _sent = false;
  bool _terminal = false;
  Timer? _completionTimer;
  String? _error;
  ActiveProfileProvider? _activeProfiles;
  String? _ownerId;
  int? _identityGeneration;
  int _policyChanges = 0;

  @override
  void initState() {
    super.initState();
    _activeProfiles = context.read<ActiveProfileProvider?>();
    _ownerId = _activeProfiles?.activeId;
    _identityGeneration = _activeProfiles?.identityMutationGeneration;
    _activeProfiles?.addListener(_profileChanged);
    KidsProfileService.instance.addListener(_policyChanged);
    if (widget.initialInvitation != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) unawaited(_join());
      });
    }
  }

  bool get _authorized {
    final active = _activeProfiles;
    final owner = _ownerId;
    final kids = KidsProfileService.instance;
    final firstRun =
        owner == null &&
        active != null &&
        active.isInitialized &&
        active.profiles.isEmpty &&
        kids.activeId == null &&
        !kids.hasKids &&
        !kids.hasParentPin;
    return mounted &&
        active != null &&
        (owner != null || firstRun) &&
        active.activeId == owner &&
        active.identityMutationGeneration == _identityGeneration &&
        _policyChanges == 0 &&
        (kids.activeId == null || kids.activeId == owner) &&
        !kids.isActiveKids;
  }

  void _policyChanged() {
    _policyChanges++;
    if (_attempt != null && !_authorized) unawaited(_invalidateAuthorization());
  }

  void _profileChanged() {
    if (_attempt != null && !_authorized) unawaited(_invalidateAuthorization());
  }

  Future<void> _invalidateAuthorization() async {
    if (_terminal) return;
    _terminal = true;
    final attempt = _attempt;
    if (attempt != null) {
      try {
        await attempt.cancel();
      } catch (_) {
        // The relay session still expires after five minutes. Never surface
        // capabilities or transport details in an authorization error.
      }
    }
    if (mounted) {
      setState(() => _error = t.auth.pairingProfileChanged);
    }
  }

  bool _requireAuthorization() {
    if (_authorized) return true;
    unawaited(_invalidateAuthorization());
    return false;
  }

  Future<void> _join() async {
    if (_busy || !_requireAuthorization()) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final invitation = ServerPairingInvite.parse(Uri.parse(_invite.text.trim()));
      if (widget.restoreOnly && !invitation.recovery) {
        throw const FormatException('Scan the invitation from Restore cloud backup on your TV.');
      }
      final attempt = await _relay.join(invitation);
      if (!_authorized) {
        await attempt.cancel();
        return;
      }
      _invite.clear();
      setState(() {
        _recoveryTransfer = invitation.recovery;
        _attempt = attempt;
      });
    } catch (_) {
      if (mounted) setState(() => _error = 'Invitation invalid, expired, or unavailable. Try a new code.');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  List<Widget> _savedServerChoices() {
    final servers = context.watch<MultiServerProvider?>();
    final clients = [
      for (final id in servers?.onlineServerIds ?? <String>[])
        if (servers?.getClientForServer(ServerId(id)) case final JellyfinClient client)
          if (const {'http', 'https'}.contains(Uri.tryParse(client.connection.baseUrl)?.scheme)) client,
    ];
    if (clients.isEmpty) return const [];
    return [
      const Text('Use a server from this phone'),
      for (final client in clients)
        ListTile(
          leading: const Icon(Icons.dns_outlined),
          title: Text(client.connection.serverName),
          subtitle: Text(client.connection.userName),
          onTap: _busy
              ? null
              : () => setState(() {
                  _server.text = client.connection.baseUrl;
                  _scheme = Uri.parse(client.connection.baseUrl).scheme;
                  _username.text = client.connection.userName;
                  _backend = client.connection.dialect.name;
                }),
        ),
      const Text('Enter your password to create a separate TV session.'),
      const SizedBox(height: 12),
    ];
  }

  Future<void> _scan() async {
    final value = await scanSecureTransferQr(context, SecureTransferQrKind.pairing);
    if (!mounted || value == null) return;
    _invite.text = value;
    await _join();
  }

  Future<void> _authenticateAndSend() async {
    final attempt = _attempt;
    if (_busy || !_confirmed || attempt == null || !_requireAuthorization()) return;
    final input = _server.text.trim();
    final server = Uri.tryParse(input.contains('://') ? input : '$_scheme://$input');
    if (server == null || !const {'http', 'https'}.contains(server.scheme) || server.host.isEmpty) {
      setState(() => _error = 'Enter a valid HTTP or HTTPS server address.');
      return;
    }
    if (server.scheme == 'http') {
      final approved = await showDialog<bool>(
        context: context,
        builder: (dialog) => AlertDialog(
          title: Text(t.auth.pairingHttpPhoneTitle),
          content: Text(t.auth.pairingHttpPhoneWarning),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialog, false), child: Text(t.common.cancel)),
            TextButton(onPressed: () => Navigator.pop(dialog, true), child: Text(t.auth.pairingUseHttp)),
          ],
        ),
      );
      if (approved != true || !_requireAuthorization()) return;
    }
    final username = _username.text;
    final password = _password.text;
    _password.clear();
    var sending = false;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final connection = await authenticateServerForTv(
        client: _serverHttp,
        backend: _backend,
        baseUrl: server.toString(),
        username: username,
        password: password,
        allowInsecureHttp: server.scheme == 'http',
      );
      if (!_requireAuthorization()) return;
      sending = true;
      await attempt.sendConnection(connection);
      if (!_requireAuthorization()) return;
      _completeTransfer();
    } catch (_) {
      if (mounted) {
        setState(() {
          _terminal = sending;
          _error = sending
              ? 'Pairing could not be completed. Cancel and start a new pairing.'
              : 'Could not sign in. Check the server and try again.';
        });
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _sendRecovery() async {
    final attempt = _attempt;
    if (_busy || !_confirmed || attempt == null || !_requireAuthorization()) return;
    try {
      final code = CloudBackupRecoveryCode.parse(_recovery.text).reveal();
      setState(() {
        _busy = true;
        _error = null;
      });
      await attempt.sendRecoveryCode(code);
      _recovery.clear();
      if (_requireAuthorization()) _completeTransfer();
    } on FormatException {
      if (mounted) setState(() => _error = 'Enter a valid recovery code.');
    } catch (_) {
      if (mounted) {
        setState(() {
          _terminal = true;
          _error = 'Transfer failed. Start again on your TV.';
        });
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _sendIntegration(PhonePairingAttempt attempt, IntegrationPairingKind kind) async {
    if (_busy || !_confirmed || !_requireAuthorization()) return;
    if (kind == IntegrationPairingKind.seerr && SeerrAuthService.expandUrlCandidates(_server.text).isEmpty) {
      setState(() => _error = t.seerr.invalidUrl);
      return;
    }
    try {
      final input = switch (kind) {
        IntegrationPairingKind.seerr => PairedIntegrationInput.seerr(
          url: _server.text,
          identifier: _username.text,
          password: _password.text,
        ),
        IntegrationPairingKind.tmdb => PairedIntegrationInput.tmdb(_password.text),
      };
      setState(() {
        _busy = true;
        _error = null;
      });
      await attempt.sendIntegration(input);
      if (!mounted) return;
      _server.clear();
      _username.clear();
      _password.clear();
      if (_requireAuthorization()) _completeTransfer();
    } on FormatException {
      if (mounted) setState(() => _error = t.auth.pairingIntegrationInvalid);
    } catch (_) {
      if (mounted) {
        setState(() {
          _terminal = true;
          _error = t.auth.pairingExpired;
        });
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _completeTransfer() {
    setState(() => _sent = true);
    final route = ModalRoute.of(context);
    final navigator = Navigator.of(context);
    _completionTimer?.cancel();
    _completionTimer = Timer(const Duration(seconds: 4), () {
      if (!mounted || route == null || !route.isCurrent || !navigator.canPop()) return;
      navigator.pop();
    });
  }

  Future<void> _findServers() async {
    if (_busy || !_requireAuthorization()) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final dialect = _backend == 'emby' ? MediaBrowserDialect.emby : MediaBrowserDialect.jellyfin;
      final servers = await JellyfinLanDiscoveryService().discover(
        dialect: dialect,
        responseWindow: const Duration(milliseconds: 1500),
      );
      if (!mounted) return;
      if (servers.isEmpty) {
        setState(() => _error = 'No servers found. Enter the server address manually.');
        return;
      }
      final selected = await showDialog<String>(
        context: context,
        builder: (dialog) => AlertDialog(
          title: const Text('Choose a server'),
          content: SizedBox(
            width: 440,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (final server in servers)
                    ListTile(
                      title: Text(server.name),
                      subtitle: Text(server.address),
                      onTap: () => Navigator.pop(dialog, server.address),
                    ),
                ],
              ),
            ),
          ),
          actions: [TextButton(onPressed: () => Navigator.pop(dialog), child: Text(t.common.cancel))],
        ),
      );
      if (mounted && selected != null) {
        setState(() {
          _server.text = selected;
          _scheme = Uri.tryParse(selected)?.scheme == 'http' ? 'http' : 'https';
        });
      }
    } catch (_) {
      if (mounted) setState(() => _error = 'Could not discover servers. Enter the address manually.');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _confirm() {
    final attempt = _attempt;
    if (_requireAuthorization() && attempt != null && attempt.confirm(attempt.checkCode)) {
      setState(() => _confirmed = true);
    }
  }

  @override
  void dispose() {
    _completionTimer?.cancel();
    _activeProfiles?.removeListener(_profileChanged);
    KidsProfileService.instance.removeListener(_policyChanged);
    _invite.dispose();
    _server.dispose();
    _username.dispose();
    _password.dispose();
    _recovery.dispose();
    if (widget.serverHttp == null) _serverHttp.close();
    final attempt = _attempt;
    if (attempt == null || _sent) {
      if (widget.relay == null) _relay.close();
    } else {
      unawaited(
        attempt.cancel().catchError((Object _) {}).whenComplete(() {
          if (widget.relay == null) _relay.close();
        }),
      );
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final attempt = _attempt;
    final integration = attempt?.integration;
    return Scaffold(
      appBar: AppBar(title: Text(_recoveryTransfer ? t.auth.restoreCloudBackup : t.auth.connectTv)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.all(24),
                    margin: const EdgeInsets.only(bottom: 24),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          _recoveryTransfer ? Icons.settings_backup_restore_rounded : Icons.connected_tv_rounded,
                          size: 40,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          _recoveryTransfer
                              ? t.auth.restoreCloudBackup
                              : integration == null
                              ? 'A little help for your big screen'
                              : t.auth.pairingIntegrationTitle(name: integration.displayName),
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _recoveryTransfer
                              ? t.auth.pairingRecoveryInstructions
                              : integration == null
                              ? t.auth.pairingPhoneIntro
                              : t.auth.pairingIntegrationHint,
                        ),
                      ],
                    ),
                  ),
                  if (_busy) const LinearProgressIndicator(),
                  if (_sent)
                    Text(
                      _recoveryTransfer
                          ? t.auth.recoverySent
                          : integration == null
                          ? 'Connection sent. Finish setup on your TV.'
                          : t.auth.pairingFinishOnTv,
                    )
                  else if (attempt == null) ...[
                    Text(t.auth.pairingScanOrPaste),
                    OutlinedButton.icon(
                      onPressed: _busy ? null : _scan,
                      icon: const Icon(Icons.qr_code_scanner),
                      label: Text(t.auth.pairingScanTv),
                    ),
                    TextField(
                      controller: _invite,
                      autocorrect: false,
                      enableSuggestions: false,
                      decoration: InputDecoration(labelText: t.auth.pairingTvInvitation),
                    ),
                    const SizedBox(height: 16),
                    FilledButton(onPressed: _busy ? null : _join, child: Text(t.common.connect)),
                  ] else if (!_confirmed) ...[
                    Text(t.auth.pairingCheckTvCode(code: attempt.checkCode)),
                    const SizedBox(height: 16),
                    FilledButton(onPressed: _busy ? null : _confirm, child: Text(t.auth.pairingCodesMatch)),
                  ] else if (_recoveryTransfer) ...[
                    Text(t.auth.pairingRecoveryInstructions),
                    TextField(
                      controller: _recovery,
                      obscureText: true,
                      autocorrect: false,
                      enableSuggestions: false,
                      decoration: InputDecoration(labelText: t.auth.recoveryCodeLabel),
                    ),
                    TextButton.icon(
                      onPressed: _busy
                          ? null
                          : () async {
                              final code = await scanSecureTransferQr(context, SecureTransferQrKind.recovery);
                              if (mounted && code != null) _recovery.text = code;
                            },
                      icon: const Icon(Icons.qr_code_scanner),
                      label: Text(t.auth.recoveryCodeScan),
                    ),
                    FilledButton(
                      onPressed: _busy || _terminal ? null : _sendRecovery,
                      child: Text(t.auth.pairingSendTv),
                    ),
                  ] else if (integration != null) ...[
                    if (integration == IntegrationPairingKind.seerr) ...[
                      TextField(
                        controller: _server,
                        keyboardType: TextInputType.url,
                        enabled: !_busy && !_terminal,
                        autocorrect: false,
                        enableSuggestions: false,
                        decoration: InputDecoration(
                          labelText: t.seerr.serverUrl,
                          hintText: 'https://seerr.example.com',
                        ),
                      ),
                      TextField(
                        controller: _username,
                        enabled: !_busy && !_terminal,
                        autocorrect: false,
                        enableSuggestions: false,
                        decoration: InputDecoration(labelText: t.auth.pairingUsernameOrEmail),
                      ),
                    ],
                    TextField(
                      controller: _password,
                      enabled: !_busy && !_terminal,
                      obscureText: true,
                      autocorrect: false,
                      enableSuggestions: false,
                      decoration: InputDecoration(
                        labelText: integration == IntegrationPairingKind.tmdb
                            ? t.lurokaDiscovery.apiKey
                            : t.addServer.password,
                      ),
                    ),
                    if (integration == IntegrationPairingKind.seerr)
                      Text(t.auth.pairingSeerrOptional, style: Theme.of(context).textTheme.bodySmall),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: _busy || _terminal ? null : () => unawaited(_sendIntegration(attempt, integration)),
                      child: Text(t.auth.pairingSendTv),
                    ),
                  ] else ...[
                    ..._savedServerChoices(),
                    Text(t.auth.pairingServerLoginHint),
                    const SizedBox(height: 12),
                    const Text('Server type'),
                    const SizedBox(height: 8),
                    SegmentedButton<String>(
                      segments: const [
                        ButtonSegment(value: 'emby', label: Text('Emby')),
                        ButtonSegment(value: 'jellyfin', label: Text('Jellyfin')),
                      ],
                      selected: {_backend},
                      onSelectionChanged: _busy ? null : (values) => setState(() => _backend = values.single),
                    ),
                    TextButton.icon(
                      onPressed: _busy ? null : _findServers,
                      icon: const Icon(Icons.travel_explore),
                      label: const Text('Find servers on this network'),
                    ),
                    const SizedBox(height: 16),
                    SegmentedButton<String>(
                      segments: const [
                        ButtonSegment(value: 'https', label: Text('HTTPS'), icon: Icon(Icons.lock_outline)),
                        ButtonSegment(value: 'http', label: Text('HTTP'), icon: Icon(Icons.lock_open)),
                      ],
                      selected: {_scheme},
                      onSelectionChanged: _busy
                          ? null
                          : (values) => setState(() {
                              _scheme = values.single;
                              final uri = Uri.tryParse(_server.text.trim());
                              if (uri != null && uri.hasScheme) _server.text = uri.replace(scheme: _scheme).toString();
                            }),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _server,
                      onChanged: (value) {
                        final scheme = Uri.tryParse(value.trim())?.scheme;
                        if (scheme == 'http' || scheme == 'https') setState(() => _scheme = scheme!);
                      },
                      keyboardType: TextInputType.url,
                      autocorrect: false,
                      enableSuggestions: false,
                      decoration: InputDecoration(
                        labelText: t.seerr.serverUrl,
                        hintText: 'media.example.com',
                        border: const OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 20),
                    TextField(
                      controller: _username,
                      autocorrect: false,
                      enableSuggestions: false,
                      decoration: InputDecoration(labelText: t.addServer.username),
                    ),
                    const SizedBox(height: 20),
                    TextField(
                      controller: _password,
                      obscureText: true,
                      autocorrect: false,
                      enableSuggestions: false,
                      decoration: InputDecoration(labelText: t.addServer.password),
                    ),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: _busy || _terminal ? null : _authenticateAndSend,
                      child: const Text('Sign in and send'),
                    ),
                  ],
                  if (_error != null) ...[
                    const SizedBox(height: 12),
                    Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

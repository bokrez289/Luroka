import 'dart:async';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import '../../i18n/strings.g.dart';
import '../../widgets/secure_transfer_qr.dart';

import '../../connection/connection.dart';
import '../../media/media_browser_dialect.dart';
import '../../profiles/active_profile_provider.dart';
import '../../services/kids_profile_service.dart';
import '../../services/paired_server_validation.dart';
import '../../services/secure_server_pairing_client.dart';
import '../../utils/dialogs.dart';
import '../../widgets/dialog_action_button.dart';

/// Enabled for owner-authorized public testing. A build define can disable it.
const serverPairingEnabled = bool.fromEnvironment('LUROKA_SERVER_PAIRING_ENABLED', defaultValue: true);

Future<JellyfinConnection?> showTvServerPairing(
  BuildContext context,
  MediaBrowserDialect dialect, {
  @visibleForTesting ServerPairingClient? relay,
  @visibleForTesting http.Client? validationClient,
  @visibleForTesting void Function(ServerPairingInvite)? onInvitation,
}) => showScopedDialog<JellyfinConnection>(
  context: context,
  barrierDismissible: false,
  builder: (_) => _TvServerPairingDialog<JellyfinConnection>(
    dialect: dialect,
    relay: relay,
    onInvitation: onInvitation,
    finish: (context, attempt, current) => _validateServer(context, attempt, current, validationClient),
  ),
);

Future<PairedIntegrationInput?> showTvIntegrationPairing(BuildContext context, IntegrationPairingKind integration) =>
    showScopedDialog<PairedIntegrationInput>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _TvServerPairingDialog<PairedIntegrationInput>(
        integration: integration,
        finish: (_, attempt, _) => attempt.takeIntegration(),
      ),
    );

Future<JellyfinConnection?> _validateServer(
  BuildContext context,
  TvPairingAttempt attempt,
  bool Function() current,
  http.Client? validationClient,
) async {
  final paired = await attempt.takeConnection();
  if (!context.mounted || !current()) return null;
  final insecure = Uri.parse(paired.baseUrl).scheme == 'http';
  if (insecure) {
    final approved = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(t.auth.pairingHttpTvTitle),
        content: Text(t.auth.pairingHttpTvWarning),
        actions: [
          TextButton(autofocus: true, onPressed: () => Navigator.pop(dialog, false), child: Text(t.common.cancel)),
          TextButton(onPressed: () => Navigator.pop(dialog, true), child: Text(t.auth.pairingUseHttp)),
        ],
      ),
    );
    if (approved != true) throw const FormatException('HTTP not approved');
  }
  if (!current()) return null;
  final client = validationClient ?? http.Client();
  try {
    return await validatePairedServer(paired, client: client, allowInsecureHttp: insecure);
  } finally {
    if (validationClient == null) client.close();
  }
}

class _TvServerPairingDialog<T> extends StatefulWidget {
  const _TvServerPairingDialog({required this.finish, this.dialect, this.integration, this.relay, this.onInvitation});
  final MediaBrowserDialect? dialect;
  final IntegrationPairingKind? integration;
  final Future<T?> Function(BuildContext, TvPairingAttempt, bool Function()) finish;
  final ServerPairingClient? relay;
  final void Function(ServerPairingInvite)? onInvitation;
  @override
  State<_TvServerPairingDialog<T>> createState() => _TvServerPairingDialogState<T>();
}

class _TvServerPairingDialogState<T> extends State<_TvServerPairingDialog<T>> {
  late final _relay = widget.relay ?? ServerPairingClient();
  TvPairingAttempt? _attempt;
  Timer? _timer;
  bool _polling = false;
  bool _completing = false;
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
    if (_authorized) {
      unawaited(_start());
    } else {
      _error = t.auth.pairingAdultOnly;
    }
  }

  bool get _authorized {
    final active = _activeProfiles;
    final owner = _ownerId;
    final kids = KidsProfileService.instance;
    // First-run server setup precedes profile creation. It is safe to start a
    // pairing without an owner only while this remains a genuinely empty,
    // initialized installation with no retained parental policy.
    final firstRun =
        widget.integration == null &&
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
    if (_error != null) return;
    _timer?.cancel();
    final attempt = _attempt;
    if (attempt != null) {
      try {
        await attempt.cancel();
      } catch (_) {
        // The in-memory relay expires the attempt if cancellation races with
        // delivery. Do not expose relay capabilities in the UI or logs.
      }
    }
    if (mounted) setState(() => _error = t.auth.pairingProfileChanged);
  }

  bool _requireAuthorization() {
    if (_authorized) return true;
    unawaited(_invalidateAuthorization());
    return false;
  }

  Future<void> _start() async {
    if (!_requireAuthorization()) return;
    try {
      final attempt = await _relay.createTvAttempt(integration: widget.integration, dialect: widget.dialect);
      if (!_authorized) {
        await attempt.cancel();
        return;
      }
      setState(() => _attempt = attempt);
      widget.onInvitation?.call(attempt.invite);
      _timer = Timer.periodic(const Duration(seconds: 2), (_) => unawaited(_poll()));
      await _poll();
    } catch (_) {
      if (mounted) setState(() => _error = t.auth.pairingServiceUnavailable);
    }
  }

  Future<void> _poll() async {
    final attempt = _attempt;
    if (!_requireAuthorization() || attempt == null || _polling || _completing || _error != null) return;
    _polling = true;
    try {
      await attempt.poll();
      if (!mounted) return;
      setState(() {});
      if (attempt.hasPayload) await _complete();
    } catch (_) {
      if (mounted) setState(() => _error = t.auth.pairingExpired);
      _timer?.cancel();
    } finally {
      _polling = false;
    }
  }

  Future<void> _complete() async {
    final attempt = _attempt;
    if (_completing || attempt == null || !attempt.hasPayload || !_requireAuthorization()) return;
    setState(() => _completing = true);
    try {
      final code = attempt.checkCode;
      if (code == null || !attempt.confirm(code)) throw StateError('Pairing expired');
      final result = await widget.finish(context, attempt, _requireAuthorization);
      if (!mounted || !_requireAuthorization() || result == null) return;
      Navigator.of(context).pop(result);
    } catch (_) {
      if (mounted && _authorized) {
        setState(() => _error = widget.integration == null ? t.auth.pairingVerifyFailed : t.auth.pairingExpired);
      }
    } finally {
      if (mounted) setState(() => _completing = false);
    }
  }

  @override
  void dispose() {
    _activeProfiles?.removeListener(_profileChanged);
    KidsProfileService.instance.removeListener(_policyChanged);
    _timer?.cancel();
    final attempt = _attempt;
    if (attempt == null) {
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
    final code = attempt?.checkCode;
    final name = widget.dialect?.productName ?? widget.integration!.displayName;
    final size = MediaQuery.sizeOf(context);
    final qrSize = (size.height * .34).clamp(130.0, 220.0);
    final stacked = size.width < 600;
    return AlertDialog(
      scrollable: true,
      title: Text(t.auth.pairingIntegrationTitle(name: name)),
      content: SizedBox(
        width: 650,
        child: _error != null
            ? Text(_error!)
            : attempt == null
            ? const Center(child: CircularProgressIndicator())
            : Flex(
                direction: stacked ? Axis.vertical : Axis.horizontal,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox.square(
                    dimension: qrSize,
                    child: SecureTransferQr(data: attempt.invite.toBrowserUri().toString(), size: qrSize),
                  ),
                  const SizedBox(width: 24, height: 16),
                  Expanded(
                    flex: stacked ? 0 : 1,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(t.auth.pairingScanInvitation),
                        const SizedBox(height: 16),
                        if (code == null)
                          Text(t.auth.pairingWaitForPhone)
                        else ...[
                          Text(t.auth.pairingComparePhone),
                          Text(
                            code,
                            key: const ValueKey('tv-pairing-check-code'),
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                          Text(t.auth.pairingConfirmOnPhone),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
      ),
      actions: [DialogActionButton(label: t.common.cancel, onPressed: () => Navigator.pop(context))],
    );
  }
}

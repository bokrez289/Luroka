import 'dart:convert';

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:http/http.dart' as http;

import '../media/media_browser_dialect.dart';
import 'secure_server_pairing_crypto.dart';
import 'cloud_backup_recovery.dart';

enum IntegrationPairingKind {
  seerr('e', 'Seerr'),
  tmdb('t', 'TMDB');

  const IntegrationPairingKind(this.wireCode, this.displayName);
  final String wireCode;
  final String displayName;
}

/// A QR invitation contains no server address, username, token or password.
/// Its fragment contains a secret and must never be sent to a web server or log.
final class ServerPairingInvite {
  const ServerPairingInvite({
    required this.sessionId,
    required this.tvPublicKey,
    this.recovery = false,
    this.secret,
    this.integration,
  }) : assert(integration == null || (!recovery && secret != null));
  final String sessionId;
  final String tvPublicKey;
  final bool recovery;
  final String? secret;
  final IntegrationPairingKind? integration;

  // Keep the deployed v3.s browser and native link formats. Only the public
  // routing ID is tagged; the QR secret, auth tokens and keys stay random.
  static const _embyTag = 'Lrk1E_';
  MediaBrowserDialect get serverDialect =>
      !recovery && integration == null && secret != null && sessionId.startsWith(_embyTag)
      ? MediaBrowserDialect.emby
      : MediaBrowserDialect.jellyfin;

  String get _fragment => secret == null
      ? '${recovery ? 'v2' : 'v1'}.$sessionId.$tvPublicKey'
      : 'v3.${integration?.wireCode ?? (recovery ? 'r' : 's')}.$sessionId.$tvPublicKey.$secret';
  Uri toUri() => Uri(scheme: 'luroka', host: 'pair', fragment: _fragment);
  Uri toBrowserUri() => Uri.https('connect.luroka.app', '/pair').replace(fragment: _fragment);

  static ServerPairingInvite parse(Uri uri) {
    final appLink = uri.scheme == 'luroka' && uri.host == 'pair' && uri.path.isEmpty && !uri.hasPort;
    final webLink = uri.scheme == 'https' && uri.host == 'connect.luroka.app' && uri.path == '/pair' && !uri.hasPort;
    if ((!appLink && !webLink) || uri.hasQuery || uri.userInfo.isNotEmpty) {
      throw const FormatException('Invalid pairing invitation');
    }
    final parts = uri.fragment.split('.');
    if (parts.length == 5 &&
        parts[0] == 'v3' &&
        const {'r', 's', 'e', 't'}.contains(parts[1]) &&
        _validValue(parts[2]) &&
        _validValue(parts[3]) &&
        _validValue(parts[4])) {
      return ServerPairingInvite(
        sessionId: parts[2],
        tvPublicKey: parts[3],
        secret: parts[4],
        recovery: parts[1] == 'r',
        integration: IntegrationPairingKind.values.where((kind) => kind.wireCode == parts[1]).firstOrNull,
      );
    }
    if (parts.length != 3 ||
        !const {'v1', 'v2'}.contains(parts[0]) ||
        !_validValue(parts[1]) ||
        !_validValue(parts[2])) {
      throw const FormatException('Invalid pairing invitation');
    }
    return ServerPairingInvite(sessionId: parts[1], tvPublicKey: parts[2], recovery: parts[0] == 'v2');
  }
}

/// Short-lived encrypted phone-to-TV transfer over the pairing relay.
final class ServerPairingClient {
  ServerPairingClient({http.Client? client})
    : _client = client ?? http.Client(),
      _ownsClient = client == null,
      _base = Uri.https('connect.luroka.app');

  @visibleForTesting
  ServerPairingClient.forTesting({required http.Client client, required Uri base}) : this._(client, base);

  ServerPairingClient._(this._client, this._base) : _ownsClient = false {
    if (_base.scheme != 'https' ||
        _base.userInfo.isNotEmpty ||
        _base.hasQuery ||
        _base.hasFragment ||
        (_base.path.isNotEmpty && _base.path != '/')) {
      throw ArgumentError('Invalid pairing endpoint');
    }
  }

  final http.Client _client;
  final bool _ownsClient;
  final Uri _base;
  static const _timeout = Duration(seconds: 20);
  static const _maxResponse = 64 * 1024;

  Future<TvPairingAttempt> createTvAttempt({IntegrationPairingKind? integration, MediaBrowserDialect? dialect}) async {
    final randomId = ServerPairingKeyPair.newSessionId();
    final tag = dialect == MediaBrowserDialect.emby ? ServerPairingInvite._embyTag : 'Lrk1J_';
    final id = dialect == null ? randomId : tag + randomId.substring(tag.length);
    final auth = ServerPairingKeyPair.newSessionId();
    final keys = await ServerPairingKeyPair.create(sessionId: id, isTv: true);
    final response = await _request('POST', '/v1/pairings', id, auth, {'publicKey': keys.publicKey});
    if (response.status != 201) throw const PairingTransportException();
    return TvPairingAttempt._(this, id, auth, keys, ServerPairingKeyPair.newSessionId(), integration);
  }

  Future<PhonePairingAttempt> join(ServerPairingInvite invite) async {
    // Parse and validate even when an invite was constructed programmatically.
    final checked = ServerPairingInvite.parse(invite.toUri());
    final auth = ServerPairingKeyPair.newSessionId();
    final keys = await ServerPairingKeyPair.create(sessionId: checked.sessionId, isTv: false);
    final session = await keys.connect(
      checked.tvPublicKey,
      invitationSecret: checked.secret,
      integrationPurpose: checked.integration?.name,
    );
    final response = await _request('POST', '/v1/pairings/join', checked.sessionId, auth, {
      'publicKey': keys.publicKey,
    });
    if (response.status != 204) throw const PairingTransportException();
    return PhonePairingAttempt._(this, checked.sessionId, auth, session, checked.integration);
  }

  Future<({int status, String body})> _request(
    String method,
    String path,
    String id,
    String auth, [
    Map<String, Object?>? jsonBody,
  ]) async {
    final request = http.Request(method, _base.replace(path: path))
      ..followRedirects = false
      ..headers.addAll({'Cache-Control': 'no-store', 'X-Luroka-Pair-Session': id, 'X-Luroka-Pair-Auth': auth});
    if (jsonBody != null) {
      request.headers['Content-Type'] = 'application/json';
      request.body = jsonEncode(jsonBody);
    }
    final response = await _client.send(request).timeout(_timeout);
    if (response.contentLength != null && response.contentLength! > _maxResponse) {
      throw const PairingTransportException();
    }
    final bytes = <int>[];
    await for (final chunk in response.stream.timeout(_timeout)) {
      if (bytes.length + chunk.length > _maxResponse) throw const PairingTransportException();
      bytes.addAll(chunk);
    }
    return (status: response.statusCode, body: utf8.decode(bytes));
  }

  void close() {
    if (_ownsClient) _client.close();
  }
}

final class TvPairingAttempt {
  TvPairingAttempt._(this._client, this._id, this._auth, this._keys, this._secret, this._integration)
    : _age = Stopwatch()..start();
  final ServerPairingClient _client;
  final String _id;
  final String _auth;
  final ServerPairingKeyPair _keys;
  final String _secret;
  final IntegrationPairingKind? _integration;
  final Stopwatch _age;
  String? _phonePublic;
  PairingSession? _session;
  String? _pendingEnvelope;
  bool _polling = false;
  bool _closed = false;

  ServerPairingInvite get invite =>
      ServerPairingInvite(sessionId: _id, tvPublicKey: _keys.publicKey, secret: _secret, integration: _integration);
  String? get checkCode => _session?.checkCode;
  bool get hasPayload => _pendingEnvelope != null;
  bool confirm(String code) =>
      !_closed && _age.elapsed < const Duration(minutes: 5) && (_session?.confirm(code) ?? false);

  /// Polling stores ciphertext in memory until the caller accepts it. The v3
  /// session key is bound to the secret carried only in the QR fragment.
  Future<void> poll() async {
    _checkAge(_age);
    if (_closed) throw StateError('Pairing is closed');
    if (_pendingEnvelope != null || _polling) return;
    _polling = true;
    try {
      final response = await _client._request('GET', '/v1/pairings', _id, _auth);
      if (_closed) return;
      if (response.status != 200) throw const PairingTransportException();
      final data = jsonDecode(response.body);
      if (data is! Map || data.keys.any((k) => k != 'peerPublicKey' && k != 'payload')) {
        throw const FormatException('Invalid pairing response');
      }
      final peer = data['peerPublicKey'];
      if (peer != null) {
        if (peer is! String || !_validValue(peer) || (_phonePublic != null && _phonePublic != peer)) {
          throw const FormatException('Invalid pairing peer');
        }
        if (_session == null) {
          _phonePublic = peer;
          _session = await _keys.connect(peer, invitationSecret: _secret, integrationPurpose: _integration?.name);
          if (_closed) return;
        }
      }
      if (data.containsKey('payload')) {
        if (_session == null || data['payload'] is! Map) throw const FormatException('Invalid pairing payload');
        _pendingEnvelope = jsonEncode(data['payload']);
      }
    } finally {
      _polling = false;
    }
  }

  Future<PairedServerConnection> takeConnection() async {
    if (_integration != null) throw StateError('Wrong pairing type');
    return PairedServerConnection.fromJson(await _takePayload());
  }

  Future<String> takeRecoveryCode() async {
    if (_integration != null) throw StateError('Wrong pairing type');
    final payload = await _takePayload();
    if (payload.length != 2 || payload['type'] != 'recovery' || payload['code'] is! String) {
      throw const FormatException('Invalid recovery payload');
    }
    return CloudBackupRecoveryCode.parse(payload['code'] as String).reveal();
  }

  Future<PairedIntegrationInput> takeIntegration() async {
    final kind = _integration;
    if (kind == null) throw StateError('Wrong pairing type');
    return PairedIntegrationInput._fromJson(kind, await _takePayload());
  }

  Future<Map<String, dynamic>> _takePayload() async {
    _checkAge(_age);
    if (_closed || _session == null || _pendingEnvelope == null) throw StateError('Pairing is incomplete');
    final result = await _session!.decrypt(_pendingEnvelope!);
    if (_closed) throw StateError('Pairing is closed');
    _pendingEnvelope = null;
    return result;
  }

  Future<void> cancel() async {
    _closed = true;
    _pendingEnvelope = null;
    final response = await _client._request('DELETE', '/v1/pairings', _id, _auth);
    if (response.status != 204 && response.status != 404) throw const PairingTransportException();
  }
}

final class PhonePairingAttempt {
  PhonePairingAttempt._(this._client, this._id, this._auth, this._session, this.integration)
    : _age = Stopwatch()..start();
  final ServerPairingClient _client;
  final String _id;
  final String _auth;
  final PairingSession _session;
  final IntegrationPairingKind? integration;
  final Stopwatch _age;
  bool _closed = false;
  String get checkCode => _session.checkCode;
  bool confirm(String code) => !_closed && _age.elapsed < const Duration(minutes: 5) && _session.confirm(code);

  /// This explicitly typed payload contains an access token, never a password.
  Future<void> sendConnection(PairedServerConnection connection) async {
    if (integration != null) throw StateError('Wrong pairing type');
    return _sendPayload(connection.toJson());
  }

  Future<void> sendRecoveryCode(String code) async {
    if (integration != null) throw StateError('Wrong pairing type');
    final checked = CloudBackupRecoveryCode.parse(code).reveal();
    return _sendPayload({'type': 'recovery', 'code': checked});
  }

  Future<void> sendIntegration(PairedIntegrationInput input) {
    if (input.kind != integration) throw StateError('Wrong pairing type');
    return _sendPayload(input._toJson());
  }

  Future<void> _sendPayload(Map<String, Object?> payload) async {
    if (_closed) throw StateError('Pairing is closed');
    _checkAge(_age);
    final envelope = await _session.encrypt(payload);
    if (_closed) throw StateError('Pairing is closed');
    _checkAge(_age);
    final response = await _client._request(
      'PUT',
      '/v1/pairings/payload',
      _id,
      _auth,
      Map<String, Object?>.from(jsonDecode(envelope) as Map),
    );
    if (response.status != 204) throw const PairingTransportException();
  }

  /// Cancel the whole pairing, including an undelivered encrypted payload.
  /// The relay removes it atomically; if TV delivery won the race, the TV
  /// still has to pass its own authorization and server-validation checks.
  Future<void> cancel() async {
    _closed = true;
    final response = await _client._request('DELETE', '/v1/pairings/join', _id, _auth);
    if (response.status != 204 && response.status != 404) throw const PairingTransportException();
  }
}

/// One integration's form input. Only the matching native TV form may use it.
final class PairedIntegrationInput {
  PairedIntegrationInput.seerr({required String url, String identifier = '', String password = ''})
    : this._(IntegrationPairingKind.seerr, url.trim(), identifier.trim(), password);

  PairedIntegrationInput.tmdb(String apiKey) : this._(IntegrationPairingKind.tmdb, '', '', apiKey.trim());

  PairedIntegrationInput._(this.kind, this.url, this.identifier, this.secret) {
    if (url.length > 2048 ||
        identifier.length > 512 ||
        secret.length > 4096 ||
        (kind == IntegrationPairingKind.seerr && (url.isEmpty || identifier.isEmpty != secret.isEmpty)) ||
        (kind == IntegrationPairingKind.tmdb && (url.isNotEmpty || identifier.isNotEmpty || secret.isEmpty))) {
      throw const FormatException('Invalid integration settings');
    }
  }

  final IntegrationPairingKind kind;
  final String url;
  final String identifier;
  final String secret;

  Map<String, Object?> _toJson() => {'type': kind.name, 'url': url, 'identifier': identifier, 'secret': secret};

  factory PairedIntegrationInput._fromJson(IntegrationPairingKind kind, Map<String, dynamic> data) {
    final url = data['url'];
    final identifier = data['identifier'];
    final secret = data['secret'];
    if (data.length != 4 || data['type'] != kind.name || url is! String || identifier is! String || secret is! String) {
      throw const FormatException('Invalid integration settings');
    }
    return PairedIntegrationInput._(kind, url, identifier, secret);
  }
}

void _checkAge(Stopwatch age) {
  if (age.elapsed >= const Duration(minutes: 5)) throw StateError('Pairing has expired');
}

/// Minimal allowlisted connection data; unknown fields and passwords are never
/// accepted by this transfer format. Connection validation is still required
/// before persisting it on the TV.
final class PairedServerConnection {
  PairedServerConnection({
    required this.backend,
    required this.baseUrl,
    required this.serverId,
    required this.serverName,
    required this.userId,
    required this.userName,
    required this.deviceId,
    required this.accessToken,
  }) {
    final uri = Uri.tryParse(baseUrl);
    if (!const {'emby', 'jellyfin'}.contains(backend) ||
        uri == null ||
        !const {'http', 'https'}.contains(uri.scheme) ||
        uri.host.isEmpty ||
        uri.userInfo.isNotEmpty ||
        uri.hasQuery ||
        uri.hasFragment ||
        [serverId, serverName, userId, userName, deviceId, accessToken].any((v) => v.isEmpty || v.length > 4096)) {
      throw const FormatException('Invalid paired connection');
    }
  }

  final String backend, baseUrl, serverId, serverName, userId, userName, deviceId, accessToken;

  Map<String, Object?> toJson() => {
    'backend': backend,
    'baseUrl': baseUrl,
    'serverId': serverId,
    'serverName': serverName,
    'userId': userId,
    'userName': userName,
    'deviceId': deviceId,
    'accessToken': accessToken,
  };

  factory PairedServerConnection.fromJson(Map<String, dynamic> value) {
    const keys = {'backend', 'baseUrl', 'serverId', 'serverName', 'userId', 'userName', 'deviceId', 'accessToken'};
    if (value.length != keys.length ||
        value.keys.any((key) => !keys.contains(key)) ||
        keys.any((key) => value[key] is! String)) {
      throw const FormatException('Invalid paired connection');
    }
    return PairedServerConnection(
      backend: value['backend'] as String,
      baseUrl: value['baseUrl'] as String,
      serverId: value['serverId'] as String,
      serverName: value['serverName'] as String,
      userId: value['userId'] as String,
      userName: value['userName'] as String,
      deviceId: value['deviceId'] as String,
      accessToken: value['accessToken'] as String,
    );
  }
}

final class PairingTransportException implements Exception {
  const PairingTransportException();
  @override
  String toString() => 'Pairing service unavailable';
}

bool _validValue(String value) {
  if (!RegExp(r'^[A-Za-z0-9_-]{43}$').hasMatch(value)) return false;
  try {
    final bytes = base64Url.decode(base64Url.normalize(value));
    return bytes.length == 32 && base64UrlEncode(bytes).replaceAll('=', '') == value;
  } on FormatException {
    return false;
  }
}

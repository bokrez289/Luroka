import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/services/secure_server_pairing_crypto.dart';

void main() {
  test('browser Seerr setup agrees with the TV and sends just the address', () async {
    final id = ServerPairingKeyPair.newSessionId();
    final secret = ServerPairingKeyPair.newSessionId();
    final tv = await ServerPairingKeyPair.create(sessionId: id, isTv: true);
    final run = await Process.run('node', [
      'server/secure_transfer/restore_browser_test.cjs', id, tv.publicKey, secret, 'en', 'e',
    ]);
    expect(run.exitCode, 0, reason: run.stderr as String);
    final sent = jsonDecode(run.stdout as String) as Map;
    final session = await tv.connect(sent['phone'] as String, invitationSecret: secret, integrationPurpose: 'seerr');
    expect(sent['check'], session.checkCode);
    expect(session.confirm(session.checkCode), isTrue);
    expect(await session.decrypt(jsonEncode(sent['envelope'])), {
      'type': 'seerr',
      'url': '192.168.1.20:5055/seerr',
      'identifier': '',
      'secret': '',
    });
  });

  test('browser recovery agrees with the TV and sends one decryptable envelope', () async {
    final id = ServerPairingKeyPair.newSessionId();
    final secret = ServerPairingKeyPair.newSessionId();
    final tv = await ServerPairingKeyPair.create(sessionId: id, isTv: true);
    for (final locale in ['en', 'fr', 'zh-TW']) {
      final run = await Process.run('node', ['server/secure_transfer/restore_browser_test.cjs', id, tv.publicKey, secret, locale]);
      expect(run.exitCode, 0, reason: run.stderr as String);
      final sent = jsonDecode(run.stdout as String) as Map;
      final session = await tv.connect(sent['phone'] as String, invitationSecret: secret);
      expect(sent['check'], session.checkCode);
      final envelope = jsonEncode(sent['envelope']);
      await expectLater(session.decrypt(envelope), throwsStateError);
      expect(session.confirm(session.checkCode), isTrue);
      expect(await session.decrypt(envelope), {'type': 'recovery', 'code': 'lrb1-${'A' * 43}'});
      await expectLater(session.decrypt(envelope), throwsStateError);
    }
  });
  test('relay peer without the QR secret cannot create an accepted payload', () async {
    final id = ServerPairingKeyPair.newSessionId();
    final secret = ServerPairingKeyPair.newSessionId();
    final tv = await ServerPairingKeyPair.create(sessionId: id, isTv: true);
    final attacker = await ServerPairingKeyPair.create(sessionId: id, isTv: false);
    final receiver = await tv.connect(attacker.publicKey, invitationSecret: secret);
    final sender = await attacker.connect(tv.publicKey);
    receiver.confirm(receiver.checkCode);
    sender.confirm(sender.checkCode);
    final payload = await sender.encrypt({'token': 'injected'});
    await expectLater(receiver.decrypt(payload), throwsA(anything));
  });
  test('phone and TV agree on a confirmation code and keep connection data encrypted', () async {
    final id = ServerPairingKeyPair.newSessionId();
    final tv = await ServerPairingKeyPair.create(sessionId: id, isTv: true);
    final phone = await ServerPairingKeyPair.create(sessionId: id, isTv: false);
    final tvSession = await tv.connect(phone.publicKey);
    final phoneSession = await phone.connect(tv.publicKey);
    expect(tvSession.checkCode, phoneSession.checkCode);
    expect(tvSession.checkCode, matches(RegExp(r'^\d{6}$')));
    await expectLater(phoneSession.encrypt({'token': 'private'}), throwsStateError);
    expect(phoneSession.confirm('wrong'), isFalse);
    expect(phoneSession.confirm(phoneSession.checkCode), isTrue);
    expect(tvSession.confirm(tvSession.checkCode), isTrue);
    final encrypted = await phoneSession.encrypt({'url': 'http://private-server', 'user': 'alice', 'token': 'secret'});
    expect(encrypted, isNot(contains('private-server')));
    expect(encrypted, isNot(contains('alice')));
    expect(encrypted, isNot(contains('secret')));
    expect(await tvSession.decrypt(encrypted), {'url': 'http://private-server', 'user': 'alice', 'token': 'secret'});
    await expectLater(phoneSession.encrypt({'token': 'secret'}), throwsStateError);
    await expectLater(tvSession.decrypt(encrypted), throwsStateError);
  });

  test('wrong peer, session and tampered ciphertext fail authentication', () async {
    final id = ServerPairingKeyPair.newSessionId();
    final tv = await ServerPairingKeyPair.create(sessionId: id, isTv: true);
    final phone = await ServerPairingKeyPair.create(sessionId: id, isTv: false);
    final phoneSession = await phone.connect(tv.publicKey);
    final tvSession = await tv.connect(phone.publicKey);
    phoneSession.confirm(phoneSession.checkCode);
    tvSession.confirm(tvSession.checkCode);
    final envelope = await phoneSession.encrypt({'token': 'private'});
    final intruder = await ServerPairingKeyPair.create(sessionId: id, isTv: true);
    final intruderSession = await intruder.connect(phone.publicKey);
    intruderSession.confirm(intruderSession.checkCode);
    await expectLater(intruderSession.decrypt(envelope), throwsA(anything));
    final otherTv = await ServerPairingKeyPair.create(sessionId: ServerPairingKeyPair.newSessionId(), isTv: true);
    final otherSession = await otherTv.connect(phone.publicKey);
    otherSession.confirm(otherSession.checkCode);
    await expectLater(otherSession.decrypt(envelope), throwsA(anything));
    final modified = jsonDecode(envelope) as Map<String, dynamic>;
    final bytes = base64Decode(modified['ciphertext'] as String)..[0] ^= 1;
    modified['ciphertext'] = base64Encode(bytes);
    await expectLater(tvSession.decrypt(jsonEncode(modified)), throwsA(anything));
    await expectLater(tv.connect(tv.publicKey), throwsFormatException);
    await expectLater(tv.connect('A' * 43), throwsFormatException);
  });
}

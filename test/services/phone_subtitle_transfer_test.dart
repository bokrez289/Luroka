import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/i18n/strings.g.dart';
import 'package:luroka/services/phone_subtitle_transfer.dart';

void main() {
  test('phone upload page follows the TV language, including the result and retry messages', () async {
    final previous = LocaleSettings.currentLocale;
    addTearDown(() => LocaleSettings.setLocale(previous));
    await LocaleSettings.setLocale(AppLocale.hr);
    final transfer = await PhoneSubtitleTransfer.open(
      languageName: 'Hrvatski & <extra>',
      address: InternetAddress.loopbackIPv4,
    );
    addTearDown(transfer.close);
    final client = HttpClient();
    addTearDown(() => client.close(force: true));
    final response = await (await client.getUrl(transfer.url)).close();
    final page = await utf8.decoder.bind(response).join();
    expect(page, contains('lang="hr"'));
    expect(page, contains('Odaberi SRT datoteku'));
    expect(page, contains('Jezik: Hrvatski &amp; &lt;extra&gt;'));
    expect(page, contains(t.subtitleUpload.phoneReceived));
    expect(page, contains(t.subtitleUpload.phoneFailed));
  });

  test('phone invitation rejects other origins and invalid files, then accepts one UTF-16 SRT', () async {
    final transfer = await PhoneSubtitleTransfer.open(languageName: 'Croatian', address: InternetAddress.loopbackIPv4);
    final client = HttpClient();
    addTearDown(() => client.close(force: true));
    addTearDown(transfer.close);
    Future<int> post(String origin, List<int> bytes) async {
      final request = await client.postUrl(transfer.url);
      request.headers.set('Origin', origin);
      request.headers.contentType = ContentType.binary;
      request.add(bytes);
      final response = await request.close();
      await response.drain<void>();
      return response.statusCode;
    }

    const srt = '1\r\n00:00:01,000 --> 00:00:02,000\r\nČekaj! 😊\r\n';
    expect(await post('https://example.org', utf8.encode(srt)), 403);
    expect(await post(transfer.url.origin, utf8.encode('plain text')), 400);
    expect(await post(transfer.url.origin, _utf16(srt, Endian.little, withBom: true)), 202);
    expect(await transfer.result, utf8.encode(srt));
    await expectLater(client.getUrl(transfer.url).then((r) => r.close()), throwsA(isA<IOException>()));
  });

  test('UTF-16 SRT normalizes both byte orders with or without a BOM', () {
    const srt = '1\n00:00:01,000 --> 00:00:02,000\nČekaj! 😊\n';
    for (final endian in [Endian.big, Endian.little]) {
      for (final withBom in [true, false]) {
        expect(PhoneSubtitleTransfer.normalizeSrt(_utf16(srt, endian, withBom: withBom)), utf8.encode(srt));
      }
    }
    expect(PhoneSubtitleTransfer.normalizeSrt(utf8.encode(srt)), utf8.encode(srt));
    expect(() => PhoneSubtitleTransfer.normalizeSrt([0xff, 0xfe, 0x31]), throwsFormatException);
  });
}

Uint8List _utf16(String text, Endian endian, {required bool withBom}) {
  final units = [if (withBom) 0xfeff, ...text.codeUnits];
  final data = ByteData(units.length * 2);
  for (final (index, unit) in units.indexed) {
    data.setUint16(index * 2, unit, endian);
  }
  return data.buffer.asUint8List();
}

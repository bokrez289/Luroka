import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import '../i18n/strings.g.dart';

/// One file, one LAN interface, one short-lived invitation. No server
/// credentials or library identifiers are sent to the browser.
class PhoneSubtitleTransfer {
  PhoneSubtitleTransfer._(this._server, this.url, this.languageName);

  static const maxBytes = 5 * 1024 * 1024;
  final HttpServer _server;
  final Uri url;
  final String languageName;
  final _result = Completer<Uint8List?>();
  Future<Uint8List?> get result => _result.future;
  late final Timer _expiry;
  bool _receiving = false;

  static Future<PhoneSubtitleTransfer> open({required String languageName, InternetAddress? address}) async {
    if (address == null) {
      final interfaces = await NetworkInterface.list(type: InternetAddressType.IPv4);
      address = interfaces.expand((i) => i.addresses).firstWhere((a) {
        final b = a.rawAddress;
        return b[0] == 10 || (b[0] == 192 && b[1] == 168) || (b[0] == 172 && b[1] >= 16 && b[1] <= 31);
      });
    }
    final server = await HttpServer.bind(address, 0);
    final random = Random.secure();
    final token = base64UrlEncode(List.generate(24, (_) => random.nextInt(256)));
    final transfer = PhoneSubtitleTransfer._(
      server,
      Uri.http('${address.address}:${server.port}', '/$token'),
      languageName,
    );
    transfer._expiry = Timer(const Duration(minutes: 5), transfer.close);
    server.listen(transfer._handle, onError: (Object _) => transfer.close());
    return transfer;
  }

  void close() {
    _expiry.cancel();
    if (!_result.isCompleted) _result.complete(null);
    unawaited(_server.close(force: true));
  }

  Future<void> _handle(HttpRequest req) async {
    final res = req.response;
    res.headers.set('Cache-Control', 'no-store');
    res.headers.set('Referrer-Policy', 'no-referrer');
    res.headers.set('X-Content-Type-Options', 'nosniff');
    var ownsUpload = false;
    Uint8List? accepted;
    try {
      if (_result.isCompleted || req.uri.path != url.path || req.headers.value('host') != url.authority) {
        res.statusCode = HttpStatus.notFound;
      } else if (req.method == 'GET') {
        res.headers.contentType = ContentType.html;
        res.headers.set(
          'Content-Security-Policy',
          "default-src 'none'; style-src 'unsafe-inline'; script-src 'unsafe-inline'; connect-src 'self'; frame-ancestors 'none'",
        );
        res.write(_page);
      } else if (req.method != 'POST' ||
          req.headers.value('origin') != url.origin ||
          req.headers.contentType?.mimeType != 'application/octet-stream') {
        res.statusCode = HttpStatus.forbidden;
      } else if (_receiving) {
        res.statusCode = HttpStatus.conflict;
      } else if (req.contentLength > maxBytes) {
        res.statusCode = HttpStatus.requestEntityTooLarge;
      } else {
        _receiving = ownsUpload = true;
        final buffer = BytesBuilder(copy: false);
        await for (final chunk in req.timeout(const Duration(seconds: 20))) {
          if (buffer.length + chunk.length > maxBytes) throw const FormatException();
          buffer.add(chunk);
        }
        accepted = normalizeSrt(buffer.takeBytes());
        res.statusCode = HttpStatus.accepted;
      }
    } catch (_) {
      res.statusCode = HttpStatus.badRequest;
    } finally {
      try {
        await res.close();
      } catch (_) {
        // The phone may disconnect after sending the file.
      } finally {
        if (accepted != null && !_result.isCompleted) {
          _result.complete(accepted);
          close();
        }
        if (ownsUpload) _receiving = false;
      }
    }
  }

  // SRT is plain text. Detect UTF-16 from its BOM or the zero byte in the
  // first ASCII code unit, and send UTF-8 so the player and server agree.
  static Uint8List normalizeSrt(List<int> input) {
    if (input.isEmpty || input.length > maxBytes) throw const FormatException('Invalid SRT size');
    var bytes = input is Uint8List ? input : Uint8List.fromList(input);
    final int? bom = bytes.length < 2 ? null : ((bytes[0] << 8) | bytes[1]);
    final littleEndian = bom == 0xfffe || (bom != null && bom > 0xff && bytes[1] == 0);
    final bigEndian = bom == 0xfeff || (bom != null && bytes[0] == 0 && bytes[1] != 0);
    if (littleEndian || bigEndian) {
      if (bytes.length.isOdd) throw const FormatException('Invalid UTF-16 SRT');
      final start = bom == 0xfffe || bom == 0xfeff ? 2 : 0;
      final data = ByteData.sublistView(bytes);
      final endian = littleEndian ? Endian.little : Endian.big;
      final text = String.fromCharCodes([
        for (var index = start; index < bytes.length; index += 2) data.getUint16(index, endian),
      ]);
      bytes = utf8.encode(text);
    }
    final hasUtf8Bom = bytes.length >= 3 && bytes[0] == 0xef && bytes[1] == 0xbb && bytes[2] == 0xbf;
    final text = latin1.decode(hasUtf8Bom ? Uint8List.sublistView(bytes, 3) : bytes);
    if (bytes.length > maxBytes || text.contains('\x00') || !_srtTiming.hasMatch(text)) {
      throw const FormatException('Invalid SRT');
    }
    return bytes;
  }

  static final _srtTiming = RegExp(
    r'^[ \t]*\d{1,3}:\d{2}:\d{2}[,.]\d{3}[ \t]+-->[ \t]+\d{1,3}:\d{2}:\d{2}[,.]\d{3}',
    multiLine: true,
  );

  String get _page {
    final escape = const HtmlEscape().convert;
    final strings = t.subtitleUpload;
    return '''<!doctype html><html lang="${LocaleSettings.currentLocale.languageTag}"><meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1"><title>Luroka · ${escape(strings.chooseFile)}</title>
<style>
html,body{background:#171619;color:#fff4ea}
*{box-sizing:border-box}
body{margin:0;min-height:100vh;min-height:100svh;display:grid;place-items:center;padding:24px 16px;font:1rem/1.5 system-ui,sans-serif}
main{width:min(100%,29rem);padding:clamp(23px,6vw,42px);background:#242225;border:1px solid #494248;border-radius:20px}
header{display:flex;align-items:center;gap:8px;font-size:1.28rem;font-weight:650;letter-spacing:-.04em}
header svg{width:26px;height:28px}
h1{font-size:clamp(2rem,8vw,3rem);line-height:1.07;letter-spacing:-.045em;text-wrap:balance;margin:36px 0 10px;overflow-wrap:anywhere}
 #language{margin:0 0 4px;font-weight:600}
 #fileHint{color:#d2c5bd;margin:0 0 24px}
label{position:relative;display:grid;place-items:center;gap:12px;padding:24px 16px;background:#302c30;border:1px dashed #928078;border-radius:10px;cursor:pointer}
label svg{width:58px;height:44px;color:#ffae91}
label input{position:absolute;inset:0;width:100%;height:100%;opacity:0;cursor:pointer}
label span{font-weight:550;overflow-wrap:anywhere;text-align:center;max-width:100%}
button{width:100%;min-height:48px;margin-top:16px;border:0;border-radius:9px;background:#ffb093;color:#2e1b14;font:inherit;font-weight:700;cursor:pointer}
label:focus-within,button:focus-visible{outline:3px solid #fff4ea;outline-offset:4px}
button:disabled{opacity:.55;cursor:default}
[role=status]{margin:16px 0 0;border-inline-start:3px solid #ffb093;padding-inline-start:12px}
[role=status]:empty{display:none}
</style>
<main><header><svg aria-hidden="true" viewBox="230 190 590 630" fill="#ffae91">
<path d="M318 228 C300 228 286 242 286 260 L286 630 C286 726 342 782 438 782 L706 782 C728 782 746 764 746 742 L746 698 C746 676 728 658 706 658 L446 658 C424 658 410 644 410 622 L410 260 C410 242 396 228 378 228 Z"/>
<path fill="#ffe2b8" d="M506 244 C494 236 480 244 480 258 L480 366 C480 374 484 382 492 386 L642 476 L492 566 C484 570 480 578 480 586 L480 618 C480 634 498 642 510 632 L760 492 C772 484 772 468 760 460 Z"/></svg>Luroka</header>
 <h1>${escape(strings.chooseFile)}</h1><p id="language">${escape(strings.language(name: languageName))}</p>
 <p id="fileHint">${escape(strings.phoneFile)}</p>
<form><label><svg aria-hidden="true" viewBox="0 0 58 44" fill="none" stroke="currentColor" stroke-width="2.5">
<rect x="3" y="3" width="52" height="38" rx="8"/><path stroke-linecap="round" d="M12 23h10m6 0h18M12 30h19m6 0h9"/></svg>
 <span id="filename">.srt</span><input type="file" accept=".srt" required aria-labelledby="fileHint filename"></label><button disabled>${escape(t.auth.pairingSendTv)}</button></form>
<p role="status" data-sending="${escape(t.common.loading)}" data-received="${escape(strings.phoneReceived)}" data-failed="${escape(strings.phoneFailed)}"></p></main><script>
const form=document.querySelector('form'), statusText=document.querySelector('[role=status]');
const input=form.querySelector('input'), button=form.querySelector('button');
input.onchange=()=>{
 const file=input.files[0];
 document.querySelector('#filename').textContent=file ? file.name : '.srt';
 button.disabled=!file;
 statusText.textContent='';
};
form.onsubmit=async event=>{
 event.preventDefault(); const file=input.files[0];
 if(!file || !/\\.srt\$/i.test(file.name) || !file.size || file.size>5242880){statusText.textContent=document.querySelector('#fileHint').textContent;return;}
 input.disabled=button.disabled=true; statusText.textContent=statusText.dataset.sending;
 try{const response=await fetch(location.pathname,{method:'POST',headers:{'Content-Type':'application/octet-stream'},body:file});
 if(!response.ok)throw Error(); statusText.textContent=statusText.dataset.received;}
 catch{input.disabled=button.disabled=false;statusText.textContent=statusText.dataset.failed;}
};</script></html>''';
  }
}

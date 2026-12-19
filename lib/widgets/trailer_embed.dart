import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path/path.dart' as path;
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';
import 'package:webview_windows/webview_windows.dart' as win;

/// Keep the iframe on an app-owned origin so YouTube receives a referrer.
class TrailerEmbed extends StatefulWidget {
  const TrailerEmbed({super.key, required this.videoId, required this.onEvent});
  final String videoId;
  final ValueChanged<String> onEvent;

  @override
  TrailerEmbedState createState() => TrailerEmbedState();
}

class TrailerEmbedState extends State<TrailerEmbed> with WidgetsBindingObserver {
  static const _host = 'com.bokrez.luroka';
  Widget? _view;
  win.WebviewController? _edge;
  WebViewController? _webkit;
  StreamSubscription<dynamic>? _messages;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(_open());
  }

  Future<void> _open() async {
    try {
      if (Platform.isWindows) {
        final edge = win.WebviewController();
        await edge.initialize();
        if (!mounted) {
          await edge.dispose();
          return;
        }
        _edge = edge;
        await edge.setPopupWindowPolicy(win.WebviewPopupWindowPolicy.deny);
        // Expose only the player template, never the application's data folder.
        final directory = path.join(
          path.dirname(Platform.resolvedExecutable),
          'data',
          'flutter_assets',
          'assets',
          'trailer',
        );
        await edge.addVirtualHostNameMapping(_host, directory, win.WebviewHostResourceAccessKind.deny);
        if (!mounted) return;
        _messages = edge.webMessage.listen((message) {
          if (mounted && message is String) widget.onEvent(message);
        });
        setState(() => _view = win.Webview(edge));
        await edge.loadUrl('https://$_host/player.html#${widget.videoId}');
      } else {
        final html = await rootBundle.loadString('assets/trailer/player.html');
        if (!mounted) return;
        final web = WebViewController.fromPlatformCreationParams(
          WebKitWebViewControllerCreationParams(
            allowsInlineMediaPlayback: true,
            mediaTypesRequiringUserAction: const <PlaybackMediaTypes>{},
          ),
        );
        _webkit = web;
        await web.setJavaScriptMode(JavaScriptMode.unrestricted);
        await web.addJavaScriptChannel(
          'Trailer',
          onMessageReceived: (message) {
            if (mounted) widget.onEvent(message.message);
          },
        );
        await web.setNavigationDelegate(
          NavigationDelegate(
            onNavigationRequest: (request) {
              if (!request.isMainFrame || request.url == 'about:blank' || request.url == 'https://$_host/') {
                return NavigationDecision.navigate;
              }
              return NavigationDecision.prevent;
            },
          ),
        );
        if (!mounted) return;
        setState(() => _view = WebViewWidget(controller: web));
        await web.loadHtmlString(html.replaceFirst('VIDEO_ID', widget.videoId), baseUrl: 'https://$_host/');
      }
    } catch (_) {
      if (mounted) widget.onEvent('error');
    }
  }

  Future<void> setPlaying(bool playing) =>
      _command(playing ? 'window.player?.playVideo?.()' : 'window.player?.pauseVideo?.()');

  Future<void> seek(Duration target) => _command('window.player?.seekTo?.(${target.inMilliseconds / 1000}, true)');

  Future<void> _command(String script) async {
    try {
      await _webkit?.runJavaScript(script);
      await _edge?.executeScript(script);
    } catch (_) {
      // The preview may already be detached.
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) unawaited(setPlaying(false));
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    unawaited(_messages?.cancel());
    unawaited(setPlaying(false));
    unawaited(_edge?.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _view ?? const SizedBox.shrink();
}

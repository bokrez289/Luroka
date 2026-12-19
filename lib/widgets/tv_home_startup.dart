import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../focus/dpad_navigator.dart';
import '../providers/discover_provider.dart';
import 'luroka_launch_loader.dart';

/// Keep the TV launch mark over the live Home tree, so its normal profile-
/// filtered requests, artwork decoding and initial focus can finish underneath.
class TvHomeStartup extends StatefulWidget {
  const TvHomeStartup({super.key, required this.initialSession, required this.enabled, required this.child});

  final bool initialSession;
  final bool enabled;
  final Widget child;

  @override
  State<TvHomeStartup> createState() => TvHomeStartupState();
}

class TvHomeStartupState extends State<TvHomeStartup> {
  Timer? _deadline;
  final _posters = <ImageProvider>{};
  bool _trackingBackdrop = false;
  int _pending = 0;
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    if (widget.enabled && widget.initialSession && context.read<DiscoverProvider?>()?.hasFreshHome != true) _begin();
  }

  void _begin() {
    _ready = false;
    _deadline = Timer(const Duration(milliseconds: 2500), _reveal);
    FocusManager.instance.addEarlyKeyEventHandler(_key);
  }

  void waitForRefresh(Future<void> refresh) {
    if (!widget.enabled || _deadline != null) return;
    setState(_begin);
    final deadline = _deadline;
    // A failed refresh can keep the old rows without rebuilding Home.
    unawaited(
      refresh.then(
        (_) {
          if (_deadline == deadline && !_ready) {
            _ready = true;
            _afterLayout();
          }
        },
        onError: (Object _) {
          if (_deadline == deadline) _reveal();
        },
      ),
    );
  }

  KeyEventResult _key(KeyEvent event) {
    if (event is! KeyDownEvent ||
        ModalRoute.isCurrentOf(context) != true ||
        FocusManager.instance.primaryFocus?.context?.findAncestorStateOfType<TvHomeStartupState>() != this) {
      return KeyEventResult.ignored;
    }
    _reveal();
    // Do not launch an unseen selection.
    return event.logicalKey.isSelectKey ? KeyEventResult.handled : KeyEventResult.ignored;
  }

  void homeFrame({required bool ready}) {
    // On resume the old rows remain mounted while Continue Watching refreshes.
    _ready = ready && context.read<DiscoverProvider?>()?.isLoading != true;
    if (_ready) _afterLayout();
  }

  // Share the exact image streams the visible widgets resolve, including
  // their size, server and spoiler rules. Never request a second rendition.
  void track(BuildContext context, ImageProvider image, {bool backdrop = false}) {
    final deadline = _deadline;
    if (deadline == null) return;
    if (backdrop) {
      if (_trackingBackdrop) return;
      _trackingBackdrop = true;
    } else if (_posters.length >= 3 || !_posters.add(image)) {
      return;
    }
    _pending++;
    unawaited(
      precacheImage(image, context, onError: (_, _) {}).whenComplete(() {
        if (_deadline != deadline) return;
        _pending--;
        if (_pending == 0 && _ready) _afterLayout();
      }),
    );
  }

  void _afterLayout() {
    final deadline = _deadline;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_deadline == deadline && _ready && _pending == 0) _reveal();
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  void _stop() {
    _deadline?.cancel();
    _deadline = null;
    _posters.clear();
    _trackingBackdrop = false;
    _pending = 0;
    FocusManager.instance.removeEarlyKeyEventHandler(_key);
  }

  void _reveal() {
    if (_deadline != null) setState(_stop);
  }

  @override
  void didUpdateWidget(TvHomeStartup oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!widget.enabled && _deadline != null) _stop();
  }

  @override
  void dispose() {
    _stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Provider<TvHomeStartupState?>.value(
    value: _deadline == null ? null : this,
    child: Stack(
      fit: StackFit.expand,
      children: [
        ExcludeSemantics(excluding: _deadline != null, child: widget.child),
        if (_deadline != null)
          const ColoredBox(
            color: Colors.black,
            child: Center(child: LaunchBrandMark()),
          ),
      ],
    ),
  );
}

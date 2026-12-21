import 'dart:async';
import 'package:clock/clock.dart';
import 'package:flutter/material.dart';

/// Keep the hint on the current route without stealing D-pad focus.
class BackExitHint {
  OverlayEntry? _entry;
  Timer? _timer;
  DateTime? _pressedAt;
  static const window = Duration(seconds: 3);

  bool confirm(BuildContext context, String message, {bool countdown = false}) {
    final now = clock.now();
    final elapsed = _pressedAt == null ? null : now.difference(_pressedAt!);
    if (elapsed != null && !elapsed.isNegative && elapsed <= window) {
      // One remote press can arrive as both a key event and a system pop.
      if (elapsed.inMilliseconds < 120) return false;
      clear();
      return true;
    }
    clear();
    _pressedAt = now;
    final route = ModalRoute.of(context);
    final accent = Theme.of(context).colorScheme.primary;
    final entry = _entry = OverlayEntry(
      builder: (_) {
        if (route?.isCurrent == false) return const SizedBox.shrink();
        return IgnorePointer(
          child: SafeArea(
            minimum: const EdgeInsets.all(32),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Semantics(
                liveRegion: true,
                label: message,
                excludeSemantics: true,
                child: Container(
                  padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 22, 12),
                  decoration: BoxDecoration(
                    color: const Color(0xf51a1c22),
                    border: Border.all(color: Colors.white24),
                    borderRadius: BorderRadius.circular(32),
                    boxShadow: const [BoxShadow(color: Colors.black38, blurRadius: 22, offset: Offset(0, 6))],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox.square(
                        dimension: 32,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            if (countdown && !MediaQuery.disableAnimationsOf(context))
                              Positioned.fill(
                                child: TweenAnimationBuilder<double>(
                                  tween: Tween(begin: 1, end: 0),
                                  duration: window,
                                  builder: (_, value, _) => CircularProgressIndicator(
                                    value: value,
                                    strokeWidth: 2,
                                    color: accent,
                                    backgroundColor: Colors.white12,
                                  ),
                                ),
                              ),
                            const Icon(Icons.arrow_back_rounded, size: 19, color: Colors.white),
                          ],
                        ),
                      ),
                      const SizedBox(width: 14),
                      Flexible(
                        child: Text(
                          message,
                          style: const TextStyle(
                            inherit: false,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
    Overlay.of(context).insert(entry);
    _timer = Timer(window, clear);
    return false;
  }

  void clear() {
    _pressedAt = null;
    _timer?.cancel();
    _entry?.remove();
    _entry?.dispose();
    _entry = null;
  }
}

import 'package:flutter/material.dart';
import '../focus/focusable_button.dart';
import '../i18n/strings.g.dart';

/// Short, readable playback labels. Large text or long translations switch to
/// a vertical arrangement rather than truncating the action the user can take.
class MobilePlaybackActions extends StatelessWidget {
  const MobilePlaybackActions({
    super.key,
    required this.label,
    required this.icon,
    required this.onPlay,
    this.onRestart,
    this.playFocus,
    this.onNavigateDown,
    this.contextLabel,
    this.playOptions,
    this.tablet = false,
  });
  final String label;
  final Widget icon;
  final VoidCallback onPlay;
  final VoidCallback? onRestart;
  final FocusNode? playFocus;
  final VoidCallback? onNavigateDown;
  final String? contextLabel;
  final Widget? playOptions;
  final bool tablet;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.labelLarge!.copyWith(fontSize: tablet ? 16 : 14, fontWeight: FontWeight.w700);
    double width(String label) {
      final painter = TextPainter(
        text: TextSpan(text: label, style: style),
        textDirection: Directionality.of(context),
        textScaler: MediaQuery.textScalerOf(context),
      )..layout();
      final result = painter.width + 56;
      painter.dispose();
      return result;
    }

    return LayoutBuilder(
      builder: (context, bounds) {
        final options = playOptions;
        final sideBySide =
            onRestart != null &&
            bounds.maxWidth >=
                2 *
                        (width(label) > width(t.detailComposition.startOver)
                            ? width(label)
                            : width(t.detailComposition.startOver)) +
                    8 +
                    (options == null ? 0 : 50);
        final buttonStyle = FilledButton.styleFrom(
          minimumSize: Size.fromHeight(tablet ? 58 : 48),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          textStyle: style,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusDirectional.horizontal(
              start: const Radius.circular(12),
              end: Radius.circular(options == null ? 12 : 4),
            ),
          ),
        );
        final play = FocusableButton(
          focusNode: playFocus,
          borderRadius: 12,
          onPressed: onPlay,
          onNavigateDown: onNavigateDown,
          child: FilledButton.icon(
            key: const ValueKey('mobile_title_primary_play'),
            onPressed: onPlay,
            icon: icon,
            label: Text(label, textAlign: TextAlign.center),
            style: buttonStyle,
          ),
        );
        final primary = options == null
            ? play
            : IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(child: play),
                    const SizedBox(width: 2),
                    options,
                  ],
                ),
              );
        final secondary = onRestart == null
            ? null
            : OutlinedButton.icon(
                key: const ValueKey('mobile_title_restart'),
                onPressed: onRestart,
                icon: const Icon(Icons.replay_rounded, size: 20),
                label: Text(t.detailComposition.startOver, textAlign: TextAlign.center),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                  textStyle: style,
                  foregroundColor: theme.colorScheme.onSurface,
                  side: BorderSide(color: theme.colorScheme.outlineVariant),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              );
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (sideBySide)
              Row(
                children: [
                  Expanded(flex: tablet && bounds.maxWidth >= 500 ? 2 : 1, child: primary),
                  const SizedBox(width: 8),
                  Expanded(child: secondary!),
                ],
              )
            else ...[
              primary,
              if (secondary != null) ...[const SizedBox(height: 8), secondary],
            ],
            if (contextLabel != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  contextLabel!,
                  key: const ValueKey('mobile_title_episode_context'),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                ),
              ),
          ],
        );
      },
    );
  }
}

import 'package:flutter/material.dart';

import '../../../i18n/strings.g.dart';
import '../../../mpv/mpv.dart';
import '../../../utils/formatters.dart';

/// Read-only playback progress for the TV Info and shelves.
class PlayerTimeRail extends StatelessWidget {
  final Player player;
  final double? infoScale;

  const PlayerTimeRail({super.key, required this.player, this.infoScale});

  @override
  Widget build(BuildContext context) => StreamBuilder<Duration>(
    stream: player.streams.duration,
    initialData: player.state.duration,
    builder: (context, durationSnapshot) => StreamBuilder<Duration>(
      stream: player.streams.position,
      initialData: player.state.position,
      builder: (context, snapshot) {
        final total = durationSnapshot.data ?? Duration.zero;
        if (total <= Duration.zero) return const SizedBox.shrink();
        final current = Duration(
          milliseconds: (snapshot.data ?? Duration.zero).inMilliseconds.clamp(0, total.inMilliseconds),
        );
        final scale = infoScale;
        final style = scale == null
            ? const TextStyle(color: Colors.white70)
            : TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: scale * 29);
        final progress = current.inMilliseconds / total.inMilliseconds;
        final color = scale == null ? Theme.of(context).colorScheme.primary : const Color(0xffff9986);
        final bar = LinearProgressIndicator(
          value: progress,
          minHeight: scale == null ? 3 : scale * 8,
          color: color,
          backgroundColor: Colors.white24,
          borderRadius: BorderRadius.circular(8),
        );
        return Row(
          spacing: scale == null ? 12 : 28 * scale,
          children: [
            Text(formatDurationTimestamp(current), style: style),
            Expanded(
              child: scale == null
                  ? bar
                  : Stack(
                      alignment: Alignment.center,
                      children: [
                        bar,
                        Align(
                          alignment: AlignmentDirectional(2 * progress - 1, 0),
                          child: Container(
                            width: 20 * scale,
                            height: 20 * scale,
                            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                          ),
                        ),
                      ],
                    ),
            ),
            Text(
              scale == null
                  ? formatDurationTimestamp(current - total)
                  : t.mobileUi.remaining(time: formatDurationTimestamp(total - current)),
              style: style,
            ),
          ],
        );
      },
    ),
  );
}

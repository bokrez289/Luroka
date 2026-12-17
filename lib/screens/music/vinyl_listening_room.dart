import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../i18n/strings.g.dart';
import '../../media/lyrics.dart';
import '../../media/media_item.dart';
import '../../media/media_server_client.dart';
import '../../services/device_performance.dart';
import '../../services/music/music_playback_service.dart';
import '../../theme/mono_tokens.dart';
import '../../utils/media_image_helper.dart';
import '../../widgets/optimized_media_image.dart';

class VinylRoomBackdrop extends StatefulWidget {
  const VinylRoomBackdrop({super.key, required this.track, required this.client});

  final MediaItem track;
  final MediaServerClient? client;

  @override
  State<VinylRoomBackdrop> createState() => _VinylRoomBackdropState();
}

class _VinylRoomBackdropState extends State<VinylRoomBackdrop> {
  ImageProvider? _cover;
  Future<Color?>? _tint;

  @override
  Widget build(BuildContext context) {
    final tk = tokens(context);
    final theme = Theme.of(context);
    if (DevicePerformance.isReduced) return ColoredBox(color: tk.bg);
    final (_, cover) = OptimizedMediaImage(
      client: widget.client,
      imagePath: widget.track.thumbPath,
      imageType: ImageType.square,
    ).resolveNetworkImage(context, 48, 48);
    if (cover != _cover) {
      _cover = cover;
      _tint = cover == null
          ? null
          : ColorScheme.fromImageProvider(
              provider: cover,
            ).then<Color?>((scheme) => scheme.primary, onError: (Object _) => null);
    }
    return FutureBuilder<Color?>(
      key: ValueKey(cover),
      future: _tint,
      builder: (context, snapshot) => DecoratedBox(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: const Alignment(-.55, -.22),
            radius: 1.03,
            colors: [Color.lerp(tk.bg, snapshot.data ?? theme.colorScheme.primary, .21)!, tk.bg],
          ),
        ),
      ),
    );
  }
}

class VinylSleeve extends StatefulWidget {
  const VinylSleeve({super.key, required this.cover, required this.label, required this.rotate});

  final Widget cover;
  final Widget label;
  final bool rotate;

  @override
  State<VinylSleeve> createState() => _VinylSleeveState();
}

class _VinylSleeveState extends State<VinylSleeve> with SingleTickerProviderStateMixin {
  late final _rotation = AnimationController(vsync: this, duration: const Duration(seconds: 9));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncRotation();
  }

  @override
  void didUpdateWidget(VinylSleeve oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncRotation();
  }

  void _syncRotation() {
    if (widget.rotate && TickerMode.valuesOf(context).enabled) {
      if (!_rotation.isAnimating) _rotation.repeat();
    } else {
      _rotation.stop();
    }
  }

  @override
  void dispose() {
    _rotation.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, bounds) {
      final side = math.min(bounds.maxHeight, bounds.maxWidth / 1.53);
      if (side <= 0 || !side.isFinite) return const SizedBox.shrink();
      return Center(
        child: SizedBox(
          width: side * 1.53,
          height: side,
          child: Stack(
            alignment: AlignmentDirectional.centerStart,
            children: [
              PositionedDirectional(
                end: 0,
                child: RepaintBoundary(
                  child: RotationTransition(
                    key: const ValueKey('vinyl-record'),
                    turns: _rotation,
                    child: SizedBox.square(
                      dimension: side * .94,
                      child: CustomPaint(
                        painter: const _RecordGrooves(),
                        foregroundPainter: const _RecordSpindle(),
                        child: Center(
                          child: ClipOval(
                            child: SizedBox.square(dimension: side * .27, child: widget.label),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox.square(
                dimension: side,
                child: DecoratedBox(
                  decoration: const BoxDecoration(
                    boxShadow: [BoxShadow(color: Colors.black54, blurRadius: 16, offset: Offset(5, 6))],
                  ),
                  child: ClipRRect(borderRadius: BorderRadius.circular(4), child: widget.cover),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

class _RecordGrooves extends CustomPainter {
  const _RecordGrooves();

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.shortestSide / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);
    final paint = Paint()
      ..shader = const SweepGradient(
        colors: [Color(0xff171619), Color(0xff37343a), Color(0xff141316), Color(0xff2e2a31), Color(0xff171619)],
        stops: [0, .22, .46, .74, 1],
      ).createShader(rect);
    canvas.drawCircle(center, radius, paint);
    paint
      ..shader = null
      ..style = PaintingStyle.stroke
      ..strokeWidth = .65;
    for (var groove = 0; groove < 29; groove++) {
      paint.color = Colors.white.withValues(alpha: groove % 5 == 0 ? .18 : .065);
      canvas.drawCircle(center, radius * (.40 + groove * .0206), paint);
    }
    paint.color = const Color(0xff58535a);
    canvas.drawCircle(center, radius - 1, paint);
  }

  @override
  bool shouldRepaint(_RecordGrooves oldDelegate) => false;
}

class _RecordSpindle extends CustomPainter {
  const _RecordSpindle();

  @override
  void paint(Canvas canvas, Size size) =>
      canvas.drawCircle(size.center(Offset.zero), size.shortestSide * .018, Paint()..color = const Color(0xff131215));

  @override
  bool shouldRepaint(_RecordSpindle oldDelegate) => false;
}

class ListeningRoomNotes extends StatelessWidget {
  const ListeningRoomNotes({super.key, required this.service, this.lyrics});

  final MusicPlaybackService service;
  final Future<Lyrics?>? lyrics;

  @override
  Widget build(BuildContext context) {
    final future = lyrics;
    final theme = Theme.of(context);
    final tk = tokens(context);
    if (future != null) {
      return FutureBuilder<Lyrics?>(
        future: future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(
              child: SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2)),
            );
          }
          final lyrics = snapshot.data;
          if (lyrics == null || lyrics.isEmpty) return Center(child: Text(t.music.noLyrics));
          return StreamBuilder<int>(
            key: ValueKey(future),
            stream: service.positionStream.map(lyrics.activeIndexAt).distinct(),
            initialData: lyrics.activeIndexAt(service.position),
            builder: (context, position) {
              final active = position.data ?? -1;
              if (!lyrics.synced) {
                return Center(
                  child: Text(
                    lyrics.lines.take(3).map((line) => line.text).join('\n'),
                    textAlign: TextAlign.center,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                );
              }
              final start = math.max(0, active - 1);
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var index = start; index < lyrics.lines.length && index < start + 3; index++)
                    Text(
                      lyrics.lines[index].text,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: index == active ? FontWeight.w700 : FontWeight.w400,
                        color: index == active ? tk.text : tk.textMuted,
                      ),
                    ),
                ],
              );
            },
          );
        },
      );
    }
    final nextIndex = service.currentIndex + 1;
    final next = nextIndex > 0 ? service.queue.skip(nextIndex).take(2) : const <MediaItem>[];
    if (next.isEmpty) {
      return Center(
        child: Icon(Symbols.queue_music_rounded, color: tk.textMuted, semanticLabel: t.music.queue),
      );
    }
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(t.lurokaPlayerDesign.upNext, style: theme.textTheme.labelLarge?.copyWith(color: tk.textMuted)),
        for (final track in next)
          Text(track.displayTitle, maxLines: 1, overflow: TextOverflow.ellipsis, style: theme.textTheme.titleMedium),
      ],
    );
  }
}

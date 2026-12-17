import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../media/media_item.dart';
import '../../media/media_server_client.dart';
import '../../theme/mono_tokens.dart';
import '../../utils/media_image_helper.dart';
import '../optimized_media_image.dart';

/// The same square cover in the mini-player and compact Now Playing header.
class MusicCover extends StatelessWidget {
  const MusicCover({super.key, required this.track, required this.client, required this.size});

  final MediaItem track;
  final MediaServerClient? client;
  final double size;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(tokens(context).radiusSm),
    child: OptimizedMediaImage(
      client: client,
      imagePath: track.thumbPath,
      imageType: ImageType.square,
      width: size,
      height: size,
      fit: BoxFit.cover,
      fallbackIcon: Symbols.music_note_rounded,
    ),
  );
}

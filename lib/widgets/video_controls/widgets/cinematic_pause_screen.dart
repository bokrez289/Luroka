import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../i18n/strings.g.dart';
import '../../../media/ids.dart';
import '../../../media/media_item.dart';
import '../../../media/media_item_types.dart';
import '../../../media/media_role.dart';
import '../../../utils/formatters.dart';
import '../../../utils/provider_extensions.dart';
import '../../optimized_media_image.dart';

/// A non-interactive layer over the paused frame; the player retains the remote.
class CinematicPauseScreen extends StatelessWidget {
  const CinematicPauseScreen({
    super.key,
    required this.item,
    required this.remaining,
    required this.hideSpoilers,
    this.castDetails,
  });

  final MediaItem item;
  final Duration remaining;
  final bool hideSpoilers;
  final Future<List<MediaRole>?>? castDetails;

  static String _synopsis(String summary) {
    final text = summary.trim();
    if (text.length <= 420) return text;
    final prefix = text.characters.take(420).toString();
    if (prefix == text) return text;
    final sentence = prefix.lastIndexOf(RegExp(r'[.!?。！？](?=\s|$)|[。！？]'));
    if (sentence >= prefix.length ~/ 2) return prefix.substring(0, sentence + 1);
    final space = prefix.lastIndexOf(RegExp(r'\s'));
    return '${space >= prefix.length ~/ 2 ? prefix.substring(0, space) : prefix}…';
  }

  @override
  Widget build(BuildContext context) {
    final masked = hideSpoilers && item.shouldHideSpoiler;

    final title = item.isEpisode
        ? item.grandparentTitle ?? (masked ? t.common.mediaKind.episode : item.displayTitle)
        : item.displayTitle;
    final client = context.tryGetMediaClientForServer(serverIdOrNull(item.serverId));
    final details = [
      if (item.year != null) '${item.year}',
      if (item.contentRating?.isNotEmpty == true) item.contentRating!,
      if (remaining > Duration.zero) t.mobileUi.remaining(time: formatDurationTextual(remaining.inMilliseconds)),
    ];
    return IgnorePointer(
      child: Semantics(
        label: '${t.common.resume}: $title',
        child: DecoratedBox(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [Color(0xf2121026), Color(0xdf141227), Color(0x50141227), Color(0x16000000)],
              stops: [0, .32, .63, 1],
            ),
          ),
          child: DecoratedBox(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Colors.transparent, Color(0xc4101021), Color(0xe3101021)],
                stops: [0, .52, .82, 1],
              ),
            ),
            child: SafeArea(
              child: LayoutBuilder(
                builder: (context, bounds) {
                  final inset = bounds.maxWidth * .045;
                  final width = bounds.maxWidth * .43;
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: inset, vertical: bounds.maxHeight * .055),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: SizedBox(
                              width: width,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ClearLogoImage(
                                    client: client,
                                    logoPath: masked ? null : item.clearLogoPath,
                                    width: width * .80,
                                    height: (bounds.maxHeight * .13).clamp(44.0, 88.0),
                                    fallbackWidth: width,
                                    fallbackBuilder: (_) => Align(
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        title,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 29,
                                          height: 1,
                                          fontWeight: FontWeight.w800,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                  if (item.isEpisode && !masked && item.title?.isNotEmpty == true)
                                    Text(
                                      item.title!,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(color: Colors.white),
                                    ),
                                  if (details.isNotEmpty)
                                    Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 6),
                                      child: Text(
                                        details.join('   ·   '),
                                        style: const TextStyle(fontSize: 13, color: Color(0xffdad3ea)),
                                      ),
                                    ),
                                  if (!masked && item.summary?.trim().isNotEmpty == true)
                                    Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 6),
                                      child: Text(
                                        _synopsis(item.summary!),
                                        style: const TextStyle(color: Colors.white, height: 1.35, fontSize: 14),
                                      ),
                                    ),
                                  if (!masked)
                                    FutureBuilder<List<MediaRole>?>(
                                      future: castDetails,
                                      builder: (context, snapshot) {
                                        final roles = (item.roles?.isNotEmpty == true ? item.roles : snapshot.data)
                                            ?.take(5);
                                        if (roles == null || roles.isEmpty) return const SizedBox.shrink();
                                        return Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            const SizedBox(height: 10),
                                            Text(
                                              t.discover.cast,
                                              style: const TextStyle(color: Colors.white70, fontSize: 12),
                                            ),
                                            const SizedBox(height: 5),
                                            Row(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                for (final role in roles)
                                                  SizedBox(
                                                    width: width / 5,
                                                    child: Column(
                                                      children: [
                                                        ClipOval(
                                                          child: OptimizedMediaImage(
                                                            client: client,
                                                            imagePath: role.thumbPath,
                                                            width: 33,
                                                            height: 33,
                                                            fit: BoxFit.cover,
                                                          ),
                                                        ),
                                                        const SizedBox(height: 4),
                                                        Text(
                                                          role.tag,
                                                          maxLines: 1,
                                                          overflow: TextOverflow.ellipsis,
                                                          style: const TextStyle(color: Colors.white, fontSize: 11),
                                                        ),
                                                        if (role.role?.isNotEmpty == true)
                                                          Text(
                                                            role.role!,
                                                            maxLines: 1,
                                                            overflow: TextOverflow.ellipsis,
                                                            style: const TextStyle(color: Colors.white70, fontSize: 10),
                                                          ),
                                                      ],
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          ],
                                        );
                                      },
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Align(
                          alignment: Alignment.bottomRight,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: const Color(0xab10101c),
                              borderRadius: BorderRadius.circular(24),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Symbols.play_circle_rounded, color: Colors.white, size: 23),
                                  const SizedBox(width: 7),
                                  Text(
                                    t.common.resume,
                                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

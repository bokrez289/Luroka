import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../i18n/strings.g.dart';
import '../../../media/ids.dart';
import '../../../media/media_item.dart';
import '../../../media/media_item_types.dart';
import '../../../media/media_role.dart';
import '../../../utils/formatters.dart';
import '../../../utils/media_image_helper.dart';
import '../../../utils/platform_detector.dart';
import '../../../utils/provider_extensions.dart';
import '../../optimized_media_image.dart';
import '../../cycling_media_backdrop.dart';
import 'tv_playback_layout.dart';

/// A non-interactive layer over the paused frame; the player retains the remote.
class CinematicPauseScreen extends StatelessWidget {
  const CinematicPauseScreen({
    super.key,
    required this.item,
    required this.remaining,
    required this.hideSpoilers,
    this.castDetails,
    this.minimal = false,
    this.position = Duration.zero,
  });

  final MediaItem item;
  final Duration remaining;
  final bool hideSpoilers;
  final Future<List<MediaRole>?>? castDetails;
  final bool minimal;
  final Duration position;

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
    final art = (masked ? item.resolvedGrandparentBackdropPaths : item.heroBackdropPaths).firstOrNull;
    final url = client == null || art == null
        ? ''
        : MediaImageHelper.getOptimizedImageUrl(
            client: client,
            thumbPath: art,
            maxWidth: 160,
            maxHeight: 90,
            pixelRatio: 1,
            imageType: ImageType.art,
          );
    final episode = item.isEpisode ? tvEpisodeCaption(item, title, masked: masked || minimal) : '';
    final scale = tvPlaybackScale(context);
    final details = [
      if (minimal) t.videoControls.playbackPaused,
      if (!minimal && item.year != null) '${item.year}',
      if (!minimal && item.contentRating?.isNotEmpty == true) item.contentRating!,
      if (remaining > Duration.zero) t.mobileUi.remaining(time: formatDurationTextual(remaining.inMilliseconds)),
    ];
    return IgnorePointer(
      child: Semantics(
        label: '${t.common.resume}: $title',
        child: ArtworkSampler(
          provider: url.isEmpty
              ? null
              : MediaImageHelper.serverArtworkProvider(imageUrl: url, memWidth: 160, memHeight: 90),
          sampleColors: true,
          builder: (_, _, sample) {
            final tint = Color.lerp(Colors.black, sample?.tint ?? Theme.of(context).colorScheme.primary, .18)!;
            return DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: minimal
                      ? const [Colors.transparent, Colors.transparent]
                      : [
                          tint.withValues(alpha: .94),
                          tint.withValues(alpha: .85),
                          tint.withValues(alpha: .28),
                          Colors.transparent,
                        ],
                  stops: minimal ? null : const [0, .32, .65, 1],
                ),
              ),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, tint.withValues(alpha: .92)],
                    stops: const [.52, 1],
                  ),
                ),
                child: SafeArea(
                  child: LayoutBuilder(
                    builder: (context, bounds) {
                      final margin = tvPlaybackMargin;
                      final inset = bounds.maxWidth * (.055 + margin);
                      final width = (bounds.maxWidth - 2 * inset) * .54;
                      final alignment = minimal ? AlignmentDirectional.bottomStart : AlignmentDirectional.centerStart;
                      return Padding(
                        padding: EdgeInsets.symmetric(horizontal: inset, vertical: bounds.maxHeight * (.07 + margin)),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Align(
                              alignment: alignment,
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                alignment: alignment,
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
                                        height: bounds.maxHeight * (minimal ? .09 : .13),
                                        fallbackWidth: width,
                                        fallbackBuilder: (_) => Align(
                                          alignment: Alignment.centerLeft,
                                          child: Text(
                                            title,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              fontSize: 32 * scale,
                                              height: 1,
                                              fontWeight: FontWeight.w800,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: 14 * scale),
                                      if (episode.isNotEmpty)
                                        Text(
                                          episode,
                                          maxLines: minimal ? 1 : 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 19 * scale,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      if (details.isNotEmpty)
                                        Padding(
                                          padding: const EdgeInsets.symmetric(vertical: 6),
                                          child: Text(
                                            details.join('   ·   '),
                                            style: TextStyle(fontSize: 16 * scale, color: Colors.white70),
                                          ),
                                        ),
                                      if (!minimal && !masked && item.summary?.trim().isNotEmpty == true)
                                        Padding(
                                          padding: const EdgeInsets.symmetric(vertical: 6),
                                          child: Text(
                                            _synopsis(item.summary!),
                                            maxLines: PlatformDetector.isTV() ? 4 : null,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(color: Colors.white, height: 1.35, fontSize: 17 * scale),
                                          ),
                                        ),
                                      if (!minimal && !masked)
                                        FutureBuilder<List<MediaRole>?>(
                                          future: castDetails,
                                          builder: (context, snapshot) {
                                            final cast = item.roles?.isNotEmpty == true ? item.roles : snapshot.data;
                                            if (cast == null || cast.isEmpty) return const SizedBox.shrink();
                                            final scene = cast.where((role) => role.appearsAt(position));
                                            final roles = (scene.isEmpty ? cast : scene).take(5).toList();
                                            final gap = (width * .026).clamp(4.0, 12.0);
                                            final actorWidth = ((width - gap * (roles.length - 1)) / roles.length)
                                                .clamp(0.0, 120 * scale);
                                            return Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                const SizedBox(height: 10),
                                                Text(
                                                  t.discover.cast,
                                                  style: TextStyle(color: Colors.white70, fontSize: 14 * scale),
                                                ),
                                                const SizedBox(height: 8),
                                                Row(
                                                  spacing: gap,
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    for (final role in roles)
                                                      SizedBox(
                                                        width: actorWidth,
                                                        child: Column(
                                                          children: [
                                                            ClipOval(
                                                              child: OptimizedMediaImage(
                                                                client: client,
                                                                imagePath: role.thumbPath,
                                                                width: 54 * scale,
                                                                height: 54 * scale,
                                                                fit: BoxFit.cover,
                                                              ),
                                                            ),
                                                            const SizedBox(height: 6),
                                                            Text(
                                                              role.tag,
                                                              textAlign: TextAlign.center,
                                                              maxLines: 2,
                                                              overflow: TextOverflow.ellipsis,
                                                              style: TextStyle(
                                                                color: Colors.white,
                                                                fontSize: 13 * scale,
                                                                height: 1.15,
                                                              ),
                                                            ),
                                                            if (role.role?.isNotEmpty == true)
                                                              Text(
                                                                role.role!,
                                                                textAlign: TextAlign.center,
                                                                maxLines: 1,
                                                                overflow: TextOverflow.ellipsis,
                                                                style: TextStyle(
                                                                  color: Colors.white70,
                                                                  fontSize: 12 * scale,
                                                                ),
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
                            if (!minimal)
                              Align(
                                alignment: AlignmentDirectional.topEnd,
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    color: Colors.black54,
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(Symbols.pause_rounded, color: Colors.white, size: 18 * scale),
                                        const SizedBox(width: 6),
                                        Flexible(
                                          child: Text(
                                            t.videoControls.playbackPaused,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(color: Colors.white, fontSize: 15 * scale),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            Align(
                              alignment: AlignmentDirectional.bottomEnd,
                              child: SizedBox(
                                width: width * .8,
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: AlignmentDirectional.bottomEnd,
                                  child: DecoratedBox(
                                    decoration: BoxDecoration(
                                      color: const Color(0xab10101c),
                                      border: Border.all(color: Theme.of(context).colorScheme.primary, width: 1.5),
                                      borderRadius: BorderRadius.circular(40),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(Symbols.play_arrow_rounded, color: Colors.white, size: 24 * scale),
                                          const SizedBox(width: 7),
                                          Text(
                                            t.common.resume,
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 17 * scale,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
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
            );
          },
        ),
      ),
    );
  }
}

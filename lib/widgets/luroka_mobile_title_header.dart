import 'package:flutter/material.dart';

import '../media/media_item.dart';
import '../media/media_item_types.dart';
import '../media/media_rating.dart';
import '../media/media_server_client.dart';
import '../utils/content_utils.dart';
import '../utils/formatters.dart';
import '../utils/media_image_helper.dart';
import '../utils/platform_detector.dart';
import 'media_rating_badge.dart';
import 'optimized_media_image.dart';

/// Full-bleed handheld feature, followed by the title's real playback actions.
class LurokaMobileTitleHeader extends StatelessWidget {
  const LurokaMobileTitleHeader({
    super.key,
    required this.item,
    required this.client,
    this.actions,
    required this.ratings,
    this.offlinePoster,
    this.offlineBackdrop,
    this.hideSpoilers = false,
  });
  final MediaItem item;
  final MediaServerClient? client;
  final Widget? actions;
  final List<MediaRatingSource> ratings;
  final Widget? offlinePoster, offlineBackdrop;
  final bool hideSpoilers;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final hidden = hideSpoilers && item.isEpisode && item.shouldHideSpoiler;
    final title = item.isEpisode ? item.grandparentTitle ?? item.displayTitle : item.displayTitle;
    final art = hidden ? item.grandparentArtPath : (item.isEpisode ? item.thumbPath ?? item.artPath : item.artPath);
    final poster = hidden ? item.grandparentThumbPath : item.thumbPath;
    final metadata = [
      if (item.year != null) '${item.year}',
      if (!item.isShow && (item.durationMs ?? 0) > 0) formatDurationTextual(item.durationMs!),
      if (item.contentRating?.isNotEmpty == true) formatContentRating(item.contentRating!),
      if (item.genres?.isNotEmpty == true) item.genres!.first,
    ];
    final size = MediaQuery.sizeOf(context);
    final tablet = PlatformDetector.isTablet(context);
    final inset = tablet ? (size.width * .055).clamp(28.0, 64.0) : 20.0;
    final landscape = tablet && size.width > size.height;
    final height = tablet
        ? (size.height * (landscape ? .51 : .42)).clamp(300.0, 530.0)
        : (size.width * .86).clamp(260.0, 430.0);
    final logo = !item.isEpisode && item.clearLogoPath?.isNotEmpty == true;
    final original = item.originalTitle?.trim() ?? '';
    final latin = RegExp('[a-zA-Z]');
    final readableTitle = !item.isEpisode && !latin.hasMatch(title) && latin.hasMatch(original) ? original : title;
    return Column(
      key: const ValueKey('luroka_mobile_title_header'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Stack(
          alignment: Alignment.bottomLeft,
          children: [
            Positioned.fill(
              child: ExcludeSemantics(
                child:
                    (hidden
                        ? null
                        : item.isEpisode
                        ? offlinePoster
                        : offlineBackdrop) ??
                    (!hidden && art == null ? offlinePoster : null) ??
                    OptimizedMediaImage(
                      client: client,
                      imagePath: art ?? poster,
                      imageType: item.isEpisode && !hidden && item.thumbPath != null
                          ? ImageType.thumb
                          : art == null
                          ? ImageType.poster
                          : ImageType.art,
                      fit: BoxFit.cover,
                      alignment: Alignment.topCenter,
                      placeholder: (_, _) => ColoredBox(color: colors.surface),
                    ),
              ),
            ),
            if (landscape)
              const Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [Colors.black54, Colors.transparent], stops: [0, .7]),
                  ),
                ),
              ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      const Color(0x45000000),
                      const Color(0x03000000),
                      const Color(0x30000000),
                      const Color(0xa0000000),
                      Color.lerp(Colors.black, theme.scaffoldBackgroundColor, .35)!,
                      theme.scaffoldBackgroundColor,
                    ],
                    stops: const [0, .24, .46, .68, .89, 1],
                  ),
                ),
              ),
            ),
            // Text sets the minimum space it needs, including when a server logo fails.
            Container(
              width: double.infinity,
              constraints: BoxConstraints(minHeight: height),
              alignment: Alignment.bottomLeft,
              padding: EdgeInsets.fromLTRB(
                inset,
                MediaQuery.paddingOf(context).top + 84,
                landscape ? size.width * .35 : inset,
                14,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (logo)
                    OptimizedMediaImage(
                      client: client,
                      imagePath: item.clearLogoPath,
                      imageType: ImageType.heroLogo,
                      width: tablet ? 340 : 270,
                      height: tablet ? 100 : 78,
                      fit: BoxFit.contain,
                      alignment: Alignment.centerLeft,
                      placeholder: (_, _) => const SizedBox.shrink(),
                      errorWidget: (_, _, _) => const SizedBox.shrink(),
                    ),
                  Text(
                    readableTitle,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: logo
                          ? (tablet ? 24 : 20)
                          : tablet
                          ? 40
                          : title.length > 30
                          ? 28
                          : 34,
                      fontWeight: FontWeight.w800,
                      letterSpacing: logo ? -.25 : -.7,
                      height: 1.14,
                      shadows: const [Shadow(color: Colors.black87, blurRadius: 10)],
                    ),
                  ),
                  if (item.isEpisode && !hidden) ...[
                    const SizedBox(height: 6),
                    Text(
                      [
                        ?formatSeasonEpisodeLabel(item.parentIndex, item.index),
                        item.displayTitle,
                      ].where((part) => part.isNotEmpty).join(' · '),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                    ),
                  ],
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 12,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      if (metadata.isNotEmpty)
                        Text(
                          metadata.join('  ·  '),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w500),
                        ),
                      if (ratings.isNotEmpty)
                        InlineRatingBadges(
                          ratings: ratings,
                          textStyle: const TextStyle(color: Colors.white, fontSize: 12),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        if (actions case final actions?)
          SafeArea(
            top: false,
            bottom: false,
            child: Padding(
              padding: EdgeInsets.fromLTRB(tablet ? inset : 20, 4, tablet ? inset : 20, 12),
              child: actions,
            ),
          ),
      ],
    );
  }
}

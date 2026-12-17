import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../utils/app_identity.dart';
import '../utils/platform_detector.dart';

/// Luroka's standalone mark. Light surfaces use the one-color silhouette so
/// the warm highlights remain legible at small navigation sizes.
class LurokaMark extends StatelessWidget {
  const LurokaMark({super.key, this.size = 28, this.color});

  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final tint = color ?? (colors.brightness == Brightness.light ? colors.onSurface : null);
    return SvgPicture.asset(
      AppIdentity.markAsset,
      width: size,
      height: size,
      semanticsLabel: AppIdentity.name,
      colorFilter: tint == null ? null : ColorFilter.mode(tint, BlendMode.srcIn),
    );
  }
}

class MobileShelfHeading extends StatelessWidget {
  const MobileShelfHeading(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    final tablet = PlatformDetector.isTablet(context);
    final theme = Theme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ExcludeSemantics(child: LurokaMark(size: tablet ? 20 : 16, color: theme.colorScheme.primary)),
        SizedBox(width: tablet ? 8 : 6),
        Flexible(
          child: Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleLarge?.copyWith(fontSize: tablet ? 20 : 18, fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
  }
}

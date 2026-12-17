import 'package:flutter/material.dart';

import '../../focus/focusable_wrapper.dart';
import '../../models/kids_avatar.dart';
import '../../theme/kids_style.dart';
import '../../utils/platform_detector.dart';
import 'kids_avatar.dart';

class KidsAvatarChooser extends StatelessWidget {
  const KidsAvatarChooser({super.key, required this.value, required this.onChanged, this.older = false});
  final KidsAvatarKind value;
  final ValueChanged<KidsAvatarKind>? onChanged;
  final bool older;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, bounds) {
      final tv = PlatformDetector.isTV();
      final columns = ((bounds.maxWidth + 12) / (tv ? 108 : 128)).floor().clamp(2, tv ? 6 : 7);
      final width = ((bounds.maxWidth - 12 * (columns - 1)) / columns).clamp(92.0, 116.0).toDouble();
      final labelStyle = Theme.of(context).textTheme.labelLarge;
      final labelHeight = MediaQuery.textScalerOf(context).scale(labelStyle?.fontSize ?? 14) * 2.5 + 2;
      return Wrap(
        alignment: WrapAlignment.center,
        runAlignment: WrapAlignment.center,
        spacing: 12,
        runSpacing: 12,
        children: [
          for (final avatar in KidsAvatarKind.values)
            FocusableWrapper(
              semanticLabel: kidsAvatarLabel(avatar),
              checked: value == avatar,
              borderRadius: 22,
              focusScale: KidsStyle.reduceMotion(context) ? 1 : 1.03,
              canRequestFocus: onChanged != null,
              descendantsAreFocusable: false,
              onSelect: onChanged == null ? null : () => onChanged!(avatar),
              child: InkWell(
                canRequestFocus: false,
                borderRadius: BorderRadius.circular(22),
                onTap: onChanged == null ? null : () => onChanged!(avatar),
                child: AnimatedContainer(
                  key: ValueKey('kids-avatar-${avatar.name}'),
                  duration: KidsStyle.motion(context),
                  width: width,
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: tv ? 8 : 12),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: value == avatar ? Theme.of(context).colorScheme.primary : Colors.transparent,
                      width: 2,
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          KidsAvatar(avatar: avatar, size: tv ? 58 : (width - 20).clamp(64.0, 96.0), older: older),
                          if (tv && value == avatar)
                            PositionedDirectional(
                              end: -4,
                              bottom: -3,
                              child: Icon(
                                Icons.check_circle_rounded,
                                color: Theme.of(context).colorScheme.primary,
                                size: 20,
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        height: tv ? labelHeight : null,
                        child: Text(
                          kidsAvatarLabel(avatar),
                          textAlign: TextAlign.center,
                          maxLines: tv ? 2 : null,
                          overflow: tv ? TextOverflow.ellipsis : null,
                          style: tv ? labelStyle?.copyWith(height: 1.25) : labelStyle,
                        ),
                      ),
                      if (!tv && value == avatar)
                        const Padding(
                          padding: EdgeInsets.only(top: 4),
                          child: Icon(Icons.check_circle_rounded, size: 18),
                        ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      );
    },
  );
}

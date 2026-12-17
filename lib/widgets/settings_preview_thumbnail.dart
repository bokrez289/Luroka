import 'package:flutter/material.dart';

import '../i18n/strings.g.dart';
import '../utils/platform_detector.dart';
import 'expanded_settings_preview.dart';
import '../focus/focusable_button.dart';

/// Fits one device viewport into the available space. The page stays at its
/// normal layout width; only the finished viewport is scaled down.
class SettingsPreviewThumbnail extends StatelessWidget {
  const SettingsPreviewThumbnail({
    super.key,
    required this.preview,
    this.onExpand,
    this.focusNode,
    this.onNavigateLeft,
    this.onNavigateDown,
    this.interactive = true,
  });
  final Widget preview;
  final VoidCallback? onExpand;
  final FocusNode? focusNode;
  final VoidCallback? onNavigateLeft;
  final VoidCallback? onNavigateDown;
  final bool interactive;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final tv = PlatformDetector.isTV();
    final tablet = PlatformDetector.isMobile(context) && PlatformDetector.isTablet(context);
    final width = tv
        ? 960.0
        : tablet
        ? 1080.0
        : size.width;
    final height = tv
        ? 540.0
        : tablet
        ? 608.0
        : size.height;
    final open = onExpand ?? () => showExpandedSettingsPreview(context, preview);
    final frame = Material(
      color: Theme.of(context).colorScheme.surfaceContainerLow,
      borderRadius: BorderRadius.circular(14),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: interactive ? open : null,
        child: Semantics(
          button: interactive,
          label: interactive ? t.common.fullscreen : null,
          child: Padding(
            padding: const EdgeInsets.all(6),
            child: SizedBox.expand(
              child: FittedBox(
                fit: BoxFit.contain,
                child: SizedBox(
                  width: width,
                  height: height,
                  child: ClipRect(
                    child: ExcludeSemantics(
                      child: ExcludeFocus(
                        child: IgnorePointer(
                          child: MediaQuery(
                            data: MediaQuery.of(context).copyWith(size: Size(width, height), padding: EdgeInsets.zero),
                            child: PrimaryScrollController.none(child: SingleChildScrollView(child: preview)),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    if (!interactive) return frame;
    return FocusableButton(
      focusNode: focusNode,
      onPressed: open,
      onNavigateLeft: onNavigateLeft,
      onNavigateDown: onNavigateDown,
      borderRadius: 14,
      child: frame,
    );
  }
}

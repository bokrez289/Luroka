import 'package:flutter/material.dart';

import '../i18n/strings.g.dart';
import '../utils/platform_detector.dart';
import 'appearance_workspace.dart';
import 'live_home_preview.dart';
import 'expanded_settings_preview.dart';
import 'settings_preview_thumbnail.dart';
import 'tv_library_layout_preview.dart';
import '../focus/focusable_button.dart';

/// A device miniature with a full-size view one tap away.
class MobileSettingsPreviewFrame extends StatelessWidget {
  const MobileSettingsPreviewFrame({
    super.key,
    required this.categoryId,
    this.previewFocus,
    this.onReturn,
    this.showBrowsePreview = false,
    this.focusedSetting,
    this.showLibraryPicker = false,
  });
  final String categoryId;
  final FocusNode? previewFocus;
  final VoidCallback? onReturn;
  final bool showBrowsePreview;
  final String? focusedSetting;
  final bool showLibraryPicker;

  static double heightFor(BuildContext context) => PlatformDetector.isTV()
      ? 190
      : PlatformDetector.isTablet(context)
      ? (MediaQuery.sizeOf(context).height * .32).clamp(210.0, 340.0)
      : 160;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: heightFor(context),
    child: MobileSettingsPreview(
      categoryId: categoryId,
      previewFocus: previewFocus,
      onReturn: onReturn,
      showBrowsePreview: showBrowsePreview,
      focusedSetting: focusedSetting,
      showLibraryPicker: showLibraryPicker,
    ),
  );
}

class MobileSettingsPreview extends StatelessWidget {
  const MobileSettingsPreview({
    super.key,
    required this.categoryId,
    this.themeName,
    this.previewFocus,
    this.onReturn,
    this.showBrowsePreview = false,
    this.focusedSetting,
    this.showLibraryPicker = false,
  });
  final String categoryId;
  final String? themeName;
  final FocusNode? previewFocus;
  final VoidCallback? onReturn;
  final bool showBrowsePreview;
  final String? focusedSetting;
  final bool showLibraryPicker;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final tablet = PlatformDetector.isMobile(context) && PlatformDetector.isTablet(context);
    final preview = showLibraryPicker
        ? const TvLibraryLayoutPreview()
        : categoryId == 'library'
        ? const LibrarySettingsPreview(embedded: true, rows: 2)
        : LiveHomePreview(
            previewKey: ValueKey(PlatformDetector.isTV() ? 'tv-mini-home-preview' : 'mobile-mini-home-preview'),
            showNavigation: PlatformDetector.isTV(),
            showEmptyExample: tablet,
            showBrowsePreview: showBrowsePreview,
            focusedSetting: focusedSetting,
          );
    final title = switch (categoryId) {
      'appearance' => t.tvSettingsV2.themePreview,
      'home' => t.tvSettingsV2.homePreview,
      _ => t.tvSettingsV2.libraryPreview,
    };
    final homeEditor = categoryId == 'home' && PlatformDetector.isMobile(context);
    void open() => showExpandedSettingsPreview(
      context,
      homeEditor ? const SingleChildScrollView(child: LiveHomePreview(editor: true)) : preview,
      viewportPreview: showLibraryPicker
          ? (height) => TvLibraryLayoutPreview(viewportHeight: height, interactive: true)
          : null,
      interactive: showLibraryPicker || homeEditor,
    );
    if (themeName != null) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: Material(
          color: colors.surface,
          borderRadius: BorderRadius.circular(14),
          child: InkWell(
            onTap: open,
            borderRadius: BorderRadius.circular(14),
            child: Row(
              children: [
                const SizedBox(width: 10),
                SizedBox(width: 76, height: 116, child: SettingsPreviewThumbnail(preview: preview, interactive: false)),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.labelMedium?.copyWith(color: colors.onSurfaceVariant),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        themeName!,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(color: colors.primary),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  key: const ValueKey('expand-settings-preview'),
                  tooltip: t.common.fullscreen,
                  icon: const Icon(Icons.open_in_full_rounded, size: 20),
                  onPressed: open,
                ),
              ],
            ),
          ),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(Icons.visibility_outlined, size: 18, color: colors.primary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  PlatformDetector.isTV() ? t.tvSettingsV2.previewLive : title,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
              FocusableButton(
                onPressed: open,
                child: IconButton(
                  key: const ValueKey('expand-settings-preview'),
                  tooltip: t.common.fullscreen,
                  icon: const Icon(Icons.open_in_full_rounded),
                  onPressed: open,
                ),
              ),
            ],
          ),
          // Keep the header readable at larger text sizes; the thumbnail can
          // shrink to the remaining height without clipping or overflowing.
          Flexible(
            child: SizedBox(
              height: tablet
                  ? MobileSettingsPreviewFrame.heightFor(context) - 62
                  : PlatformDetector.isTV()
                  ? 124
                  : 94,
              child: SettingsPreviewThumbnail(
                preview: preview,
                onExpand: open,
                focusNode: previewFocus,
                onNavigateDown: onReturn,
                onNavigateLeft: onReturn,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

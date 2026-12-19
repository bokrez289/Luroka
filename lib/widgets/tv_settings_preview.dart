import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

import '../i18n/strings.g.dart';
import '../screens/settings/subtitle_styling_screen.dart';
import '../services/settings_service.dart';
import 'appearance_workspace.dart';
import 'live_home_preview.dart';
import 'settings_preview_thumbnail.dart';
import 'expanded_settings_preview.dart';
import 'settings_builder.dart';
import 'settings_workspace_scope.dart';
import 'tv_library_dropdown.dart';
import 'tv_library_layout_preview.dart';
import '../focus/focusable_button.dart';

/// Informational only: no controls or second, disconnected theme selection.
class TvSettingsPreviewPanel extends StatelessWidget {
  const TvSettingsPreviewPanel({
    super.key,
    required this.categoryId,
    required this.help,
    this.previewFocus,
    this.onReturn,
    this.pinned = false,
  });
  final String categoryId;
  final ValueListenable<SettingsHelp?> help;
  final FocusNode? previewFocus;
  final VoidCallback? onReturn;
  final bool pinned;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ValueListenableBuilder<SettingsHelp?>(
      valueListenable: help,
      builder: (context, focused, _) {
        final homeArtwork = categoryId == 'library' && focused?.title == t.homeLayout.episodeThumbnails;
        final library = categoryId == 'library' && !homeArtwork;
        final home = categoryId == 'home' || homeArtwork;
        final showBrowsePreview = home && focused?.settingId == SettingsService.cinematicTvHomePreview.key;
        final picker = library && focused?.settingId == tvLibraryLayoutSettingId;
        final theme = categoryId == 'appearance';
        final subtitle =
            categoryId == 'subtitles' || (categoryId == 'audio' && focused?.title == t.settings.subtitleStyling);
        final title = picker
            ? t.libraries.tvLayoutTitle
            : library
            ? t.tvSettingsV2.libraryPreview
            : home
            ? t.tvSettingsV2.homePreview
            : theme
            ? t.tvSettingsV2.themePreview
            : subtitle
            ? t.tvSettingsV2.subtitlePreview
            : (focused?.title ?? '');
        final preview = picker
            ? const TvLibraryLayoutPreview()
            : library
            ? const LibrarySettingsPreview(embedded: true)
            : subtitle
            ? const _SubtitlePreview()
            : LiveHomePreview(
                previewKey: const ValueKey('tv-mini-home-preview'),
                showNavigation: true,
                showEmptyExample: theme,
                focusedSetting: focused?.settingId,
                showBrowsePreview: showBrowsePreview,
              );
        void open() => showExpandedSettingsPreview(
          context,
          subtitle ? const _SubtitlePreview(embedded: false) : preview,
          viewportPreview: picker
              ? (height) => TvLibraryLayoutPreview(viewportHeight: height, interactive: true)
              : null,
          interactive: picker,
        );
        if (pinned && (library || home || theme || subtitle)) {
          final isLtr = Directionality.of(context) == TextDirection.ltr;
          return SingleChildScrollView(
            key: const ValueKey('tv-contextual-preview'),
            primary: false,
            padding: const EdgeInsets.only(top: 14, bottom: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: 10),
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: colors.surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: colors.outlineVariant),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.visibility_outlined, size: 18, color: colors.primary),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(t.tvSettingsV2.previewLive, style: TextStyle(color: colors.primary)),
                            ),
                            FocusableButton(
                              focusNode: previewFocus,
                              onPressed: open,
                              onNavigateLeft: isLtr ? onReturn : null,
                              onNavigateRight: isLtr ? null : onReturn,
                              onNavigateDown: onReturn,
                              child: OutlinedButton.icon(
                                onPressed: open,
                                icon: const Icon(Icons.open_in_full_rounded, size: 16),
                                label: Text(t.common.fullscreen),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        if (subtitle)
                          preview
                        else
                          AspectRatio(
                            aspectRatio: 16 / 9,
                            child: SettingsPreviewThumbnail(preview: preview, interactive: false),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        }
        return Container(
          key: const ValueKey('tv-contextual-preview'),
          margin: const EdgeInsets.only(left: 12, bottom: 16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: colors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: colors.outlineVariant.withValues(alpha: .5)),
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Icon(Icons.visibility_outlined, size: 18, color: colors.primary),
                    const SizedBox(width: 7),
                    Expanded(
                      child: Text(
                        t.tvSettingsV2.previewLive,
                        style: Theme.of(
                          context,
                        ).textTheme.labelLarge?.copyWith(color: colors.primary, fontWeight: FontWeight.w700),
                      ),
                    ),
                    if (library || home || theme)
                      FocusableButton(
                        onPressed: open,
                        child: IconButton(
                          tooltip: t.common.fullscreen,
                          icon: const Icon(Icons.open_in_full_rounded),
                          onPressed: open,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 10),
                if (title.isNotEmpty)
                  Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                if (focused?.description.isNotEmpty == true) ...[
                  const SizedBox(height: 8),
                  Text(
                    focused!.description,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                  ),
                ],
                if (library || home || theme || subtitle) const SizedBox(height: 16),
                if (library)
                  AspectRatio(
                    aspectRatio: 16 / 9,
                    child: SettingsPreviewThumbnail(
                      preview: preview,
                      onExpand: open,
                      focusNode: previewFocus,
                      onNavigateLeft: onReturn,
                      onNavigateDown: onReturn,
                    ),
                  )
                else if (home || theme)
                  MiniHomePreview(
                    focusedSetting: focused?.settingId,
                    showEmptyExample: theme,
                    focusNode: previewFocus,
                    onReturn: onReturn,
                    showBrowsePreview: showBrowsePreview,
                  )
                else if (subtitle)
                  const _SubtitlePreview()
                else
                  Text(
                    t.tvSettingsV2.settingsSaved,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class MiniHomePreview extends StatelessWidget {
  const MiniHomePreview({
    super.key,
    this.showEmptyExample = false,
    this.focusedSetting,
    this.focusNode,
    this.onReturn,
    this.showBrowsePreview = false,
  });
  final FocusNode? focusNode;
  final VoidCallback? onReturn;
  final bool showBrowsePreview;
  final bool showEmptyExample;
  final String? focusedSetting;
  @override
  Widget build(BuildContext context) => AspectRatio(
    aspectRatio: 16 / 9,
    child: SettingsPreviewThumbnail(
      preview: LiveHomePreview(
        previewKey: const ValueKey('tv-mini-home-preview'),
        showEmptyExample: showEmptyExample,
        focusedSetting: focusedSetting,
        showBrowsePreview: showBrowsePreview,
      ),
      focusNode: focusNode,
      onNavigateLeft: onReturn,
      onNavigateDown: onReturn,
    ),
  );
}

class _SubtitlePreview extends StatelessWidget {
  const _SubtitlePreview({this.embedded = true});
  final bool embedded;
  @override
  Widget build(BuildContext context) => SettingsBuilder(
    prefs: [
      SettingsService.subtitleFontSize,
      SettingsService.subtitleTextColor,
      SettingsService.subtitleBorderSize,
      SettingsService.subtitleBorderColor,
      SettingsService.subtitleBackgroundColor,
      SettingsService.subtitleBackgroundOpacity,
      SettingsService.subtitleBold,
      SettingsService.subtitleItalic,
      SettingsService.subtitlePosition,
    ],
    builder: (context) => SubtitleStylingScreen.buildPreview(context, embedded: embedded),
  );
}

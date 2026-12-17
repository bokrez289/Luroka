import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:luroka/widgets/app_icon.dart';

import '../../../focus/input_mode_tracker.dart';
import '../../../i18n/strings.g.dart';
import '../../../media/media_version.dart';
import '../../../models/transcode_quality_preset.dart';
import '../../../utils/dialogs.dart';
import '../../../utils/formatters.dart';
import '../../../utils/quality_preset_labels.dart';
import '../../../widgets/focusable_list_tile.dart';
import '../../../widgets/overlay_sheet.dart';
import 'sheet_selection_column.dart';
import 'tv_player_drawer.dart';
import 'base_video_control_sheet.dart';
import 'player_quick_choice.dart';
import '../../tv_surface.dart';
import '../../../utils/platform_detector.dart';
import 'sheet_split_columns.dart';

Future<TranscodeQualityPreset?> showQualityPickerDialog(
  BuildContext context, {
  required MediaVersion? source,
  required TranscodeQualityPreset selected,
}) {
  final focusSelected = InputModeTracker.isKeyboardMode(context, listen: false);
  if (PlatformDetector.isTV()) {
    return showScopedDialog<TranscodeQualityPreset>(
      context: context,
      tvLayout: TvSurfaceLayout.side,
      builder: (context) => Material(
        color: Theme.of(context).colorScheme.surface,
        child: TvPlayerDrawer(
          title: t.mobileUi.streamingQuality,
          onBack: () => Navigator.pop(context),
          child: _QualityColumn(
            selected: selected,
            enabledForTranscoding: true,
            source: source,
            focusSelected: true,
            onSelected: (preset) => Navigator.pop(context, preset),
            showHeader: false,
          ),
        ),
      ),
    );
  }
  return showScopedDialog<TranscodeQualityPreset>(
    context: context,
    builder: (context) => Dialog(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 360, maxHeight: MediaQuery.sizeOf(context).height * .75),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(12, 4, 12, 10),
                child: Text(t.mobileUi.streamingQuality, style: Theme.of(context).textTheme.titleLarge),
              ),
              Flexible(
                child: _QualityColumn(
                  selected: selected,
                  enabledForTranscoding: true,
                  source: source,
                  focusSelected: focusSelected,
                  onSelected: (preset) => Navigator.pop(context, preset),
                  showHeader: false,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

String versionQualityPickerTitle({required bool showVersions, required bool showQuality}) {
  return showQuality
      ? (showVersions ? t.mobileUi.qualityAndVersions : t.mobileUi.streamingQuality)
      : t.mobileUi.fileVersions;
}

/// Combined picker for selecting the media [version] (left) and transcode
/// [quality] preset (right). The version column is hidden when there is only
/// one version so the quality list gets the full width. If the server doesn't
/// support video transcoding, the quality column is hidden entirely.
class VersionQualityPicker extends StatelessWidget {
  final List<MediaVersion> availableVersions;
  final int selectedMediaIndex;
  final TranscodeQualityPreset selectedQualityPreset;
  final bool serverSupportsTranscoding;
  final bool allowVersionSelection;
  final bool stacked;
  final bool tvDrawer;
  final bool phoneTray;
  final bool phonePopover;
  final ValueChanged<int> onVersionSelected;
  final ValueChanged<TranscodeQualityPreset> onQualitySelected;

  const VersionQualityPicker({
    super.key,
    required this.availableVersions,
    required this.selectedMediaIndex,
    required this.selectedQualityPreset,
    required this.serverSupportsTranscoding,
    this.allowVersionSelection = true,
    this.stacked = false,
    this.tvDrawer = false,
    this.phoneTray = false,
    this.phonePopover = false,
    required this.onVersionSelected,
    required this.onQualitySelected,
  });

  @override
  Widget build(BuildContext context) {
    final showVersions = allowVersionSelection && availableVersions.length > 1;
    final showQuality = serverSupportsTranscoding;
    final openVersions = phonePopover && showVersions && showQuality;

    final qualityColumn = FocusTraversalGroup(
      child: _QualityColumn(
        selected: selectedQualityPreset,
        enabledForTranscoding: serverSupportsTranscoding,
        source: selectedMediaIndex < 0 ? null : availableVersions.elementAtOrNull(selectedMediaIndex),
        onSelected: (preset) {
          OverlaySheetController.of(context).close();
          onQualitySelected(preset);
        },
        showHeader: showVersions && !tvDrawer && !phonePopover,
        focusSelected: tvDrawer,
        phoneTray: phoneTray,
        compactRows: phonePopover,
        openVersions: openVersions
            ? () => OverlaySheetController.of(context).push<void>(
                builder: (context) => BaseVideoControlSheet(
                  title: t.mobileUi.fileVersions,
                  icon: Symbols.video_library_rounded,
                  phonePopover: true,
                  onBack: OverlaySheetController.of(context).pop,
                  child: _VersionColumn(
                    versions: availableVersions,
                    selectedIndex: selectedMediaIndex,
                    onSelected: (index) {
                      OverlaySheetController.of(context).close();
                      onVersionSelected(index);
                    },
                    showHeader: false,
                    focusSelected: false,
                  ),
                ),
              )
            : null,
      ),
    );

    final versionColumn = FocusTraversalGroup(
      child: _VersionColumn(
        versions: availableVersions,
        selectedIndex: selectedMediaIndex,
        onSelected: (index) {
          OverlaySheetController.of(context).close();
          onVersionSelected(index);
        },
        showHeader: showQuality && !tvDrawer,
        focusSelected: tvDrawer,
        phoneTray: phoneTray && !showQuality,
      ),
    );

    if (showVersions && showQuality) {
      if (phonePopover) return qualityColumn;
      if (tvDrawer) {
        return TvPlayerDrawerTabs(
          labels: [t.videoControls.qualityColumnHeader, t.mobileUi.fileVersions],
          pages: [
            KeyedSubtree(key: const ValueKey('quality'), child: qualityColumn),
            versionColumn,
          ],
        );
      }
      return SheetSplitColumns(start: versionColumn, end: qualityColumn, stacked: stacked);
    } else if (showVersions) {
      return versionColumn;
    } else {
      return qualityColumn;
    }
  }
}

class _VersionColumn extends StatelessWidget {
  final bool phoneTray;
  final List<MediaVersion> versions;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final bool showHeader;
  final bool focusSelected;

  const _VersionColumn({
    required this.versions,
    required this.selectedIndex,
    required this.onSelected,
    required this.showHeader,
    required this.focusSelected,
    this.phoneTray = false,
  });

  @override
  Widget build(BuildContext context) {
    return SheetSelectionColumn(
      headerLabel: showHeader ? t.mobileUi.fileVersions : null,
      itemCount: versions.length,
      initialIndex: selectedIndex,
      focusSelected: focusSelected,
      quickTrayTitle: phoneTray ? t.mobileUi.fileVersions : null,
      quickTrayDetailsLabel: t.titlePage.more,
      itemBuilder: (context, index, scope) {
        final version = versions[index];
        final isSelected = index == selectedIndex;
        if (scope.quickTiles) {
          return PlayerQuickChoice(label: version.displayLabel, selected: isSelected, onTap: () => onSelected(index));
        }
        return _SelectionTile(
          key: scope.keyFor(index),
          focusNode: scope.focusNodeFor(index),
          label: version.displayLabel,
          isSelected: isSelected,
          onTap: () => onSelected(index),
        );
      },
    );
  }
}

class _QualityColumn extends StatelessWidget {
  final bool phoneTray;
  final bool compactRows;
  final VoidCallback? openVersions;
  final TranscodeQualityPreset selected;
  final bool enabledForTranscoding;
  final MediaVersion? source;
  final bool focusSelected;
  final ValueChanged<TranscodeQualityPreset> onSelected;
  final bool showHeader;

  const _QualityColumn({
    required this.selected,
    required this.enabledForTranscoding,
    required this.source,
    this.focusSelected = false,
    required this.onSelected,
    required this.showHeader,
    this.phoneTray = false,
    this.compactRows = false,
    this.openVersions,
  });

  @override
  Widget build(BuildContext context) {
    final presets = compactQualityPresets(
      sourceHeight: source?.resolutionHeight,
      sourceBitrateKbps: source?.bitrate,
      selected: selected,
    ).where((preset) => enabledForTranscoding || preset.isOriginal).toList();

    return SheetSelectionColumn(
      headerLabel: showHeader ? t.mobileUi.streamingQuality : null,
      itemCount: presets.length,
      initialIndex: presets.indexOf(selected),
      focusSelected: focusSelected,
      pinFirst: focusSelected,
      quickTrayTitle: phoneTray ? t.videoControls.qualityColumnHeader : null,
      quickTrayDetailsLabel: t.titlePage.more,
      scrollFooter: openVersions != null,
      footer: [
        if (openVersions != null)
          ListTile(
            title: Text(t.mobileUi.fileVersions),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: openVersions,
          ),
      ],
      itemBuilder: (context, index, scope) {
        final preset = presets[index];
        final isSelected = preset == selected;
        final enabled = preset.isOriginal || enabledForTranscoding;
        final bitrate = preset.isOriginal ? source?.bitrate : preset.videoBitrateKbps;
        final bitrateLabel = bitrate != null && bitrate > 0 ? ByteFormatter.formatBitrate(bitrate) : null;
        final sourceHeight = preset.isOriginal ? source?.resolutionHeight : null;
        final detail = [if (sourceHeight != null) '${sourceHeight}p', ?bitrateLabel].join(' · ');
        final label = preset.isOriginal ? t.videoControls.qualityOriginal : '${preset.resolutionHeight}p';

        if (scope.quickTiles) {
          return PlayerQuickChoice(
            label: label,
            detail: preset.isOriginal ? detail : qualityBitrateLabel(preset),
            selected: isSelected,
            onTap: enabled ? () => onSelected(preset) : null,
          );
        }
        return _SelectionTile(
          key: scope.keyFor(index),
          focusNode: scope.focusNodeFor(index),
          label: label,
          trailingText: focusSelected || compactRows ? null : detail,
          subtitle: focusSelected
              ? (preset.isOriginal ? (detail.isEmpty ? null : detail) : qualityBitrateLabel(preset))
              : compactRows && preset.isOriginal && detail.isNotEmpty
              ? detail
              : null,
          inlineDetail: compactRows && !preset.isOriginal ? qualityBitrateLabel(preset) : null,
          isSelected: isSelected,
          autofocus: focusSelected && isSelected,
          enabled: enabled,
          onTap: enabled ? () => onSelected(preset) : null,
        );
      },
    );
  }
}

class _SelectionTile extends StatelessWidget {
  final String label;
  final String? trailingText;
  final String? subtitle;
  final String? inlineDetail;
  final FocusNode? focusNode;
  final bool isSelected;
  final bool autofocus;
  final bool enabled;
  final VoidCallback? onTap;

  const _SelectionTile({
    super.key,
    required this.label,
    this.trailingText,
    this.subtitle,
    this.inlineDetail,
    this.focusNode,
    required this.isSelected,
    this.autofocus = false,
    this.enabled = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final primary = scheme.primary;
    final disabledColor = scheme.onSurface.withValues(alpha: 0.38);
    final titleColor = !enabled ? disabledColor : (isSelected ? primary : null);
    final trailingColor = !enabled ? disabledColor : scheme.onSurfaceVariant;

    final hasText = trailingText != null && trailingText!.isNotEmpty;
    final trailing = (hasText || isSelected)
        ? Row(
            mainAxisSize: .min,
            spacing: 12,
            children: [
              if (hasText) Text(trailingText!, style: TextStyle(color: trailingColor)),
              SizedBox.square(
                dimension: 20,
                child: isSelected ? AppIcon(Symbols.check_rounded, size: 20, fill: 1, color: primary) : null,
              ),
            ],
          )
        : null;

    final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(10));
    final title = Text(
      label,
      style: TextStyle(color: titleColor, fontWeight: isSelected ? FontWeight.w600 : null),
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Material(
        shape: shape,
        clipBehavior: Clip.antiAlias,
        color: isSelected ? primary.withValues(alpha: .12) : Colors.transparent,
        child: FocusableListTile(
          title: inlineDetail == null
              ? title
              : Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 10,
                  children: [
                    title,
                    Text(inlineDetail!, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: trailingColor)),
                  ],
                ),
          trailing: trailing,
          subtitle: subtitle == null ? null : Text(subtitle!),
          focusNode: focusNode,
          selected: isSelected,
          autofocus: autofocus,
          dense: false,
          visualDensity: VisualDensity.standard,
          enabled: enabled,
          onTap: onTap,
        ),
      ),
    );
  }
}

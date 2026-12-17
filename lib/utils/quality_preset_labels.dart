import '../i18n/strings.g.dart';
import 'package:intl/intl.dart';
import '../models/transcode_quality_preset.dart';
import 'formatters.dart';

/// User-facing label for a quality preset.
///
/// Examples:
/// - [TranscodeQualityPreset.original] → "Original"
/// - [TranscodeQualityPreset.p720_2mbps] → "720p 2 Mbps"
/// - [TranscodeQualityPreset.p480_1_5mbps] → "480p 1.5 Mbps"
String qualityPresetLabel(TranscodeQualityPreset preset, {int? sourceBitrateKbps}) {
  if (preset.isOriginal) {
    final bitrate = sourceBitrateKbps != null && sourceBitrateKbps > 0
        ? ByteFormatter.formatBitrate(sourceBitrateKbps)
        : null;
    return [t.videoControls.qualityOriginal, ?bitrate].join(' ');
  }
  final height = preset.resolutionHeight?.toString() ?? '';
  final bitrate = _formatBitrate(preset.videoBitrateKbps!);
  return t.videoControls.qualityPresetLabel(resolution: height, bitrate: bitrate);
}

String qualityBitrateLabel(TranscodeQualityPreset preset) => preset.isOriginal
    ? t.videoControls.qualityOriginal
    : t.videoControls.qualityBitrateLabel(
        bitrate: NumberFormat('0.#', LocaleSettings.currentLocale.languageTag).format(preset.videoBitrateKbps! / 1000),
      );

/// Keep Original and limits that can reduce the source's resolution or bitrate.
Iterable<TranscodeQualityPreset> compactQualityPresets({
  int? sourceHeight,
  int? sourceBitrateKbps,
  TranscodeQualityPreset? selected,
}) {
  final height = sourceHeight != null && sourceHeight > 0 ? sourceHeight : null;
  final bitrate = sourceBitrateKbps != null && sourceBitrateKbps > 0 ? sourceBitrateKbps : null;
  return TranscodeQualityPreset.displayOrder.where((preset) {
    if (preset.isOriginal || preset == selected) return true;
    final presetHeight = preset.resolutionHeight!;
    if (height != null && presetHeight > height) return false;
    return (height != null && presetHeight < height) || bitrate == null || preset.videoBitrateKbps! < bitrate;
  });
}

String _formatBitrate(int kbps) {
  final mbps = kbps / 1000.0;
  if (mbps >= 10) return mbps.toStringAsFixed(0);
  if (mbps == mbps.roundToDouble()) return mbps.toStringAsFixed(0);
  return mbps.toStringAsFixed(1);
}

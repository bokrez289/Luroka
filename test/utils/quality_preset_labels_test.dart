import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/i18n/strings.g.dart';
import 'package:luroka/models/transcode_quality_preset.dart';
import 'package:luroka/utils/quality_preset_labels.dart';

void main() {
  test('TV quality label uses the selected bitrate and the active locale', () async {
    addTearDown(() => LocaleSettings.setLocale(AppLocale.en));
    await LocaleSettings.setLocale(AppLocale.en);
    expect(qualityBitrateLabel(TranscodeQualityPreset.original), 'Original');
    expect(qualityBitrateLabel(TranscodeQualityPreset.p720_4mbps), '4 Mbps');
    await LocaleSettings.setLocale(AppLocale.de);
    expect(qualityBitrateLabel(TranscodeQualityPreset.p480_1_5mbps), '1,5 Mbit/s');
    for (final locale in AppLocale.values) {
      await LocaleSettings.setLocale(locale);
      expect(qualityBitrateLabel(TranscodeQualityPreset.p720_4mbps), isNotEmpty);
      expect(t.videoControls.subtitleOptions, isNotEmpty);
    }
  });

  group('qualityPresetLabel', () {
    test('original returns "Original" (default English locale)', () {
      expect(qualityPresetLabel(TranscodeQualityPreset.original), 'Original');
      expect(qualityPresetLabel(TranscodeQualityPreset.original, sourceBitrateKbps: 12400), 'Original 12.4 Mbps');
      expect(qualityPresetLabel(TranscodeQualityPreset.original, sourceBitrateKbps: 0), 'Original');
    });

    test('integer-mbps preset renders without decimal', () {
      // 2000 kbps -> 2 Mbps (whole number)
      expect(qualityPresetLabel(TranscodeQualityPreset.p720_2mbps), '720p 2 Mbps');
      expect(qualityPresetLabel(TranscodeQualityPreset.p720_2mbps, sourceBitrateKbps: 12400), '720p 2 Mbps');
    });

    test('fractional-mbps preset renders with one decimal', () {
      // 1500 kbps -> 1.5 Mbps
      expect(qualityPresetLabel(TranscodeQualityPreset.p480_1_5mbps), '480p 1.5 Mbps');
    });

    test('large bitrate (>=10 Mbps) drops decimal', () {
      // 10000 kbps -> 10 Mbps
      expect(qualityPresetLabel(TranscodeQualityPreset.p1080_10mbps), '1080p 10 Mbps');
      // 20000 kbps -> 20 Mbps
      expect(qualityPresetLabel(TranscodeQualityPreset.p1080_20mbps), '1080p 20 Mbps');
    });

    test('low-resolution presets have correct height', () {
      expect(qualityPresetLabel(TranscodeQualityPreset.p240_320), startsWith('240p '));
      expect(qualityPresetLabel(TranscodeQualityPreset.p320_720), startsWith('320p '));
    });

    test('all 1080p presets render with 1080p prefix', () {
      for (final preset in [
        TranscodeQualityPreset.p1080_8mbps,
        TranscodeQualityPreset.p1080_10mbps,
        TranscodeQualityPreset.p1080_12mbps,
        TranscodeQualityPreset.p1080_20mbps,
      ]) {
        expect(qualityPresetLabel(preset), startsWith('1080p '));
      }
    });

    test('all 720p presets render with 720p prefix', () {
      for (final preset in [
        TranscodeQualityPreset.p720_2mbps,
        TranscodeQualityPreset.p720_3mbps,
        TranscodeQualityPreset.p720_4mbps,
      ]) {
        expect(qualityPresetLabel(preset), startsWith('720p '));
      }
    });

    test('every non-original preset renders without throwing', () {
      for (final preset in TranscodeQualityPreset.values) {
        expect(qualityPresetLabel(preset), isNotEmpty);
      }
    });
  });

  test('quality choices skip higher resolutions and caps that cannot lower the source', () {
    final presets = compactQualityPresets(sourceHeight: 720, sourceBitrateKbps: 3000);
    expect(presets.take(3), [
      TranscodeQualityPreset.original,
      TranscodeQualityPreset.p720_2mbps,
      TranscodeQualityPreset.p480_1_5mbps,
    ]);
    expect(compactQualityPresets(), TranscodeQualityPreset.displayOrder);
  });
}

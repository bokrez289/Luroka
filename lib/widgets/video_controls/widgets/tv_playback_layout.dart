import 'package:flutter/widgets.dart';
import '../../../services/settings_service.dart';

double tvPlaybackScale(BuildContext context) {
  final size = MediaQuery.sizeOf(context);
  return (size.shortestSide / 720).clamp(.85, 2.0);
}

double get tvPlaybackMargin =>
    (SettingsService.instanceOrNull?.read(SettingsService.tvScreenMargin) ?? 0).clamp(0, 8) / 100;

double tvDockBottom(BuildContext context) => MediaQuery.sizeOf(context).height * (.05 + tvPlaybackMargin);

const _pictureGap = 18 / 1080;

double _letterboxFraction(Size size, double? aspect) {
  final picture = aspect != null && aspect.isFinite && aspect > size.aspectRatio ? size.width / aspect : size.height;
  return (1 - picture / size.height) / 2;
}

double tvVideoTop(BuildContext context, double? aspect) {
  final size = MediaQuery.sizeOf(context);
  final inset = _letterboxFraction(size, aspect) + _pictureGap;
  return size.height * inset.clamp(.045 + tvPlaybackMargin, .24);
}

int tvRestingSubtitleLimit(Size size, double? aspect, {required bool screenRelative}) {
  final bar = _letterboxFraction(size, aspect).clamp(0.0, .45);
  // On the TCL, MPV at sub-pos 100 already leaves 60px below descenders at 1080p.
  // Exo instead positions within the fitted picture.
  final shift = screenRelative ? bar + _pictureGap - 60 / 1080 : _pictureGap / (1 - 2 * bar);
  return (100 * (1 - shift)).round().clamp(0, 100);
}

int tvPlaybackSubtitlePositionLimit(BuildContext context) {
  final height = MediaQuery.sizeOf(context).height;
  final reserve = tvDockBottom(context) + 70 + 62 * tvPlaybackScale(context);
  return (100 * (1 - reserve / height)).floor().clamp(0, 100);
}

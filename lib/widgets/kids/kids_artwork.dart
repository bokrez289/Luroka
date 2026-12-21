import 'package:flutter/material.dart';
import '../../services/kids_profile_service.dart';

const _path = 'assets/branding/worlds';
final _kids = KidsProfileService.instance;
String _edition(String scene) => switch (scene) {
  'Moonrise' => 'moon',
  'Sunlit Coast' => 'coast',
  _ => 'after',
};

Color get cinemaAccent => _kids.isActiveKids
    ? _kids.atmosphereFor(_kids.activeId!).accentFor(_kids.sceneFor(_kids.activeId!))
    : const Color(0xffffdc65);

Color get cinemaBackground => _kids.isActiveKids
    ? _kids.atmosphereFor(_kids.activeId!).backgroundFor(_kids.sceneFor(_kids.activeId!))
    : const Color(0xff081529);

String cinemaAsset(String art) {
  if (!_kids.usesAfterglow) return '$_path/$art.webp';
  final edition = _edition(_kids.sceneFor(_kids.activeId!));
  if (art == 'sky') return '$_path/$edition-i8.webp';
  if (art == 'projector') return '$_path/$edition-x6.webp';
  if (art == 'history') return '$_path/$edition-x7.webp';
  return '$_path/$edition-c${art.replaceFirst('theatre-', '')}.webp';
}

String worldAsset(int number, {String? world, String? previewScene}) {
  if (previewScene == null ? !_kids.usesAfterglow : previewScene == 'Carousel') {
    if (world == '☾ Bedtime') return '$_path/moon-x3.webp';
    if (world == '✿ Learning') return '$_path/after-x4.webp';
    return '$_path/$number.webp';
  }
  final edition = _edition(previewScene ?? _kids.sceneFor(_kids.activeId!));
  final extra = switch (world) {
    'Because you love…' => 0,
    'New adventures' => 1,
    'Cosy stories' => 2,
    '☾ Bedtime' => 3,
    '✿ Learning' => 4,
    '♡ Together' => 5,
    'Made for you' => 8,
    _ => null,
  };
  if (extra != null) return '$_path/$edition-x$extra.webp';
  final name = switch (number) {
    >= 4 && <= 11 => 'a${number - 4}',
    >= 16 && <= 23 => 'a${number - 8}',
    29 => 'i0',
    26 => 'i1',
    28 => 'i2',
    12 => 'i3',
    24 => 'i4',
    25 => 'i5',
    13 => 'i6',
    27 => 'i7',
    3 => 'i8',
    2 => 'a7',
    0 => 'a3',
    _ => 'i8',
  };
  return '$_path/$edition-$name.webp';
}

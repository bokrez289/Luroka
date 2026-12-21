import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'kids_avatar.dart';
import 'kids_atmosphere.dart';

/// Portable child settings. Server credentials and parent PINs never belong in
/// this format. Restore is reviewed as a new profile under the current parent.
@immutable
class KidsProfileBackup {
  KidsProfileBackup({
    required this.name,
    required this.maxAge,
    required this.theme,
    this.quietScenery,
    this.atmosphere = KidsAtmosphere.sunshine,
    required this.avatar,
    required Set<String>? libraries,
    required this.animationOnly,
    required this.allowUnrated,
    this.avoid = const [],
    this.guide = const {},
    this.scene,
    this.recentRows,
    this.companion,
    this.hiddenTitles = const [],
    this.learningStart,
    this.learningEnd,
    this.learning = const [],
    this.storageGiB,
    this.weekend,
    this.autoplay = true,
    this.fitMovies = false,
    this.dailyWatchMinutes,
    this.bedtimeStart,
    this.bedtimeEnd,
    this.approvedOnly = false,
    Map<String, String> approvedTitles = const {},
    List<String> viewingExclusions = const [],
  }) : libraries = libraries == null ? null : Set.unmodifiable(libraries),
       viewingExclusions = List.unmodifiable(viewingExclusions),
       approvedTitles = Map.unmodifiable(approvedTitles);

  static const format = 'luroka-kids-profile';
  static const version = 2;
  static const maxFileBytes = 2 * 1024 * 1024;
  final String name;
  final int maxAge;
  final bool theme;
  final bool? quietScenery;
  final KidsAtmosphere atmosphere;
  final KidsAvatarKind avatar;
  final Set<String>? libraries;
  final bool animationOnly;
  final bool allowUnrated;
  final List<String> avoid;
  final Map<String, dynamic> guide;
  final String? scene, companion;
  final List<String>? recentRows;
  final List<String> hiddenTitles;
  final int? learningStart, learningEnd;
  final List<String> learning;
  final int? storageGiB;
  final int? weekend;
  final bool autoplay;
  final bool fitMovies;
  final int? dailyWatchMinutes;
  final int? bedtimeStart;
  final int? bedtimeEnd;
  final List<String> viewingExclusions;
  final bool approvedOnly;
  final Map<String, String> approvedTitles;

  String encode() => const JsonEncoder.withIndent('  ').convert({
    'format': format,
    'version': guide.isNotEmpty
        ? 3
        : approvedOnly || approvedTitles.isNotEmpty
        ? version
        : 1,
    'profile': {
      'name': name,
      'maxAge': maxAge,
      'theme': theme,
      if (quietScenery != null) 'quietScenery': quietScenery,
      'atmosphere': atmosphere.name,
      'avatar': avatar.name,
      'libraries': libraries?.toList(),
      'animationOnly': animationOnly,
      'allowUnrated': allowUnrated,
      'avoid': avoid,
      if (guide.isNotEmpty) 'guide': guide,
      'scene': ?scene,
      'recentRows': ?recentRows,
      'companion': ?companion,
      'hiddenTitles': hiddenTitles,
      'learning': learning,
      'learningStart': learningStart,
      'learningEnd': learningEnd,
      'storageGiB': storageGiB,
      'weekend': weekend,
      'autoplay': autoplay,
      'fitMovies': fitMovies,
      'dailyWatchMinutes': dailyWatchMinutes,
      'bedtimeStart': bedtimeStart,
      'bedtimeEnd': bedtimeEnd,
      'viewingExclusions': viewingExclusions,
      'approvedOnly': approvedOnly,
      'approvedTitles': approvedTitles,
    },
  });

  factory KidsProfileBackup.decode(String contents) {
    if (contents.length > maxFileBytes || utf8.encode(contents).length > maxFileBytes) {
      throw const FormatException('Kids backup is too large');
    }
    final json = jsonDecode(contents);
    if (json is! Map<String, dynamic> ||
        json['format'] != format ||
        (json['version'] != 1 && json['version'] != version && json['version'] != 3) ||
        json['profile'] is! Map<String, dynamic>) {
      throw const FormatException('Not a supported kids profile backup');
    }
    final profile = json['profile'] as Map<String, dynamic>;
    final recentRows = profile['recentRows'];
    if (recentRows != null && (recentRows is! List || recentRows.length > 2 || recentRows.any((v) => v is! String))) {
      throw const FormatException('Invalid recent rows');
    }
    final name = profile['name'];
    final age = profile['maxAge'];
    final avatar = profile['avatar'];
    final avoid = profile['avoid'];
    final guide = profile['guide'];
    bool validLevels(dynamic map) =>
        map == null || map is Map<String, dynamic> && map.values.every((v) => v is int && v >= 0 && v <= 3);
    bool validReport(dynamic report) =>
        report is Map<String, dynamic> &&
        report['title'] is String &&
        (report['parentAge'] == null ||
            const [0, 6, 7, 12, 13, 14, 15, 16, 17, 18].contains(report['parentAge']) && report['parentAge'] is int) &&
        (report['year'] == null || report['year'] is int) &&
        (report['server'] == null || report['server'] is String) &&
        (report['imdb'] == null || report['imdb'] is String && RegExp(r'^tt\d+$').hasMatch(report['imdb'])) &&
        ['blocked', 'reviewed'].every((k) => report[k] == null || report[k] is bool) &&
        [
          'clues',
          'ratings',
        ].every((k) => report[k] == null || report[k] is List && (report[k] as List).every((v) => v is String)) &&
        validLevels(report['levels']);
    if ((json['version'] == 3 && guide == null) ||
        (guide != null &&
            (guide is! Map<String, dynamic> ||
                !validLevels(guide['limits']) ||
                (guide['verifiedOnly'] != null && guide['verifiedOnly'] is! bool) ||
                (guide['reports'] != null &&
                    (guide['reports'] is! Map<String, dynamic> ||
                        !(guide['reports'] as Map).values.every(validReport)))))) {
      throw const FormatException('Invalid family guide');
    }
    if (avoid != null && (avoid is! List || avoid.length > 12 || avoid.any((key) => key is! String || key.length > 64)))
      throw const FormatException('Invalid content filters');
    final hidden = profile['hiddenTitles'];
    if (hidden != null &&
        (hidden is! List || hidden.any((key) => key is! String || key.length > 512 || !key.contains(':'))))
      throw const FormatException('Invalid hidden titles');
    final learning = profile['learning'], ls = profile['learningStart'], le = profile['learningEnd'];
    if ((learning != null &&
            (learning is! List || learning.any((key) => key is! String || key.length > 512 || !key.contains(':')))) ||
        ((ls == null) != (le == null)) ||
        (ls != null && (ls is! int || ls < 0 || ls >= 1440 || ls == le)) ||
        (le != null && (le is! int || le < 0 || le >= 1440)))
      throw const FormatException('Invalid learning schedule');
    final storage = profile['storageGiB'];
    if (storage != null && (storage is! int || storage < 1 || storage > 1024))
      throw const FormatException('Invalid download allowance');
    final weekend = profile['weekend'];
    final daily = profile['dailyWatchMinutes'];
    final start = profile['bedtimeStart'];
    final end = profile['bedtimeEnd'];
    final approvals = profile['approvedTitles'];
    if ((weekend != null && (weekend is! int || weekend < 1 || weekend > 1440)) ||
        (profile['autoplay'] != null && profile['autoplay'] is! bool) ||
        (profile['fitMovies'] != null && profile['fitMovies'] is! bool) ||
        name is! String ||
        name.trim().isEmpty ||
        name.length > 4096 ||
        age is! int ||
        !const [0, 7, 12, 16].contains(age) ||
        profile['theme'] is! bool ||
        (profile['quietScenery'] != null && profile['quietScenery'] is! bool) ||
        (profile['atmosphere'] != null && profile['atmosphere'] is! String) ||
        profile['animationOnly'] is! bool ||
        profile['allowUnrated'] is! bool ||
        (profile['approvedOnly'] != null && profile['approvedOnly'] is! bool) ||
        (approvals != null &&
            (approvals is! Map<String, dynamic> ||
                approvals.length > 1000 ||
                approvals.entries.any(
                  (entry) =>
                      entry.key.indexOf(':') <= 0 ||
                      entry.key.endsWith(':') ||
                      entry.key.length > 512 ||
                      entry.value is! String ||
                      (entry.value as String).trim().isEmpty ||
                      (entry.value as String).length > 512,
                ))) ||
        !KidsAvatarKind.values.any((value) => value.name == avatar) ||
        !profile.containsKey('libraries') ||
        (daily != null && (daily is! int || daily < 1 || daily > 1440)) ||
        (start == null) != (end == null) ||
        (start != null && (start is! int || start < 0 || start >= 1440)) ||
        (end != null && (end is! int || end < 0 || end >= 1440)) ||
        (start != null && start == end)) {
      throw const FormatException('Invalid kids profile settings');
    }
    List<String> strings(Object? raw, int limit) {
      if (raw is! List ||
          raw.length > limit ||
          raw.any((value) => value is! String || value.isEmpty || value.length > 4096)) {
        throw const FormatException('Invalid kids backup list');
      }
      return raw.cast<String>().toSet().toList();
    }

    return KidsProfileBackup(
      name: name.trim(),
      maxAge: age,
      theme: profile['theme'] as bool,
      quietScenery: profile['quietScenery'] as bool?,
      atmosphere: KidsAtmosphere.fromId(profile['atmosphere'] as String?),
      avatar: KidsAvatarKind.fromId(avatar as String),
      libraries: profile['libraries'] == null ? null : strings(profile['libraries'], 2000).toSet(),
      animationOnly: profile['animationOnly'] as bool,
      allowUnrated: profile['allowUnrated'] as bool,
      avoid: (avoid as List?)?.cast<String>() ?? const [],
      guide: guide as Map<String, dynamic>? ?? const {},
      scene: profile['scene'] as String?,
      recentRows: (recentRows as List?)?.cast<String>(),
      companion: profile['companion'] as String?,
      hiddenTitles: (hidden as List?)?.cast<String>() ?? const [],
      learningStart: ls as int?,
      learningEnd: le as int?,
      learning: (learning as List?)?.cast<String>() ?? const [],
      storageGiB: storage as int?,
      weekend: profile['weekend'] as int?,
      autoplay: profile['autoplay'] as bool? ?? true,
      fitMovies: profile['fitMovies'] as bool? ?? false,
      dailyWatchMinutes: daily as int?,
      bedtimeStart: start as int?,
      bedtimeEnd: end as int?,
      viewingExclusions: strings(profile['viewingExclusions'], 50000),
      approvedOnly: profile['approvedOnly'] == true,
      approvedTitles: approvals is Map<String, dynamic> ? approvals.cast<String, String>() : const {},
    );
  }
}

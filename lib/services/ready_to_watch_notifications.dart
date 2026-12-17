import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../utils/notification_permission.dart';
import '../utils/platform_detector.dart';
import 'settings_service.dart';

enum ReadyNotificationDestination { requests, favorites }

typedef ReadyNotificationTap = ({
  String profileId,
  ReadyNotificationDestination destination,
  String? favoriteKey,
  String? requestKey,
});

abstract final class ReadyToWatchNotifications {
  static const _channel = MethodChannel('com.luroka/ready_to_watch_notifications');
  static const _enabled = BoolPref('ready_to_watch_notifications');
  static final taps = ValueNotifier(0);

  @visibleForTesting
  static bool? debugSupported;

  static bool get supported =>
      (debugSupported ?? (Platform.isAndroid || Platform.isIOS)) &&
      !PlatformDetector.isTV() &&
      !PlatformDetector.isAutomotive();
  static bool get enabled => SettingsService.instanceOrNull?.read(_enabled) ?? false;
  static Listenable get preference => SettingsService.instance.listenable(_enabled);

  static void listenForTaps() {
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'opened') taps.value++;
    });
  }

  static Future<bool> toggle() async {
    final settings = SettingsService.instance;
    if (enabled) {
      await settings.write(_enabled, false);
      await _invoke<void>('clear');
      return true;
    }
    await NotificationPermission.ensureForDownloads();
    if (await _invoke<bool>('allowed') != true) return false;
    await settings.write(_enabled, true);
    return true;
  }

  static Future<ReadyNotificationTap?> takeOpened() async {
    final payload = await _invoke<Map<Object?, Object?>>('takeOpenedNotification');
    final profileId = payload?['profile'];
    if (profileId is! String || profileId.isEmpty) return null;
    final destination = switch (payload?['destination']) {
      'requests' => ReadyNotificationDestination.requests,
      'favorites' => ReadyNotificationDestination.favorites,
      _ => null,
    };
    if (destination == null) return null;
    final favoriteKey = payload?['favoriteKey'];
    final requestKey = payload?['requestKey'];
    return (
      profileId: profileId,
      destination: destination,
      favoriteKey: favoriteKey is String && favoriteKey.isNotEmpty ? favoriteKey : null,
      requestKey: requestKey is String && requestKey.isNotEmpty ? requestKey : null,
    );
  }

  // shortcut: the profile-scoped availability check runs in the foreground;
  // closed-app delivery needs a server that can verify the same library scope.
  static Future<bool> show({
    required String profileId,
    required String title,
    required String? body,
    ReadyNotificationDestination destination = ReadyNotificationDestination.requests,
    String? favoriteKey,
    String? requestKey,
  }) async {
    if (!enabled) return false;
    final sent =
        await _invoke<bool>('show', {
          'profile': profileId,
          'title': title,
          'body': body,
          'destination': destination.name,
          'favoriteKey': ?favoriteKey,
          'requestKey': ?requestKey,
        }) ==
        true;
    if (sent && !enabled) await _invoke<void>('clear');
    return sent && enabled;
  }

  static Future<T?> _invoke<T>(String method, [Object? arguments]) async {
    try {
      return await _channel.invokeMethod<T>(method, arguments);
    } on PlatformException {
      return null;
    } on MissingPluginException {
      return null;
    }
  }
}

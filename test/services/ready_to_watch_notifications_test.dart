import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/services/ready_to_watch_notifications.dart';
import 'package:luroka/services/settings_service.dart';
import 'package:luroka/utils/notification_permission.dart';

import '../test_helpers/prefs.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('com.luroka/ready_to_watch_notifications');
  final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  test('Ready to watch opts in only with OS permission and clears alerts when disabled', () async {
    resetSharedPreferencesForTest();
    SettingsService.resetForTesting();
    await SettingsService.getInstance();
    NotificationPermission.debugReset();
    NotificationPermission.debugRequestOverride = () async {};
    addTearDown(NotificationPermission.debugReset);
    addTearDown(() => NotificationPermission.debugRequestOverride = null);
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    var allowed = false;
    final calls = <MethodCall>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      return switch (call.method) {
        'allowed' || 'show' => allowed,
        'takeOpenedNotification' => {'profile': 'profile-a', 'destination': 'favorites', 'favoriteKey': 'movie:42'},
        _ => null,
      };
    });

    expect(ReadyToWatchNotifications.enabled, isFalse);
    expect(await ReadyToWatchNotifications.toggle(), isFalse);
    expect(ReadyToWatchNotifications.enabled, isFalse);
    allowed = true;
    expect(await ReadyToWatchNotifications.toggle(), isTrue);
    expect(ReadyToWatchNotifications.enabled, isTrue);
    expect(
      await ReadyToWatchNotifications.show(profileId: 'profile-a', title: 'Ready to watch', body: 'Film is ready'),
      isTrue,
    );
    expect(calls.last.arguments, {
      'profile': 'profile-a',
      'title': 'Ready to watch',
      'body': 'Film is ready',
      'destination': 'requests',
    });
    expect(
      await ReadyToWatchNotifications.show(
        profileId: 'profile-a',
        title: 'Ready to watch',
        body: 'Favorite film',
        destination: ReadyNotificationDestination.favorites,
        favoriteKey: 'movie:42',
      ),
      isTrue,
    );
    expect(calls.last.arguments, {
      'profile': 'profile-a',
      'title': 'Ready to watch',
      'body': 'Favorite film',
      'destination': 'favorites',
      'favoriteKey': 'movie:42',
    });
    expect(await ReadyToWatchNotifications.takeOpened(), (
      profileId: 'profile-a',
      destination: ReadyNotificationDestination.favorites,
      favoriteKey: 'movie:42',
      requestKey: null,
    ));
    expect(await ReadyToWatchNotifications.toggle(), isTrue);
    expect(calls.last.method, 'clear');
    expect(ReadyToWatchNotifications.enabled, isFalse);
  });
}

import 'dart:async';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/connection/connection.dart';
import 'package:luroka/connection/connection_registry.dart';
import 'package:luroka/database/app_database.dart';
import 'package:luroka/database/download_operations.dart';
import 'package:luroka/media/ids.dart';
import 'package:luroka/media/media_backend.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/media/media_library.dart';
import 'package:luroka/media/media_server_client.dart';
import 'package:luroka/profiles/active_profile_binder.dart';
import 'package:luroka/profiles/active_profile_provider.dart';
import 'package:luroka/profiles/plex_home_service.dart';
import 'package:luroka/profiles/profile.dart';
import 'package:luroka/profiles/profile_connection.dart';
import 'package:luroka/profiles/profile_connection_registry.dart';
import 'package:luroka/profiles/profile_registry.dart';
import 'package:luroka/providers/account_preferences_controller.dart';
import 'package:luroka/providers/companion_remote_provider.dart';
import 'package:luroka/providers/download_provider.dart';
import 'package:luroka/providers/multi_server_provider.dart';
import 'package:luroka/providers/playback_state_provider.dart';
import 'package:luroka/screens/profile/profile_teardown.dart';
import 'package:luroka/screens/auth_screen.dart';
import 'package:luroka/screens/settings/source_libraries_screen.dart';
import 'package:luroka/theme/mono_theme.dart';
import 'package:luroka/services/settings_service.dart';
import 'package:luroka/services/plex_auth_service.dart';
import 'package:luroka/services/credential_vault.dart';
import 'package:luroka/services/multi_server_manager.dart';
import 'package:luroka/services/storage_service.dart';
import 'package:luroka/services/kids_profile_service.dart';
import 'package:luroka/services/kids_profile_backup_service.dart';
import 'package:luroka/services/system_shelf_service.dart';
import 'package:luroka/services/profile_appearance_service.dart';
import 'package:luroka/services/profile_settings_store.dart';
import 'package:luroka/i18n/strings.g.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../test_helpers/multi_server_fixtures.dart';
import '../../test_helpers/prefs.dart';
import '../../test_helpers/backend_client_fixtures.dart';

class _PlexHome extends PlexHomeService {
  _PlexHome({required super.connections, required super.profileConnections, required super.storage})
    : super(plexHomeUserFetcher: (_) async => const []);

  @override
  Future<void> start() async {}

  @override
  Future<void> reloadFromStorage() async {}

  @override
  Future<void> dispose() async {}
}

class _Binder implements ActiveProfileBinder {
  _Binder(this.events);
  final List<String> events;

  @override
  Future<void> rebindActive() async => events.add('rebind');

  @override
  Future<void> rebindIfActive(String profileId) async => events.add('rebind:$profileId');

  @override
  void markUserInitiatedActivation(String profileId) {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Downloads extends ChangeNotifier implements DownloadProvider {
  _Downloads(this.events);
  final List<String> events;
  int deleteFailuresRemaining = 1;

  @override
  Future<void> deleteAllDownloadsForLogout() async => events.add('delete-all-downloads');

  @override
  Future<void> deleteDownloadsForProfile(String profileId) async {
    events.add('delete-downloads:$profileId');
    if (deleteFailuresRemaining > 0) {
      deleteFailuresRemaining--;
      throw StateError('injected download deletion failure');
    }
  }

  @override
  Future<void> releaseDownloadsForProfileServers(String profileId, Set<String> serverIds) async {
    events.add('release-downloads:$profileId:${serverIds.toList()..sort()}');
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Companion extends ChangeNotifier implements CompanionRemoteProvider {
  _Companion(this.events, {this.fail = true});
  final List<String> events;
  final bool fail;

  @override
  Future<void> resetForLogout() async {
    events.add('companion-reset');
    if (fail) throw StateError('stop after first logout mutation');
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Playback extends ChangeNotifier implements PlaybackStateProvider {
  @override
  void clearShuffle() {}
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _EmbyLibraries implements MediaServerClient {
  @override
  ServerId get serverId => ServerId('srv-1');
  @override
  String get serverName => 'Emby server';
  @override
  MediaBackend get backend => MediaBackend.emby;
  @override
  Future<List<MediaLibrary>> fetchLibraries() async => [
    MediaLibrary(id: 'movies', title: 'Movies', kind: MediaKind.movie, backend: backend,
        serverId: 'srv-1', serverName: serverName),
  ];
  @override
  void close() {}
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('test/profile_teardown_shelf');
  final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  setUp(() {
    resetSharedPreferencesForTest();
    CredentialVault.resetKeyForTesting();
    KidsProfileService.instance.resetForTesting();
  });

  tearDown(() {
    messenger.setMockMethodCallHandler(channel, null);
    SystemShelfService.debugOverrideInstance(null);
    KidsProfileService.instance.resetForTesting();
    ProfileAppearanceService.instance.resetForTesting();
  });

  testWidgets('active deletion clears shelf before its first destructive mutation', (tester) async {
    final events = <String>[];
    final harness = await _pumpHarness(tester, events: events, channel: channel);
    addTearDown(harness.dispose);
    final target = harness.active.active!;

    final deletion = expectLater(deleteProfile(harness.context, target), throwsStateError);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await deletion;

    expect(events.take(2), ['clear:${target.id}', 'delete-downloads:${target.id}']);
    expect(events, contains('rebind:${target.id}'));
  });

  testWidgets('removing an Emby server unlinks only the active profile', (tester) async {
    await SettingsService.getInstance();
    final events = <String>[];
    final harness = await _pumpHarness(tester, events: events, channel: channel);
    addTearDown(harness.dispose);
    final other = Profile.local(id: 'other', displayName: 'Other', createdAt: DateTime(2026));
    await harness.profileRegistry.upsert(other);
    final connection = testEmbyConnection();
    await harness.connections.upsert(connection);
    for (final id in ['active', 'other']) {
      await harness.profileConnections.upsert(ProfileConnection(
        profileId: id, connectionId: connection.id, userIdentifier: connection.userId,
        userToken: connection.accessToken,
      ));
    }
    await harness.active.reloadFromStorage();
    harness.manager.debugRegisterClientForTesting(_EmbyLibraries());
    Navigator.of(harness.context).push(MaterialPageRoute<void>(builder: (_) => Theme(
      data: monoTheme(MonoPalette.dark),
      child: const SourceLibrariesScreen(profileId: 'active'),
    )));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Remove server'));
    await tester.pumpAndSettle();
    expect(find.text('Remove server?'), findsOneWidget);
    await tester.tap(find.text('Remove').last);
    await tester.pumpAndSettle();
    expect(await harness.profileConnections.listForProfile('active'), isEmpty);
    expect(await harness.profileConnections.listForProfile('other'), hasLength(1));
    expect(await harness.connections.get(connection.id), isNotNull);
    expect(events, contains('release-downloads:active:[srv-1]'));
    expect(tester.takeException(), isNull);
  });

  testWidgets('inactive deletion does not clear the active owner', (tester) async {
    final events = <String>[];
    final harness = await _pumpHarness(tester, events: events, channel: channel);
    addTearDown(harness.dispose);
    final inactive = Profile.local(id: 'inactive', displayName: 'Inactive', createdAt: DateTime(2026, 1, 2));
    await harness.profileRegistry.upsert(inactive);

    await expectLater(deleteProfile(harness.context, inactive), throwsStateError);

    expect(events, ['delete-downloads:inactive']);
  });

  testWidgets('removing the current profile preserves another adult and their connection', (tester) async {
    final events = <String>[];
    final harness = await _pumpHarness(tester, events: events, channel: channel);
    addTearDown(harness.dispose);
    final other = Profile.local(id: 'other', displayName: 'Other', createdAt: DateTime(2026));
    await harness.profileRegistry.upsert(other);
    final connection = testEmbyConnection();
    await harness.connections.upsert(connection);
    for (final id in ['active', 'other']) {
      await harness.profileConnections.upsert(ProfileConnection(
        profileId: id, connectionId: connection.id, userIdentifier: connection.userId,
        userToken: connection.accessToken,
      ));
    }
    await harness.active.reloadFromStorage();
    final appearance = ProfileAppearanceService.instance;
    final storage = harness.context.read<StorageService>();
    final settings = await SettingsService.getInstance();
    await settings.prepareProfileSettings(['active', 'other']);
    await appearance.choosePreset('active', ProfileAvatarPreset.panda);
    await appearance.choosePreset('other', ProfileAvatarPreset.owl);
    await appearance.markPersonalizationPending('active');
    await appearance.markSourceSelectionPending('active');
    await storage.initializeNewProfileHome('active');
    await storage.initializeNewProfileHome('other');
    await storage.markProfileUsed('active', DateTime(2026, 1, 3));
    final before = await SharedPreferencesAsync().getAll();
    (harness.context.read<DownloadProvider>() as _Downloads).deleteFailuresRemaining = 0;
    final removal = confirmAndRemoveCurrentProfile(harness.context);
    await tester.pumpAndSettle();
    expect(find.textContaining('Other profiles remain'), findsOneWidget);
    await tester.tap(find.text(t.profiles.deleteProfileButton).last);
    await tester.pumpAndSettle();
    await removal;
    expect((await harness.profileRegistry.list()).map((p) => p.id), ['other']);
    expect(await harness.profileConnections.listForProfile('other'), hasLength(1));
    expect(harness.active.activeId, 'other');
    expect(appearance.hasOverride('active'), isFalse);
    expect(appearance.presetFor('other'), ProfileAvatarPreset.owl);
    expect(appearance.personalizationPendingFor('active'), isFalse);
    expect(appearance.sourceSelectionPendingFor('active'), isFalse);
    expect(storage.getProfileLastUsed('active'), isNull);
    final persisted = await SharedPreferencesAsync().getAll();
    final activeScopedKeys = before.keys.where((key) => key.startsWith('user_active_'));
    expect(activeScopedKeys, isNotEmpty);
    expect(persisted.keys.toSet().intersection(activeScopedKeys.toSet()), isEmpty);
    expect(persisted.keys, containsAll(before.keys.where((key) => key.startsWith('user_other_'))));
    final deletedSettings = ProfileSettingsStore.keyForProfile('active');
    final remainingSettings = ProfileSettingsStore.keyForProfile('other');
    expect(before[deletedSettings], isNotNull);
    expect(persisted[deletedSettings], isNull);
    expect(persisted[remainingSettings], before[remainingSettings]);
  });

  testWidgets(
    'deleting a child removes its local policy and joins while preserving the parent login and saved backup',
    (tester) async {
      final events = <String>[];
      final harness = await _pumpHarness(tester, events: events, channel: channel);
      addTearDown(harness.dispose);
      (harness.context.read<DownloadProvider>() as _Downloads).deleteFailuresRemaining = 0;
      final child = Profile.local(id: 'child', displayName: 'Emma', createdAt: DateTime(2026));
      final connection = testEmbyConnection();
      await harness.connections.upsert(connection);
      for (final id in ['active', child.id]) {
        await harness.profileConnections.upsert(
          ProfileConnection(
            profileId: id,
            connectionId: connection.id,
            userIdentifier: connection.userId,
            userToken: connection.accessToken,
          ),
        );
      }
      await harness.profileRegistry.upsert(child);
      final kids = KidsProfileService.instance;
      await kids.setParentPin('1234');
      await kids.setChild(child.id, parentId: 'active', maxAge: 7);
      final saved = KidsProfileBackupService.snapshot(child).encode();
      await deleteProfile(harness.context, child);
      expect((await harness.profileRegistry.list()).map((profile) => profile.id), isNot(contains(child.id)));
      expect(kids.isKids(child.id), isFalse);
      expect(await harness.profileConnections.listForProfile(child.id), isEmpty);
      expect(await harness.connections.get(connection.id), isNotNull);
      expect((await harness.profileConnections.listForProfile('active')).single.userToken, connection.accessToken);
      expect(harness.active.activeId, 'active');
      expect(saved, contains('Emma'));
      expect(events, ['delete-downloads:child']);
    },
  );

  for (final (label, shared, signOut, newLink) in [
    ('sign out of an unshared Plex login', false, true, false),
    ('keep an unshared Plex login', false, false, false),
    ('skip the prompt for a shared Plex login', true, false, false),
    ('keep a Plex login shared while the prompt is open', false, true, true),
  ]) {
    testWidgets('profile deletion can $label', (tester) async {
      final harness = await _pumpHarness(tester, events: [], channel: channel);
      addTearDown(harness.dispose);
      (harness.context.read<DownloadProvider>() as _Downloads).deleteFailuresRemaining = 0;
      final target = Profile.local(id: 'target', displayName: 'Target', createdAt: DateTime(2026));
      final plex = _plexAccount();
      await harness.profileRegistry.upsert(target);
      await harness.connections.upsert(plex);
      final emby = testEmbyConnection();
      await harness.connections.upsert(emby);
      await harness.profileConnections.upsert(
        ProfileConnection(profileId: 'active', connectionId: emby.id, userIdentifier: emby.userId),
      );
      for (final id in [target.id, if (shared) 'active']) {
        await harness.profileConnections.upsert(
          ProfileConnection(profileId: id, connectionId: plex.id, userIdentifier: 'aaaaaaaaaaaaaaaa'),
        );
      }

      final removed = confirmAndDeleteProfile(
        harness.context,
        profile: target,
        title: t.profiles.deleteProfileTitle,
        message: t.profiles.deleteProfileMessage(displayName: target.displayName),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text(t.common.delete));
      await tester.pumpAndSettle();
      expect(find.text(t.profiles.signOutPlexTitle), shared ? findsNothing : findsOneWidget);
      if (!shared) {
        if (newLink) {
          await harness.profileConnections.upsert(
            ProfileConnection(profileId: 'active', connectionId: plex.id, userIdentifier: 'aaaaaaaaaaaaaaaa'),
          );
        }
        await tester.tap(find.text(signOut ? t.profiles.signOut : t.common.no));
        await tester.pumpAndSettle();
      }
      expect(await removed, isTrue);
      expect((await harness.profileRegistry.list()).map((profile) => profile.id), ['active']);
      expect(await harness.connections.get(plex.id), signOut && !newLink ? isNull : isNotNull);
      expect(await harness.connections.get(emby.id), isNotNull);
      if (shared || newLink) expect(await harness.profileConnections.get('active', plex.id), isNotNull);
    });
  }

  testWidgets(
    'Plex sign-out that deletes downloads keeps account and joins when deletion fails, then retry completes',
    (tester) async {
      final events = <String>[];
      final harness = await _pumpHarness(tester, events: events, channel: channel);
      addTearDown(harness.dispose);
      const homeUserUuid = 'aaaaaaaaaaaaaaaa';
      final account = _plexAccount();
      final virtualProfileId = plexHomeProfileId(accountConnectionId: account.id, homeUserUuid: homeUserUuid);
      await _linkAccount(harness, account, virtualProfileId: virtualProfileId, homeUserUuid: homeUserUuid);
      await harness.database.addDownloadOwner(profileId: virtualProfileId, globalKey: 'plex-machine:episode-1');
      await harness.database.insertSyncRule(
        profileId: virtualProfileId,
        serverId: ServerId('plex-machine'),
        ratingKey: 'show-1',
        globalKey: 'plex-machine:show-1',
        targetType: 'show',
        episodeCount: 1,
      );
      await harness.database.insertWatchAction(
        profileId: virtualProfileId,
        serverId: ServerId('plex-machine'),
        ratingKey: 'episode-1',
        actionType: 'watched',
      );

      Future<bool> signOutDeletingDownloads() async {
        final signOut = confirmAndSignOutPlexAccount(harness.context, accountConnectionId: account.id);
        await tester.pumpAndSettle();
        await tester.tap(find.byType(SwitchListTile));
        await tester.pump();
        await tester.tap(find.byType(FilledButton));
        await tester.pumpAndSettle();
        return signOut;
      }

      expect(await signOutDeletingDownloads(), isFalse);
      expect(await harness.connections.get(account.id), isNotNull);
      expect((await harness.profileConnections.listForConnection(account.id)).map((row) => row.profileId).toSet(), {
        'active',
        virtualProfileId,
      });
      expect(await harness.database.getSyncRules(profileId: virtualProfileId), hasLength(1));
      expect(await harness.database.getPendingSyncCount(profileId: virtualProfileId), 1);

      expect(await signOutDeletingDownloads(), isTrue);
      expect(await harness.connections.get(account.id), isNull);
      expect(await harness.profileConnections.listForConnection(account.id), isEmpty);
      expect(await harness.database.getSyncRules(profileId: virtualProfileId), isEmpty);
      expect(await harness.database.getPendingSyncCount(profileId: virtualProfileId), 0);
      expect(events.where((event) => event == 'delete-downloads:$virtualProfileId'), hasLength(2));
      expect(events, contains('release-downloads:active:[plex-machine]'));
    },
  );

  testWidgets('Plex sign-out keeps downloads by default and they return when the same account signs back in', (
    tester,
  ) async {
    final events = <String>[];
    final harness = await _pumpHarness(tester, events: events, channel: channel);
    addTearDown(harness.dispose);
    const homeUserUuid = 'aaaaaaaaaaaaaaaa';
    final account = _plexAccount();
    final virtualProfileId = plexHomeProfileId(accountConnectionId: account.id, homeUserUuid: homeUserUuid);
    await _linkAccount(harness, account, virtualProfileId: virtualProfileId, homeUserUuid: homeUserUuid);
    const homeDownload = 'plex-machine:movie-1';
    const borrowedDownload = 'plex-machine:movie-2';
    await harness.database.addDownloadOwner(profileId: virtualProfileId, globalKey: homeDownload);
    await harness.database.addDownloadOwner(profileId: 'active', globalKey: borrowedDownload);

    final signOut = confirmAndSignOutPlexAccount(harness.context, accountConnectionId: account.id);
    await tester.pumpAndSettle();
    expect(tester.widget<SwitchListTile>(find.byType(SwitchListTile)).value, isFalse);
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();

    expect(await signOut, isTrue);
    expect(await harness.connections.get(account.id), isNull);
    expect(events.where((event) => event.contains('-downloads:')), isEmpty);
    expect(await harness.database.getDownloadOwnerKeysForProfile('active'), {borrowedDownload});
    // Dormant while the account is gone, so no other profile can use it...
    expect(await harness.database.getValidDownloadOwnersForKey(homeDownload), isEmpty);

    // ...and owned again once the same Plex Home user's account returns.
    await harness.connections.upsert(account);
    expect((await harness.database.getValidDownloadOwnersForKey(homeDownload)).map((owner) => owner.profileId), [
      virtualProfileId,
    ]);
  });

  testWidgets('Plex sign-out asks about downloads a borrower holds from the account servers only', (tester) async {
    final events = <String>[];
    final harness = await _pumpHarness(tester, events: events, channel: channel);
    addTearDown(harness.dispose);
    const homeUserUuid = 'aaaaaaaaaaaaaaaa';
    final account = _plexAccount();
    final virtualProfileId = plexHomeProfileId(accountConnectionId: account.id, homeUserUuid: homeUserUuid);
    await _linkAccount(harness, account, virtualProfileId: virtualProfileId, homeUserUuid: homeUserUuid);
    await harness.database.addDownloadOwner(profileId: 'active', globalKey: 'other-machine:movie-1');

    unawaited(confirmAndSignOutPlexAccount(harness.context, accountConnectionId: account.id));
    await tester.pumpAndSettle();
    expect(find.byType(SwitchListTile), findsNothing);
    await tester.tap(find.widgetWithText(TextButton, 'Cancel'));
    await tester.pumpAndSettle();

    await harness.database.addDownloadOwner(profileId: 'active', globalKey: 'plex-machine:movie-2');
    unawaited(confirmAndSignOutPlexAccount(harness.context, accountConnectionId: account.id));
    await tester.pumpAndSettle();
    expect(find.byType(SwitchListTile), findsOneWidget);
    await tester.tap(find.widgetWithText(TextButton, 'Cancel'));
    await tester.pumpAndSettle();
    expect(await harness.connections.get(account.id), isNotNull);
  });

  testWidgets('full logout clears shelf before companion, identity, or credential teardown', (tester) async {
    final events = <String>[];
    final harness = await _pumpHarness(tester, events: events, channel: channel);
    addTearDown(harness.dispose);

    final logout = expectLater(logoutAllProfiles(harness.context), throwsStateError);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await logout;

    expect(events.take(2), ['clear:active', 'companion-reset']);
  });

  testWidgets('device logout confirmation explains every profile and download and cancellation changes nothing', (
    tester,
  ) async {
    final events = <String>[];
    final harness = await _pumpHarness(tester, events: events, channel: channel, failCompanion: false);
    addTearDown(harness.dispose);
    final confirmation = confirmAndLogoutAllProfiles(harness.context);
    await tester.pumpAndSettle();
    expect(find.text(t.messages.logoutDeviceConfirm), findsOneWidget);
    expect(t.messages.logoutDeviceConfirm, contains('Kids profiles'));
    expect(t.messages.logoutDeviceConfirm, contains('downloaded media'));
    await tester.tap(find.widgetWithText(TextButton, t.common.cancel));
    await tester.pumpAndSettle();
    expect(await confirmation, isFalse);
    expect(events, isEmpty);
    expect(await harness.profileRegistry.list(), hasLength(1));
  });

  testWidgets('full logout removes adult and Kids sessions and returns to first sign in', (tester) async {
    final events = <String>[];
    final harness = await _pumpHarness(tester, events: events, channel: channel, failCompanion: false);
    addTearDown(harness.dispose);
    final child = Profile.local(id: 'child', displayName: 'Kids', createdAt: DateTime(2026));
    final other = Profile.local(id: 'other', displayName: 'Other', createdAt: DateTime(2026));
    await harness.profileRegistry.upsert(child);
    await harness.profileRegistry.upsert(other);
    final kids = KidsProfileService.instance;
    await kids.setParentPin('1234');
    await kids.setChild(child.id, parentId: 'active', maxAge: 7);
    final connection = testEmbyConnection();
    await harness.connections.upsert(connection);
    for (final id in ['active', child.id, other.id]) {
      await harness.profileConnections.upsert(
        ProfileConnection(
          profileId: id,
          connectionId: connection.id,
          userIdentifier: connection.userId,
          userToken: connection.accessToken,
        ),
      );
    }
    await ProfileAppearanceService.instance.completeSetup();
    await ProfileAppearanceService.instance.choosePreset(child.id, ProfileAvatarPreset.cat);

    final logout = logoutAllProfiles(harness.context);
    await tester.pump();
    expect(find.text('Signing out of this device…'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 300));
    await logout;
    await tester.pumpAndSettle();

    expect(events.take(3), ['clear:active', 'companion-reset', 'delete-all-downloads']);
    expect(await harness.profileRegistry.list(), isEmpty);
    expect(await harness.profileConnections.listAll(), isEmpty);
    expect(await harness.connections.list(), isEmpty);
    expect(harness.active.activeId, isNull);
    expect(harness.active.profiles, isEmpty);
    expect(kids.hasKids, isFalse);
    expect(ProfileAppearanceService.instance.setupComplete, isFalse);
    expect(ProfileAppearanceService.instance.hasOverride(child.id), isFalse);
    expect(find.byType(AuthScreen), findsOneWidget);
  });
}

class _Harness {
  _Harness({
    required this.context,
    required this.active,
    required this.profileRegistry,
    required this.multiServer,
    required this.manager,
    required this.plexHome,
    required this.database,
    required this.connections,
    required this.profileConnections,
  });

  final BuildContext context;
  final ActiveProfileProvider active;
  final ProfileRegistry profileRegistry;
  final MultiServerProvider multiServer;
  final MultiServerManager manager;
  final PlexHomeService plexHome;
  final AppDatabase database;
  final ConnectionRegistry connections;
  final ProfileConnectionRegistry profileConnections;

  Future<void> dispose() async {
    active.dispose();
    multiServer.dispose();
    manager.dispose();
    await plexHome.dispose();
    await database.close();
  }
}

Future<_Harness> _pumpHarness(
  WidgetTester tester, {
  required List<String> events,
  required MethodChannel channel,
  bool failCompanion = true,
}) async {
  final database = AppDatabase.forTesting(NativeDatabase.memory());
  final profileRegistry = ProfileRegistry(database);
  final connections = ConnectionRegistry(database);
  final profileConnections = ProfileConnectionRegistry(database);
  final storage = await StorageService.getInstance();
  final plexHome = _PlexHome(connections: connections, profileConnections: profileConnections, storage: storage);
  final active = ActiveProfileProvider(
    registry: profileRegistry,
    plexHome: plexHome,
    connections: connections,
    profileConnections: profileConnections,
    storage: storage,
  );
  final profile = Profile.local(id: 'active', displayName: 'Active', createdAt: DateTime(2026, 1, 1));
  await profileRegistry.upsert(profile);
  await storage.setActiveProfileId(profile.id);
  await active.initialize();
  final manager = MultiServerManager();
  final multiServer = testMultiServerProvider(manager);
  final accountPreferences = AccountPreferencesController();
  addTearDown(accountPreferences.dispose);
  final shelf = SystemShelfService.forTesting(channel: channel, isSupported: () async => true);
  shelf.beginProfileSession(profile.id);
  SystemShelfService.debugOverrideInstance(shelf);
  messengerFor(channel).setMockMethodCallHandler(channel, (call) async {
    if (call.method == 'clear') {
      events.add('clear:${(call.arguments as Map)['ownerId']}');
    }
    return true;
  });

  BuildContext? captured;
  await tester.pumpWidget(
    MultiProvider(
      providers: [
        Provider<StorageService>.value(value: storage),
        Provider<AppDatabase>.value(value: database),
        Provider<ProfileRegistry>.value(value: profileRegistry),
        Provider<ConnectionRegistry>.value(value: connections),
        Provider<ProfileConnectionRegistry>.value(value: profileConnections),
        Provider<PlexHomeService>.value(value: plexHome),
        ChangeNotifierProvider<ActiveProfileProvider>.value(value: active),
        Provider<ActiveProfileBinder>.value(value: _Binder(events)),
        ChangeNotifierProvider<MultiServerProvider>.value(value: multiServer),
        ChangeNotifierProvider<DownloadProvider>.value(value: _Downloads(events)),
        ChangeNotifierProvider<CompanionRemoteProvider>.value(value: _Companion(events, fail: failCompanion)),
        ChangeNotifierProvider<AccountPreferencesController>.value(value: accountPreferences),
        ChangeNotifierProvider<PlaybackStateProvider>.value(value: _Playback()),
      ],
      child: MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) {
              captured = context;
              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    ),
  );
  await tester.pump();
  return _Harness(
    context: captured!,
    active: active,
    profileRegistry: profileRegistry,
    multiServer: multiServer,
    manager: manager,
    plexHome: plexHome,
    database: database,
    connections: connections,
    profileConnections: profileConnections,
  );
}

TestDefaultBinaryMessenger messengerFor(MethodChannel channel) =>
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

PlexAccountConnection _plexAccount() {
  return PlexAccountConnection(
    id: 'plex-account',
    accountToken: 'account-token',
    clientIdentifier: 'client-1',
    accountLabel: 'Plex',
    servers: [
      PlexServer(
        name: 'Plex Server',
        clientIdentifier: 'plex-machine',
        accessToken: 'server-token',
        connections: [
          PlexConnection(
            protocol: 'https',
            address: 'plex.example.test',
            port: 443,
            uri: 'https://plex.example.test',
            local: false,
            relay: false,
            ipv6: false,
          ),
        ],
        owned: true,
      ),
    ],
    createdAt: DateTime.fromMillisecondsSinceEpoch(1_000_000),
    lastAuthenticatedAt: DateTime.fromMillisecondsSinceEpoch(1_000_000),
  );
}

Future<void> _linkAccount(
  _Harness harness,
  PlexAccountConnection account, {
  required String virtualProfileId,
  required String homeUserUuid,
}) async {
  await harness.connections.upsert(account);
  await harness.profileConnections.upsert(
    ProfileConnection(
      profileId: virtualProfileId,
      connectionId: account.id,
      userToken: 'virtual-token',
      userIdentifier: homeUserUuid,
    ),
  );
  await harness.profileConnections.upsert(
    ProfileConnection(
      profileId: 'active',
      connectionId: account.id,
      userToken: 'borrower-token',
      userIdentifier: homeUserUuid,
    ),
  );
}

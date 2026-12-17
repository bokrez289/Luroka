import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/i18n/strings.g.dart';
import 'package:luroka/media/ids.dart';
import 'package:luroka/media/media_backend.dart';
import 'package:luroka/media/media_item.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/media/media_server_client.dart';
import 'package:luroka/media/media_version.dart';
import 'package:luroka/media/server_capabilities.dart';
import 'package:luroka/profiles/active_profile_provider.dart';
import 'package:luroka/profiles/profile.dart';
import 'package:luroka/providers/multi_server_provider.dart';
import 'package:luroka/screens/music/album_detail_screen.dart';
import 'package:luroka/services/cast_video_playback.dart';
import 'package:luroka/services/multi_server_manager.dart';
import 'package:luroka/services/music/music_playback_service.dart';
import 'package:luroka/services/playback_initialization_types.dart';
import 'package:luroka/services/settings_service.dart';
import 'package:luroka/theme/mono_theme.dart';
import 'package:luroka/widgets/music/track_row.dart';
import 'package:provider/provider.dart';

import '../../test_helpers/prefs.dart';
import '../../test_helpers/media_items.dart';
import '../../test_helpers/multi_server_fixtures.dart';
import '../../test_helpers/profile_stack.dart';
import '../../test_helpers/stub_music_playback_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    resetSharedPreferencesForTest();
    SettingsService.resetForTesting();
    LocaleSettings.setLocaleSync(AppLocale.en);
  });

  testWidgets('renders header and track rows with disc headers for a multi-disc album', (tester) async {
    final harness = await _createHarness(_multiDiscTracks());

    await tester.pumpWidget(harness.wrap(const AlbumDetailScreen(album: _album)));
    await tester.pumpAndSettle();

    expect(find.text('Test Album'), findsWidgets);
    expect(find.text('Test Artist'), findsOneWidget);
    expect(find.textContaining('2001'), findsOneWidget);
    expect(find.textContaining(t.music.trackCount(n: 3)), findsOneWidget);

    // Track rows, grouped under per-disc headers.
    expect(find.byType(TrackRow), findsNWidgets(3));
    expect(find.text(t.music.discNumber(n: 1)), findsOneWidget);
    expect(find.text(t.music.discNumber(n: 2)), findsOneWidget);
    expect(find.text('Track One'), findsOneWidget);
    expect(find.text('Track Two'), findsOneWidget);
    expect(find.text('Track Three'), findsOneWidget);

    expect(find.text('1'), findsNWidgets(2));
  });

  testWidgets('album Cast opens the receiver picker before starting the album from track one', (tester) async {
    final tracks = _multiDiscTracks();
    final harness = await _createHarness(tracks);
    final profiles = await ProfileStack.create();
    addTearDown(profiles.dispose);
    final profile = Profile.local(id: 'album-cast', displayName: 'Album Cast', createdAt: DateTime(2026));
    await profiles.profiles.upsert(profile);
    await profiles.storage.setActiveProfileId(profile.id);
    await profiles.active.initialize();
    await tester.pumpWidget(harness.wrap(const AlbumDetailScreen(album: _album), profile: profiles.active));
    await tester.pumpAndSettle();

    final button = find.byKey(const ValueKey('album_cast'));
    if (!const bool.fromEnvironment('LUROKA_CAST_DEV')) {
      expect(button, findsNothing);
      return;
    }
    expect(tester.getCenter(button).dx, greaterThan(tester.getCenter(find.text('Test Album').first).dx));

    const channel = MethodChannel('com.luroka/device');
    final messenger = tester.binding.defaultBinaryMessenger;
    final calls = <MethodCall>[];
    var connected = false;
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      return switch (call.method) {
        'pickCastReceiver' => {'connected': connected},
        'getCastWifiAddress' => '127.0.0.1',
        'openCastPlayback' => {'played': true, 'positionMs': 1000},
        _ => null,
      };
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

    await tester.tap(button);
    await tester.pumpAndSettle();
    expect(calls.map((call) => call.method), ['pickCastReceiver']);
    expect(harness.client.playbackRequests, isEmpty);
    expect(find.byType(AlbumDetailScreen), findsOneWidget);

    connected = true;
    final context = tester.element(button);
    final music = context.read<MusicPlaybackService>();
    await tester.runAsync(() => CastVideoPlayback.startMusic(context, music, tracks: tracks));
    expect(calls.map((call) => call.method), [
      'pickCastReceiver',
      'pickCastReceiver',
      'getCastWifiAddress',
      'openCastPlayback',
    ]);
    expect(harness.client.playbackRequests.single.metadata.id, tracks.first.id);
    expect(calls.last.arguments, containsPair('positionMs', 0));
    expect(calls.last.arguments, containsPair('title', tracks.first.displayTitle));
    expect(calls.last.arguments['upcoming'].map((track) => track['title']), ['Track Two', 'Track Three']);
    expect(music.queueSessionRevision, 0);
    expect(music.currentTrack, isNull);
  });
}

const _album = MediaItem.plex(
  id: 'album_1',
  kind: MediaKind.album,
  title: 'Test Album',
  parentId: 'artist_1',
  parentTitle: 'Test Artist',
  year: 2001,
  serverId: 'server_1',
  serverName: 'Server',
);

List<MediaItem> _multiDiscTracks() {
  MediaItem track({required String id, required String title, required int disc, required int number}) {
    return testMediaItem(
      id: id,
      backend: MediaBackend.plex,
      kind: MediaKind.track,
      title: title,
      parentId: 'album_1',
      parentTitle: 'Test Album',
      grandparentId: 'artist_1',
      grandparentTitle: 'Test Artist',
      parentIndex: disc,
      index: number,
      durationMs: 200000,
      serverId: 'server_1',
      serverName: 'Server',
    );
  }

  return [
    track(id: 'track_1', title: 'Track One', disc: 1, number: 1),
    track(id: 'track_2', title: 'Track Two', disc: 1, number: 2),
    track(id: 'track_3', title: 'Track Three', disc: 2, number: 1),
  ];
}

Future<_AlbumHarness> _createHarness(List<MediaItem> tracks) async {
  await SettingsService.getInstance();

  final client = _FakeMusicClient(tracks);
  final manager = MultiServerManager()..debugRegisterClientForTesting(client);
  final multiServerProvider = testMultiServerProvider(manager);

  addTearDown(multiServerProvider.dispose);

  return _AlbumHarness(client: client, multiServerProvider: multiServerProvider);
}

class _AlbumHarness {
  final _FakeMusicClient client;
  final MultiServerProvider multiServerProvider;

  const _AlbumHarness({required this.client, required this.multiServerProvider});

  Widget wrap(Widget child, {ActiveProfileProvider? profile}) {
    return TranslationProvider(
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider<MultiServerProvider>.value(value: multiServerProvider),
          ChangeNotifierProvider<MusicPlaybackService>(create: (_) => StubMusicPlaybackService()),
          if (profile != null) ChangeNotifierProvider<ActiveProfileProvider>.value(value: profile),
        ],
        child: MaterialApp(
          theme: monoTheme(MonoPalette.dark),
          home: SizedBox(width: 1280, height: 720, child: child),
        ),
      ),
    );
  }
}

class _FakeMusicClient implements MediaServerClient {
  final List<MediaItem> tracks;
  final List<String> fetchedAlbumIds = [];
  final List<PlaybackInitializationOptions> playbackRequests = [];

  _FakeMusicClient(this.tracks);

  @override
  ServerId get serverId => ServerId('server_1');

  @override
  String? get serverName => 'Server';

  @override
  MediaBackend get backend => MediaBackend.plex;

  @override
  ServerCapabilities get capabilities => ServerCapabilities.plex;

  @override
  Future<List<MediaItem>> fetchAlbumTracks(String albumId) async {
    fetchedAlbumIds.add(albumId);
    return tracks;
  }

  @override
  Map<String, String> get streamHeaders => const {};

  @override
  Future<PlaybackInitializationResult> getPlaybackInitialization(PlaybackInitializationOptions options) async {
    playbackRequests.add(options);
    return PlaybackInitializationResult(
      availableVersions: [MediaVersion(id: 'version', container: 'mp3')],
      videoUrl: 'https://example.test/track.mp3',
    );
  }

  @override
  String thumbnailUrl(String? path, {int? width, int? height, bool cover = true}) => '';

  @override
  void close() {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

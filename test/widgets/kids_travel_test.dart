import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/media/media_item.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/media/media_part.dart';
import 'package:luroka/media/media_version.dart';
import 'package:luroka/media/media_server_client.dart';
import 'package:luroka/utils/download_version_utils.dart';
import 'package:luroka/models/download_models.dart';
import 'package:luroka/providers/download_provider.dart';
import 'package:luroka/screens/profile/parent_access.dart';
import 'package:luroka/services/kids_profile_service.dart';
import 'package:luroka/utils/platform_detector.dart';
import 'package:luroka/widgets/kids/kids_travel.dart';
import 'package:provider/provider.dart';
import '../test_helpers/download_fixtures.dart';
import '../test_helpers/prefs.dart';

class _TravelClient extends Fake implements MediaServerClient {
  _TravelClient(this.item);
  final MediaItem item;
  @override
  Future<MediaItem?> fetchItem(String id) async => item.copyWith(id: id, durationMs: 60000, mediaVersions: null);
}

class _TravelDownloads extends NoSyncRulesDownloadProvider {
  final queued = <String>[];
  @override
  int get profileGeneration => 1;
  @override
  Future<int> queueDownload(
    MediaItem metadata,
    MediaServerClient client, {
    DownloadVersionConfig? versionConfig,
    DownloadFilter filter = DownloadFilter.all,
    int? maxCount,
    bool includeSpecials = true,
  }) async {
    queued.add(metadata.globalKey);
    return 1;
  }

  @override
  Map<String, DownloadProgress> get downloads => {};
  @override
  DownloadProgress? getProgress(String key) => null;
}

void main() {
  final kids = KidsProfileService.instance;
  final movie = MediaItem.plex(
    id: '1',
    serverId: 's',
    title: 'Travel movie',
    kind: MediaKind.movie,
    contentRating: 'G',
    durationMs: 3600000,
    mediaVersions: const [
      MediaVersion(
        id: 'a',
        height: 1080,
        parts: [MediaPart(id: 'a', sizeBytes: 1900000000)],
      ),
      MediaVersion(
        id: 'b',
        height: 720,
        parts: [MediaPart(id: 'b', sizeBytes: 400000000)],
      ),
    ],
  );
  setUp(() async {
    resetSharedPreferencesForTest();
    kids.resetForTesting();
    await kids.initialize();
    await kids.setParentPin('1234');
    await kids.setChild('child', parentId: 'adult', maxAge: 7, updateTimeLimits: true, storageGiB: 1);
    kids.selectProfile('child');
  });
  tearDown(() {
    TvDetectionService.debugSetAppleTVOverride(null);
    kids.resetForTesting();
  });
  test('quality chooses an existing version with its actual size', () {
    expect(travelVersion(movie, 'Smallest'), (index: 1, bytes: 400000000, estimate: false));
    expect(travelVersion(movie, 'Best').index, 0);
  });
  for (final size in [const Size(320, 700), const Size(1024, 768), const Size(960, 540)]) {
    testWidgets('Travel keypad, selection, and allowance at $size', (tester) async {
      TvDetectionService.debugSetAppleTVOverride(size.aspectRatio > 1.5);
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final downloads = _TravelDownloads();
      addTearDown(downloads.dispose);
      await tester.pumpWidget(
        ChangeNotifierProvider<DownloadProvider>.value(
          value: downloads,
          child: MaterialApp(
            home: Builder(
              builder: (context) => Scaffold(
                body: FilledButton(
                  onPressed: () async {
                    if (await requestParentPin(context) != null && context.mounted)
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (_) => KidsTravel(
                            items: [
                              movie,
                              movie.copyWith(id: '2', title: 'Forbidden', contentRating: 'R'),
                              movie.copyWith(id: '3', title: 'Short', mediaVersions: null, durationMs: 60000),
                            ],
                            changes: kids,
                            owner: 'child',
                            active: () => true,
                            resolve: (_) => _TravelClient(movie),
                          ),
                        ),
                      );
                  },
                  child: const Text('Travel'),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Travel'));
      await tester.pumpAndSettle();
      expect(find.byType(TextField), findsNothing);
      if (size.width == 960) {
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await tester.pumpAndSettle();
        expect(find.text('1'), findsNothing);
        await tester.tap(find.text('Travel'));
        await tester.pumpAndSettle();
      }
      for (final n in ['1', '2', '3', '4']) {
        await tester.tap(find.text(n));
        await tester.pumpAndSettle();
      }
      expect(find.text('Forbidden'), findsNothing);
      expect(find.text('Travel movie'), findsOneWidget);
      await tester.tap(find.text('Pack for my trip'));
      await tester.pumpAndSettle();
      expect(find.text('Download selected (1)'), findsOneWidget);
      expect(find.text('Short'), findsOneWidget);
      expect(find.text('Travel movie'), findsNothing);
      await tester.tap(find.text('Download selected (1)'));
      await tester.pumpAndSettle();
      expect(downloads.queued, ['s:3']);
      if (size.width == 960) {
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await tester.pumpAndSettle();
        expect(find.byType(KidsTravel), findsNothing);
      }
      expect(tester.takeException(), isNull);
    });
  }
}

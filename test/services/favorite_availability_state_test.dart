import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/services/catalog/favorite_availability_state.dart';
import 'package:luroka/services/storage_service.dart';

import '../test_helpers/prefs.dart';

void main() {
  setUp(resetSharedPreferencesForTest);
  test('available title alerts once even across incomplete or offline checks', () {
    var state = const FavoriteAvailabilityState();
    var result = observeFavoriteAvailability(previous: state, found: true, lookupComplete: false);
    expect(result.newlyAvailable, isTrue);
    state = result.state;
    result = observeFavoriteAvailability(previous: state, found: false, lookupComplete: false);
    expect(result.state.available, isTrue);
    result = observeFavoriteAvailability(previous: result.state, found: true, lookupComplete: true);
    expect(result.newlyAvailable, isFalse);
    expect(FavoriteAvailabilityState.fromJson(result.state.toJson()).available, isTrue);
  });

  test('first episode observation establishes a baseline and later additions alert once', () {
    var result = observeFavoriteAvailability(
      previous: const FavoriteAvailabilityState(),
      found: true,
      lookupComplete: true,
      completeEpisodes: {'s1e1'},
    );
    expect(result.newEpisodes, isEmpty);
    result = observeFavoriteAvailability(
      previous: result.state,
      found: true,
      lookupComplete: true,
      completeEpisodes: {'s1e1', 's1e2'},
    );
    expect(result.newEpisodes, {'s1e2'});
    expect(result.state.pendingEpisodes, 1);
    expect(result.state.acknowledge(result.state.revision - 1).pendingEpisodes, 1);
    expect(result.state.acknowledge(result.state.revision).pendingEpisodes, 0);
    result = observeFavoriteAvailability(
      previous: result.state,
      found: true,
      lookupComplete: false,
      completeEpisodes: null,
    );
    result = observeFavoriteAvailability(
      previous: result.state,
      found: true,
      lookupComplete: true,
      completeEpisodes: {'s1e2'},
    );
    expect(result.newEpisodes, isEmpty);
  });

  test('invalid persisted snapshots are rejected', () {
    expect(
      () => FavoriteAvailabilityState.fromJson({
        'available': true,
        'episodeBaseline': true,
        'episodes': [1],
      }),
      throwsFormatException,
    );
  });

  test('snapshots are profile scoped and a stale session cannot write them', () async {
    final storage = await StorageService.getInstance();
    const state = FavoriteAvailabilityState(available: true, episodeBaseline: true, episodes: {'s1e1'});
    await storage.saveFavoriteAvailability('a', {'movie': state}, isCurrent: () => true);
    expect(storage.getFavoriteAvailability('a')['movie']?.episodes, {'s1e1'});
    expect(storage.getFavoriteAvailability('b'), isEmpty);
    await storage.saveFavoriteAvailability('b', {'movie': state}, isCurrent: () => false);
    expect(storage.getFavoriteAvailability('b'), isEmpty);
    await storage.clearUserScopedPreferencesForProfile('a');
    expect(storage.getFavoriteAvailability('a'), isEmpty);
  });

  test('damaged snapshots are not silently overwritten', () async {
    final storage = await StorageService.getInstance();
    const key = 'user_a_catalog_availability_v1';
    await storage.prefs.setString(key, '{"movie":false}');
    await expectLater(storage.saveFavoriteAvailability('a', {}, isCurrent: () => true), throwsFormatException);
    expect(storage.prefs.getString(key), '{"movie":false}');
  });
}

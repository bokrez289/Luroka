import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/media/home_layout.dart';
import 'package:luroka/media/media_hub.dart';
import 'package:luroka/media/media_item.dart';
import 'package:luroka/media/media_kind.dart';

void main() {
  const first = MediaHub(
    id: 'recentlyadded',
    title: 'Movies',
    type: 'movie',
    serverId: 'a',
    items: [
      MediaItem.plex(id: '1', serverId: 'a', kind: MediaKind.movie, title: 'One', addedAt: 1, genres: ['Drama']),
      MediaItem.plex(id: '2', serverId: 'a', kind: MediaKind.movie, title: 'Two', addedAt: 4, viewCount: 1),
    ],
  );
  const second = MediaHub(
    id: 'recentlyadded',
    title: 'Movies',
    type: 'movie',
    serverId: 'b',
    items: [MediaItem.plex(id: '1', serverId: 'b', kind: MediaKind.movie, title: 'Three', addedAt: 3)],
  );

  test('a combined recent shelf keeps distinct copies, excludes watched items and drops unavailable sources', () {
    final layout = HomeLayout.fromJson(
      HomeLayout(
        hidden: [homeRowKey(second)],
        options: {
          homeRowKey(first): HomeRowOptions(
            sources: [homeRowKey(second)],
            unwatched: true,
            style: HomeCardStyle.landscape,
          ),
        },
      ).toJson(),
    );
    expect(layout.presented([first, second]).single.items.map((i) => i.title), ['Three', 'One']);
    expect(layout.presented([first]).single.items.single.title, 'One');
    expect(layout.optionsFor(second).style, HomeCardStyle.inherit);
    expect(layout.optionsFor(first).style, HomeCardStyle.landscape);
  });

  test('mixes are opt-in and cannot retain media when the source disappears', () {
    final layout = HomeLayout();
    expect(layout.mixes([first], []), isEmpty);
    final genre = layout.mixes([first], [], choices: true).firstWhere((row) => row.title == 'Drama');
    final saved = layout.copyWith(shown: [homeRowKey(genre)]);
    expect(saved.mixes([first], []).single.items.single.title, 'One');
    expect(saved.mixes([second], []), isEmpty);
  });

  test('seven day window includes today through day six, never undated items', () {
    const row = MediaHub(
      id: homeUpcomingEpisodesId,
      title: 'Upcoming',
      type: 'episode',
      items: [
        MediaItem.plex(id: '1', kind: MediaKind.episode, originallyAvailableAt: '2026-12-25'),
        MediaItem.plex(id: '2', kind: MediaKind.episode, originallyAvailableAt: '2026-12-26'),
        MediaItem.plex(id: '3', kind: MediaKind.episode),
      ],
    );
    final layout = HomeLayout(options: {homeRowKey(row): const HomeRowOptions(days: 7)});
    expect(layout.presented([row], now: DateTime(2026, 12, 19)).single.items.single.id, '1');
  });
}

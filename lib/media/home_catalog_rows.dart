import '../providers/explore_provider.dart';
import '../services/catalog/catalog_source.dart';
import '../services/catalog/discovery_shelves.dart';
import '../services/catalog/mdblist_catalog_source.dart';
import '../services/catalog/wikidata_awards_service.dart';
import '../utils/app_logger.dart';
import 'home_layout.dart';
import 'media_hub.dart';

/// Public Discover shelves have identities independent of the current source.
List<MediaHub> homeCatalogChoices(CatalogSource? source) => [
  if (source != null) ...[
    for (final row in source.supportedRows)
      if (validDiscoveryShelfIds.contains(row.name))
        MediaHub(id: 'home.catalog:${row.name}', title: ExploreProvider.rowTitle(row), type: 'mixed', items: const []),
    for (final shelf in discoveryShelves)
      MediaHub(id: 'home.catalog:${shelf.id}', title: shelf.title, type: 'mixed', items: const []),
  ],
];

Future<List<MediaHub>> loadHomeCatalogRows(
  CatalogSource? source,
  HomeLayout layout, {
  MdblistCatalogSource? mdblist,
  bool Function()? current,
}) async => [
  for (final rows in await Future.wait([
    if (source != null) _loadPublicHomeRows(source, layout, current),
    if (mdblist != null) _loadMdblistHomeRows(mdblist, layout, current),
  ]))
    ...rows,
];

Future<List<MediaHub>> _loadPublicHomeRows(CatalogSource source, HomeLayout layout, bool Function()? current) async {
  final choices = homeCatalogChoices(source).where((row) => !layout.isHidden(row)).toList();
  final awards = WikidataAwardsService();
  try {
    final results = <String, MediaHub>{};
    var next = 0;
    Future<void> worker() async {
      while (next < choices.length && (current?.call() ?? true)) {
        final choice = choices[next++];
        try {
          final id = choice.id.substring('home.catalog:'.length);
          final row = source.supportedRows.where((row) => row.name == id).firstOrNull;
          final page = row != null
              ? await source.fetchRow(row, limit: ExploreProvider.rowLimit)
              : (await loadDiscoveryShelf(
                  discoveryShelves.firstWhere((shelf) => shelf.id == id),
                  source.id,
                  awards,
                )).page;
          results[choice.id] = choice.copyWith(items: [for (final item in page.items) item.toMediaItem()]);
        } catch (error) {
          appLogger.w('Home catalog shelf ${choice.id} failed', error: error);
        }
      }
    }

    await Future.wait(List.generate(choices.length.clamp(0, 3), (_) => worker()));
    return [
      for (final choice in choices)
        if (results[choice.id] case final row?)
          if (row.items.isNotEmpty) row,
    ];
  } finally {
    awards.dispose();
  }
}

List<MediaHub> homeMdblistChoices(HomeLayout layout) => [
  for (final shelf in layout.mdblistShelves)
    if (shelf.home)
      MediaHub(id: shelf.homeRowId, title: MdblistCatalogSource.shelfTitle(shelf), type: 'mixed', items: const []),
];

Future<List<MediaHub>> _loadMdblistHomeRows(
  MdblistCatalogSource source,
  HomeLayout layout,
  bool Function()? current,
) async {
  final visible = homeMdblistChoices(layout).where((hub) => !layout.isHidden(hub)).map((hub) => hub.id).toSet();
  final hubs = await source.fetchListShelves(
    layout.mdblistShelves.where((shelf) => visible.contains(shelf.homeRowId)).toList(),
    limit: ExploreProvider.rowLimit,
    current: current,
  );
  return [
    for (final hub in hubs)
      if (hub.page.items.isNotEmpty)
        MediaHub(
          id: 'home.mdblist:${hub.id}',
          title: hub.title,
          type: 'mixed',
          items: [for (final item in hub.page.items) item.toMediaItem()],
          more: hub.page.hasMore,
        ),
  ];
}

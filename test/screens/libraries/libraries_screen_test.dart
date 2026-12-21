import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/rendering.dart';

import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:luroka/exceptions/media_server_exceptions.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/widgets/touch_spotlight.dart';
import 'package:luroka/focus/input_mode_tracker.dart';
import 'package:luroka/i18n/strings.g.dart';
import 'package:luroka/media/ids.dart';
import 'package:luroka/media/library_filter_result.dart';
import 'package:luroka/media/library_query.dart';
import 'package:luroka/screens/libraries/kids_catalog_screen.dart';
import 'package:luroka/media/media_backend.dart';
import 'package:luroka/media/media_hub.dart';
import 'package:luroka/media/media_item.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/media/media_filter.dart';
import 'package:luroka/media/media_rating.dart';
import 'package:luroka/media/media_playlist.dart';
import 'package:luroka/models/catalog/catalog_item.dart';
import 'package:luroka/providers/catalog_sources_provider.dart';
import 'package:luroka/screens/libraries/tv_library_posters.dart';
import 'package:luroka/screens/libraries/alpha_jump_bar.dart';
import 'package:luroka/widgets/library_focused_info.dart';
import 'package:luroka/media/media_library.dart';
import 'package:luroka/media/media_server_client.dart';
import 'package:luroka/media/media_sort.dart';
import 'package:luroka/media/server_capabilities.dart';
import 'package:luroka/navigation/main_screen_scope.dart';
import 'package:luroka/mixins/refreshable.dart';
import 'package:luroka/mixins/tab_visibility_aware.dart';
import 'package:luroka/providers/discover_provider.dart';
import 'package:luroka/providers/download_provider.dart';
import 'package:luroka/providers/hidden_libraries_provider.dart';
import 'package:luroka/providers/libraries_provider.dart';
import 'package:luroka/providers/multi_server_provider.dart';
import 'package:luroka/screens/libraries/libraries_screen.dart';
import 'package:luroka/screens/collection_detail_screen.dart';
import 'package:luroka/screens/libraries/tabs/library_browse_tab.dart';
import 'package:luroka/screens/libraries/tabs/library_recommended_tab.dart';
import 'package:luroka/widgets/library_overview_preview.dart';
import 'package:luroka/widgets/media_card.dart';
import 'package:luroka/widgets/focusable_tab_chip.dart';
import 'package:luroka/widgets/focusable_media_card.dart';
import 'package:luroka/screens/libraries/tabs/base_library_tab.dart';
import 'package:luroka/services/multi_server_manager.dart';
import 'package:luroka/services/library_events/library_event_service.dart';
import 'package:luroka/services/settings_service.dart';
import 'package:luroka/services/kids_profile_service.dart';
import 'package:luroka/services/storage_service.dart';
import 'package:luroka/theme/mono_theme.dart';
import 'package:luroka/utils/media_server_http_client.dart';
import 'package:luroka/utils/library_content_notifier.dart';
import 'package:luroka/media/library_change_event.dart';
import 'package:luroka/widgets/hub_section.dart';
import 'package:luroka/widgets/tv_browse_rail.dart';
import 'package:luroka/widgets/overlay_sheet.dart';
import 'package:luroka/widgets/tv_edge_menu.dart';
import 'package:luroka/utils/platform_detector.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:shared_preferences_platform_interface/types.dart';

import '../../test_helpers/cinema_preview.dart';
import '../../test_helpers/download_fixtures.dart';
import '../../test_helpers/library_tab_scaffold.dart';
import '../../test_helpers/media_items.dart';
import '../../test_helpers/multi_server_fixtures.dart';
import '../../test_helpers/prefs.dart';

const _libraryA = MediaLibrary(
  id: 'movies',
  backend: MediaBackend.plex,
  title: 'Library A',
  kind: MediaKind.movie,
  serverId: 'server',
);
const _libraryB = MediaLibrary(
  id: 'shows',
  backend: MediaBackend.plex,
  title: 'Library B',
  kind: MediaKind.show,
  serverId: 'server',
);
// Shared libraries show only Browse and Playlists, so switching to one
// rebuilds the tab set.
const _sharedLibrary = MediaLibrary(
  id: 'shared',
  backend: MediaBackend.plex,
  title: 'Shared',
  kind: MediaKind.movie,
  isShared: true,
  serverId: 'server',
);
// Mirrors the library_browse_tab_test harness: a Jellyfin music library whose
// server has a live fake client, so the browse tab loads real (fake) pages.
const _musicLibrary = MediaLibrary(
  id: 'music',
  backend: MediaBackend.jellyfin,
  title: 'Music',
  kind: MediaKind.artist,
  serverId: 'server-c',
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    resetSharedPreferencesForTest();
    TvDetectionService.debugSetAppleTVOverride(false);
  });

  tearDown(() => TvDetectionService.debugSetAppleTVOverride(null));

  testWidgets('touch library filters by letter, clears on rotation and opens the genre selector', (tester) async {
    await cinemaFonts(tester);
    const movies = MediaLibrary(
      id: 'movies',
      backend: MediaBackend.jellyfin,
      title: 'Movies',
      kind: MediaKind.movie,
      serverId: 'server-c',
    );
    final client = _ManyPagedClient(movies: true);
    final harness = await _Harness.create(
      _GatedPreferences({'selected_library_key': movies.globalKey}),
      clients: [client],
      libraryOrder: const [movies],
    );
    addTearDown(harness.dispose);
    await harness.pump(tester, settle: false);
    tester.view.physicalSize = const Size(390, 844);
    await pumpRequestFrames(tester);
    await tester.pumpAndSettle();
    final alphabet = find.byType(AlphaJumpBar);
    expect(tester.widget<AlphaJumpBar>(alphabet).horizontal, isFalse);
    await captureCinema(tester, 'full-library-phone');
    final card = find.byType(FocusableMediaCard).first;
    expect(tester.widget<FocusableMediaCard>(card).showPosterDetails, isTrue);
    await tester.tap(find.byTooltip(t.libraries.libraryOptions));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('touch-poster-details')));
    await tester.pumpAndSettle();
    expect(tester.widget<FocusableMediaCard>(card).showPosterDetails, isFalse);
    await tester.tap(find.byKey(const ValueKey('touch-poster-details')));
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(tester.widget<FocusableMediaCard>(card).showPosterDetails, isTrue);
    await tester.tap(find.descendant(of: alphabet, matching: find.text('M')));
    await tester.pumpAndSettle();
    expect(client.prefix, 'M');
    tester.view.physicalSize = const Size(1024, 768);
    await tester.pumpAndSettle();
    expect(tester.widget<AlphaJumpBar>(alphabet).horizontal, isTrue);
    await tester.tap(find.descendant(of: alphabet, matching: find.text(t.libraries.all)));
    await tester.pumpAndSettle();
    expect(client.prefix, isNull);
    await captureCinema(tester, 'full-library-tablet');
    final genres = find.text(t.tonight.genres);
    await tester.ensureVisible(genres);
    await tester.pumpAndSettle();
    await tester.tap(genres);
    await tester.pumpAndSettle();
    expect(find.text('Thriller'), findsOneWidget);
  });

  testWidgets('cinema TV library: two rows, adjustable fields, alphabet, Back and Home', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    PlatformDetector.debugSetIsDesktopOSOverride(false);
    addTearDown(() => PlatformDetector.debugSetIsDesktopOSOverride(null));
    const movies = MediaLibrary(
      id: 'movies',
      backend: MediaBackend.jellyfin,
      title: 'Movies',
      kind: MediaKind.movie,
      serverId: 'server-c',
    );
    final client = _ManyPagedClient(movies: true);
    final harness = await _Harness.create(
      _GatedPreferences({'selected_library_key': movies.globalKey}),
      clients: [client],
      libraryOrder: const [movies],
    );
    addTearDown(harness.dispose);
    final settings = SettingsService.instance;
    await settings.write(SettingsService.posterDetails, false);
    await settings.write(SettingsService.tvBrowseDetails, true);
    expect(settings.read(SettingsService.posterDetails), isFalse);
    var homes = 0;
    final preview = Platform.environment['CINEMA_PREVIEW'];
    if (preview != null) {
      await tester.runAsync(() async {
        await (FontLoader('Inter')
              ..addFont(rootBundle.load('assets/fonts/Inter-Regular.ttf'))
              ..addFont(rootBundle.load('assets/fonts/Inter-Bold.ttf')))
            .load();
        await (FontLoader(
          'packages/material_symbols_icons/MaterialSymbolsRounded',
        )..addFont(rootBundle.load('packages/material_symbols_icons/lib/fonts/MaterialSymbolsRounded.ttf'))).load();
        await (FontLoader('MaterialIcons')..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'))).load();
      });
    }
    final boundary = GlobalKey();
    final visible = ValueNotifier(true);
    addTearDown(visible.dispose);
    final libraryKey = GlobalKey<LibrariesScreenState>();
    final scores = _BrowseScores();
    addTearDown(scores.dispose);
    Future<void> capture(String label) async {
      if (preview == null) return;
      final render = tester.renderObject<RenderRepaintBoundary>(find.byKey(boundary));
      await tester.runAsync(() async {
        final image = await render.toImage();
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        await File('$preview-$label.png').writeAsBytes(bytes!.buffer.asUint8List());
        image.dispose();
      });
    }

    await harness.pump(
      tester,
      boundary: boundary,
      child: ChangeNotifierProvider<CatalogSourcesProvider>.value(
        value: scores,
        child: ValueListenableBuilder<bool>(
          valueListenable: visible,
          child: LibrariesScreen(key: libraryKey, onHome: () => homes++, utilities: const SizedBox(width: 120)),
          builder: (_, active, child) => ExcludeFocus(
            excluding: !active,
            child: TickerMode(enabled: active, child: child!),
          ),
        ),
      ),
    );
    tester.view.physicalSize = const Size(960, 540);
    await tester.pumpAndSettle();
    final cards = find.byType(FocusableMediaCard);
    final alphabet = find.byType(AlphaJumpBar);
    final first = tester.widget<FocusableMediaCard>(cards.first);
    first.focusNode!.requestFocus();
    await tester.pumpAndSettle();
    await capture('grid');
    expect(tester.getTopLeft(cards.at(6)).dx, closeTo(tester.getTopLeft(cards.first).dx, 1));
    expect(tester.getBottomLeft(cards.at(11)).dy, lessThan(tester.getTopLeft(alphabet).dy));
    expect(tester.widget<AlphaJumpBar>(alphabet).horizontal, isTrue);
    expect(find.text('8.4'), findsWidgets);
    expect(find.text('7.6'), findsOneWidget);
    expect(find.text('6.9'), findsOneWidget);
    scores.ready.complete();
    await tester.pump(const Duration(milliseconds: 650));
    await tester.pump();
    expect(scores.ids, ['tt1234567']);
    expect(find.text('8.1'), findsOneWidget);
    expect(first.focusNode!.hasPrimaryFocus, isTrue);
    expect(find.byIcon(Icons.star_rounded), findsNothing);
    expect(find.text('6.9'), findsNothing);
    expect(find.byKey(const ValueKey('tv-library-library')), findsNothing);
    expect(find.text(t.libraries.all), findsOneWidget);
    expect(find.textContaining('2025'), findsWidgets);
    final firstTop = tester.getTopLeft(cards.first).dy;
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(cards.first).dy, closeTo(firstTop, .5));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'browse_grid_item_12');
    final secondRow = find.byWidgetPredicate((w) => w is FocusableMediaCard && (w.item as MediaItem).id == 'movie-6');
    expect(tester.getTopLeft(secondRow).dy, closeTo(firstTop, 1));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'tab_chip_browse');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    expect(tester.binding.hasScheduledFrame || first.focusNode!.hasFocus, isTrue);
    await tester.pumpAndSettle();
    expect(first.focusNode!.hasPrimaryFocus, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'tab_chip_browse');
    expect(homes, 0);
    for (var i = 0; i < 6; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
    }
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'library_posters');
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    await capture('options');
    expect(find.byType(TvLibraryPosterOptions), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(settings.read(SettingsService.tvBrowseDetails), isFalse);
    expect(find.byType(TvLibraryCaption), findsNothing);
    expect(find.text('Z'), findsOneWidget);
    expect(tester.getBottomLeft(cards.at(11)).dy, lessThan(tester.getTopLeft(find.byType(FocusedMediaInfo)).dy));
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(settings.read(SettingsService.tvBrowseDetails), isTrue);
    expect(settings.read(SettingsService.posterDetails), isFalse);
    await tester.tap(find.text(t.libraries.filterCategories.year));
    await tester.pumpAndSettle();
    expect(settings.read(SettingsService.libraryPosterYear), isFalse);
    expect(find.textContaining('2025'), findsNothing);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.byType(TvLibraryPosterOptions), findsNothing);
    expect(homes, 0);
    await tester.tap(find.byKey(const ValueKey('tv-library-filters')));
    await tester.pumpAndSettle();
    await capture('filters');
    expect(tester.getSize(find.text('Unwatched')).height, lessThan(28));
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.tonight.genres));
    await tester.pumpAndSettle();
    expect(find.text('Thriller'), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    if (OverlaySheetController.openSheetCount.value > 0) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
    }
    expect(homes, 0);
    await settings.write(SettingsService.libraryPosterYear, true);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    for (final (size, density, scale) in [
      (const Size(800, 450), 1, 1.6),
      (const Size(960, 540), 2, 1.3),
      (const Size(1280, 720), 4, 1.0),
      (const Size(1440, 810), 5, 1.0),
    ]) {
      tester.view.physicalSize = size;
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      await settings.write(SettingsService.libraryDensity, density);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await capture('size$density');
    }
    await settings.write(SettingsService.tvBrowseDetails, false);
    await tester.pumpAndSettle();
    expect(find.byType(TvLibraryCaption), findsNothing);
    expect(find.byType(FocusedMediaInfo), findsOneWidget);
    expect(find.text('Z'), findsOneWidget);
    expect(find.text(t.libraries.all), findsOneWidget);
    await capture('art');
    tester.widget<FocusableMediaCard>(cards.at(3)).focusNode!.requestFocus();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(tester.widget<AlphaJumpBar>(alphabet).focusNode!.hasFocus, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'browse_grid_item_3');
    for (var i = 0; i < 4; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
    }
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'browse_grid_item_19');
    await settings.write(SettingsService.libraryDensity, 1);
    await tester.pumpAndSettle();
    final selected = find.byWidgetPredicate((w) => w is FocusableMediaCard && (w.item as MediaItem).id == 'movie-19');
    expect(tester.getCenter(selected).dy, inInclusiveRange(80, 740));
    expect(tester.widget<FocusableMediaCard>(selected).focusNode!.hasPrimaryFocus, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(homes, 0);
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'tab_chip_browse');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(tester.widget<FocusableMediaCard>(selected).focusNode!.hasPrimaryFocus, isTrue);
    // Mirror MainScreen's cached, focus-excluded tab during a Search round trip.
    final position = tester.getCenter(selected);
    visible.value = false;
    await tester.pumpAndSettle();
    visible.value = true;
    libraryKey.currentState!.onTabShown();
    libraryKey.currentState!.focusActiveTabIfReady();
    await tester.pumpAndSettle();
    expect(tester.widget<FocusableMediaCard>(selected).focusNode!.hasPrimaryFocus, isTrue);
    expect(tester.getCenter(selected), position);
    await tester.tap(find.text('T'));
    await tester.pumpAndSettle();
    expect(client.prefix, 'T');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pumpAndSettle();
    expect(tester.widget<AlphaJumpBar>(alphabet).focusNode!.hasFocus, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(client.prefix, 'U');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(client.prefix, isNull);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(homes, 0);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(homes, 1);
    await tester.tap(find.byKey(const ValueKey('tv-library-home')));
    expect(homes, 2);
    await tester.tap(find.byKey(const ValueKey('tv-library-more')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('compact-library-library')), findsOneWidget);
    for (final id in [
      'tab:recommended',
      'tab:collections',
      'tab:playlists',
      'filters',
      'sort',
      'captions',
      'alphabet',
    ]) {
      expect(find.byKey(ValueKey('compact-library-$id')), findsNothing);
    }
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    final overview = find.byKey(const ValueKey('tv-library-recommended'));
    expect(
      tester.getCenter(overview).dx,
      greaterThan(tester.getCenter(find.byKey(const ValueKey('tv-library-home'))).dx),
    );
    expect(
      tester.getCenter(overview).dx,
      lessThan(tester.getCenter(find.byKey(const ValueKey('tv-library-browse'))).dx),
    );
    await tester.tap(overview);
    await tester.pumpAndSettle();
    expect(find.byType(LibraryOverviewPreview), findsOneWidget);
    await capture('overview');
    for (final tab in ['collections', 'playlists']) {
      await tester.tap(find.byKey(ValueKey('tv-library-$tab')));
      await tester.pumpAndSettle();
      await capture(tab);
      expect(find.byKey(const ValueKey('tv-library-catalogue-search')), findsOneWidget);
      expect(find.byKey(const ValueKey('tv-library-create')), tab == 'playlists' ? findsOneWidget : findsNothing);
      expect(find.text(t.libraryPolish.titleAscending), findsNothing);
      expect(tester.widget<AlphaJumpBar>(alphabet).horizontal, isTrue);
      expect(tester.getTopLeft(cards.first).dy, lessThan(110));
      await tester.tap(find.byKey(const ValueKey('tv-library-catalogue-sort')));
      await tester.pumpAndSettle();
      expect(tester.widget<FocusableMediaCard>(cards.first).key, const Key('Bravo'));
      await tester.tap(find.text('C'));
      await tester.pumpAndSettle();
      expect(cards, findsNothing);
      expect(tester.widget<AlphaJumpBar>(alphabet).focusNode!.hasFocus, isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(cards, findsOneWidget);
      await tester.tap(find.text(t.libraries.all));
      await tester.pumpAndSettle();
      expect(cards, findsNWidgets(2));
    }
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('left edge opens drawer from library grid even with a legacy compact preference', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    final harness = await _Harness.create(
      _GatedPreferences({
        'compact_tv_library_navigation': true,
        'tv_edge_navigation_menu': false,
        'selected_library_key': _musicLibrary.globalKey,
        'library_tab_${_musicLibrary.globalKey}': LibraryTabType.browse.name,
      }),
      clients: [_PagedClient('server-c')],
      libraryOrder: const [_musicLibrary],
    );
    addTearDown(harness.dispose);
    await harness.pump(tester);
    expect(find.byType(FocusableTabChip), findsWidgets);
    expect(find.byKey(const ValueKey('compact-library-header')), findsNothing);
    var opened = 0;
    final navigator = Navigator.of(tester.element(find.byType(LibrariesScreen)));
    bool open(BuildContext _, String? current) {
      opened++;
      return true;
    }

    TvEdgeMenuHost.attach(navigator, open);
    addTearDown(() => TvEdgeMenuHost.detach(navigator, open));
    final card = tester.widget<FocusableMediaCard>(find.byType(FocusableMediaCard).first);
    card.focusNode!.requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pump();
    expect(opened, 1);
    expect(find.byKey(const ValueKey('compact-library-tab:browse')), findsNothing);
  });

  testWidgets('left at a later row opens the drawer without moving to the previous row', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    final harness = await _Harness.create(
      _GatedPreferences({
        'selected_library_key': _musicLibrary.globalKey,
        'library_tab_${_musicLibrary.globalKey}': LibraryTabType.browse.name,
      }),
      clients: [_ManyPagedClient()],
      libraryOrder: const [_musicLibrary],
    );
    addTearDown(harness.dispose);
    await harness.pump(tester);
    var opened = 0;
    final navigator = Navigator.of(tester.element(find.byType(LibrariesScreen)));
    bool open(BuildContext _, String? current) {
      opened++;
      return true;
    }

    TvEdgeMenuHost.attach(navigator, open);
    addTearDown(() => TvEdgeMenuHost.detach(navigator, open));

    final first = tester.widget<FocusableMediaCard>(find.byType(FocusableMediaCard).first);
    first.focusNode!.requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    final edge = FocusManager.instance.primaryFocus;
    expect(edge, isNot(first.focusNode));
    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowLeft);
    expect(opened, 1);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowLeft);
    expect(FocusManager.instance.primaryFocus, edge);
  });

  for (final kind in [MediaKind.movie, MediaKind.show]) {
    testWidgets('Kids combined catalog merges permitted copies and excludes other libraries and adult titles: $kind', (
      tester,
    ) async {
      final kids = KidsProfileService.instance;
      kids.resetForTesting();
      addTearDown(kids.resetForTesting);
      final client = _KidsMoviesClient();
      final harness = await _Harness.create(
        _GatedPreferences({}),
        clients: [client],
        libraryOrder: [
          for (final id in ['movies', 'anime', 'blocked'])
            MediaLibrary(id: id, title: id, kind: kind, serverId: 'server-c', backend: MediaBackend.jellyfin),
        ],
      );
      addTearDown(harness.dispose);
      await kids.initialize();
      await kids.setParentPin('1234');
      await kids.setChild(
        'child',
        parentId: 'adult',
        maxAge: 7,
        allowedLibraries: {'server-c:movies', 'server-c:anime'},
      );
      kids.selectProfile('child');
      var navigationRequests = 0;
      await harness.pump(
        tester,
        settle: false,
        child: KidsCatalogScreen(kind: kind),
        onNavigation: () => navigationRequests++,
      );
      await tester.pump();
      await tester.pump();
      expect(
        tester
            .widgetList<FocusableMediaCard>(find.byType(FocusableMediaCard))
            .map((c) => (c.item as MediaItem).displayTitle),
        ['Shared feature', 'Z'],
      );
      client.release.complete();
      await tester.pumpAndSettle();
      final cards = tester.widgetList<FocusableMediaCard>(find.byType(FocusableMediaCard));
      expect(cards.map((c) => (c.item as MediaItem).displayTitle), ['A', 'Shared feature', 'Z']);
      expect(cards.every((card) => card.fullBleedImage && card.posterCaption != null), isTrue);
      for (final size in [const Size(390, 844), const Size(1024, 768), const Size(1920, 1080)]) {
        TvDetectionService.debugSetAppleTVOverride(size.width == 1920);
        tester.view.physicalSize = size;
        await tester.pumpAndSettle();
        final poster = find.byType(FocusableMediaCard).first;
        final title = find.descendant(of: poster, matching: find.text('A'));
        expect(tester.getRect(poster).contains(tester.getCenter(title)), isTrue);
        if (size.width == 1024) {
          expect(tester.getSize(poster).width, greaterThan(140));
          expect(tester.widget<Text>(title).maxLines, 2);
          final initialWidth = tester.getSize(poster).width;
          await tester.tap(find.text(t.libraries.libraryOptions));
          await tester.pumpAndSettle();
          await tester.tap(find.text(t.tvSettingsV2.posterSize));
          await tester.pumpAndSettle();
          await tester.tap(find.byKey(const ValueKey('touch-poster-size-5')));
          await tester.pumpAndSettle();
          expect(kids.tabletPosterSizeFor('child'), 5);
          expect(tester.getSize(poster).width, greaterThan(initialWidth));
          await tester.tap(find.widgetWithText(ChoiceChip, t.kidsUi.labelMyFavourites));
          await tester.pumpAndSettle();
          expect(find.byType(FocusableMediaCard), findsNothing);
          await tester.tap(find.widgetWithText(ChoiceChip, t.libraries.groupings.all));
          await tester.pumpAndSettle();
          expect(find.byType(FocusableMediaCard), findsNWidgets(3));
        }
        expect(tester.takeException(), isNull);
      }
      final options = tester.widget<TextButton>(find.widgetWithText(TextButton, t.libraries.libraryOptions)).focusNode!;
      for (final card in tester.widgetList<FocusableMediaCard>(find.byType(FocusableMediaCard)).toList()) {
        card.focusNode!.requestFocus();
        await tester.pumpAndSettle();
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
        await tester.pumpAndSettle();
        expect(options.hasFocus, isTrue);
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pumpAndSettle();
        expect(card.focusNode!.hasFocus, isTrue);
      }
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      expect(options.hasFocus, isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pumpAndSettle();
      expect(navigationRequests, 1);
      await tester.sendKeyEvent(LogicalKeyboardKey.select);
      await tester.pumpAndSettle();
      expect(find.text(t.mobileLibrary.ascending), findsOneWidget);
      expect(client.visited, {'movies', 'anime'});
      client.moreTitles = true;
      tester.view.physicalSize = const Size(960, 472);
      await tester.tap(find.text(t.common.refresh));
      await tester.pumpAndSettle();
      final posters = find.byType(FocusableMediaCard);
      final first = tester.getRect(posters.first);
      final secondRow = tester
          .widgetList<FocusableMediaCard>(posters)
          .firstWhere((card) => tester.getTopLeft(find.byWidget(card)).dy > first.bottom);
      secondRow.focusNode!.requestFocus();
      await tester.pumpAndSettle();
      expect(tester.getRect(find.byKey(secondRow.key!)).bottom, lessThan(472));
      expect(tester.getRect(posters.first).top, closeTo(first.top, 1));
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('kids TV Movies can switch among permitted movie libraries', (tester) async {
    final kids = KidsProfileService.instance;
    kids.resetForTesting();
    addTearDown(kids.resetForTesting);
    await kids.initialize();
    await kids.setParentPin('1234');
    await kids.setChild('kid', parentId: 'adult', maxAge: 7, allowedLibraries: {'server:movies', 'server:anime'});
    kids.selectProfile('kid');
    TvDetectionService.debugSetAppleTVOverride(true);
    const anime = MediaLibrary(
      id: 'anime',
      title: 'Anime movies',
      backend: MediaBackend.plex,
      kind: MediaKind.movie,
      serverId: 'server',
    );
    final harness = await _Harness.create(
      _GatedPreferences({}),
      libraryOrder: const [_libraryA, anime, _libraryB, _sharedLibrary],
    );
    addTearDown(harness.dispose);
    final selections = <String>[];
    await harness.pump(tester, kindFilter: MediaKind.movie, onLibrarySelected: selections.add);
    await tester.tap(find.byTooltip(t.libraries.selectLibrary));
    await tester.pumpAndSettle();
    expect(find.text('Anime movies'), findsOneWidget);
    expect(find.text('Library B'), findsNothing);
    expect(find.text('Shared'), findsNothing);
    await tester.tap(find.text('Anime movies'));
    await tester.pumpAndSettle();
    expect(selections.last, anime.globalKey);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a sidebar selection at first mount survives initialization', (tester) async {
    final preferences = _GatedPreferences({'selected_library_key': _libraryA.globalKey});
    final harness = await _Harness.create(preferences);
    addTearDown(harness.dispose);
    // The requested library is hidden, so it can be neither the saved key nor
    // the topmost visible default — exactly the reported repro.
    await harness.hiddenLibraries.hideLibrary(_libraryB.globalKey);
    final selected = <String>[];

    // MainScreen._selectLibrary registers its loadLibraryByKey callback before
    // the frame that mounts this screen, so it runs ahead of the post-frame
    // callback initState registers during that very frame's build.
    await harness.pump(
      tester,
      onLibrarySelected: selected.add,
      onFirstPostFrame: () =>
          (tester.state(find.byType(LibrariesScreen)) as LibraryLoadable).loadLibraryByKey(_libraryB.globalKey),
    );

    // Initialization must not follow up with the default library.
    expect(selected, [_libraryB.globalKey]);
    // ...and the content on screen is the requested library's.
    final mountedTabs = tester
        .widgetList(find.byWidgetPredicate((widget) => widget is BaseLibraryTab))
        .cast<BaseLibraryTab>()
        .toList();
    expect(mountedTabs, isNotEmpty);
    expect(mountedTabs.map((tab) => tab.library.globalKey).toSet(), {_libraryB.globalKey});
  });

  testWidgets('libraries arriving after an empty first load select the default library', (tester) async {
    final harness = await _Harness.create(_GatedPreferences({}), libraryOrder: const []);
    addTearDown(harness.dispose);
    final selected = <String>[];

    await harness.pump(tester, onLibrarySelected: selected.add);
    expect(selected, isEmpty);

    // Nothing else selects a library once they load (the phone dropdown only
    // renders with a selection), so the screen must pick the default itself.
    await harness.libraries.updateLibraryOrder(const [_libraryA, _libraryB]);
    await tester.pumpAndSettle();

    expect(selected, [_libraryA.globalKey]);
    expect(find.byWidgetPredicate((widget) => widget is BaseLibraryTab), findsWidgets);
  });

  testWidgets('toolbar refresh reloads the library list while none is selected', (tester) async {
    final harness = await _Harness.create(_GatedPreferences({}), clients: [_HubClient()], libraryOrder: const []);
    addTearDown(harness.dispose);
    harness.libraries.initialize(harness.multiServer.aggregationService);
    final selected = <String>[];

    await harness.pump(tester, onLibrarySelected: selected.add);
    expect(find.text(t.libraries.noLibrariesFound), findsOneWidget);

    // No tabs exist to refetch, so the button must reload the list itself.
    final directRefresh = find.byTooltip(t.common.refresh);
    if (directRefresh.evaluate().isNotEmpty) {
      await tester.tap(directRefresh);
    } else {
      await tester.tap(find.byTooltip(t.libraries.libraryOptions));
      await tester.pumpAndSettle();
      await tester.tap(find.text(t.common.refresh));
    }
    await tester.pumpAndSettle();

    expect(selected, [_libraryA.globalKey]);
  });

  testWidgets('stale saved tab cannot replace the current library tab', (tester) async {
    final preferences = _GatedPreferences({
      'selected_library_key': _libraryB.globalKey,
      'library_tab_${_libraryA.globalKey}': LibraryTabType.playlists.name,
      'library_tab_${_libraryB.globalKey}': LibraryTabType.browse.name,
    });
    final harness = await _Harness.create(preferences);
    addTearDown(harness.dispose);
    final selected = <String>[];

    await harness.pump(tester, onLibrarySelected: selected.add);
    expect(harness.controller(tester).index, 1);

    preferences.blockNextSelectedLibraryWrite(_libraryA.globalKey);
    final loadable = tester.state(find.byType(LibrariesScreen)) as LibraryLoadable;
    loadable.loadLibraryByKey(_libraryA.globalKey);
    await preferences.blocked;

    loadable.loadLibraryByKey(_libraryB.globalKey);
    await tester.pumpAndSettle();
    expect(selected.last, _libraryB.globalKey);
    expect(harness.controller(tester).index, 1);

    preferences.release();
    await tester.pumpAndSettle();
    expect(selected.last, _libraryB.globalKey);
    expect(harness.controller(tester).index, 1);
  });

  testWidgets('destination library appears immediately on its own saved tab while persistence waits', (tester) async {
    final preferences = _GatedPreferences({
      'selected_library_key': _libraryB.globalKey,
      'library_tab_${_libraryA.globalKey}': LibraryTabType.recommended.name,
      'library_tab_${_libraryB.globalKey}': LibraryTabType.browse.name,
    });
    final harness = await _Harness.create(preferences);
    addTearDown(harness.dispose);
    await harness.pump(tester);
    expect(harness.controller(tester).index, LibraryTabType.browse.index);

    preferences.blockNextSelectedLibraryWrite(_libraryA.globalKey);
    (tester.state(find.byType(LibrariesScreen)) as LibraryLoadable).loadLibraryByKey(_libraryA.globalKey);
    await preferences.blocked;
    await tester.pump();
    expect(harness.controller(tester).index, LibraryTabType.recommended.index);
    final active = tester.widgetList<BaseLibraryTab>(
      find.byWidgetPredicate((widget) => widget is BaseLibraryTab && widget.isActive, skipOffstage: false),
    );
    expect(active.single.library.globalKey, _libraryA.globalKey);
    expect(active.single, isA<LibraryRecommendedTab>());
    preferences.release();
    await tester.pumpAndSettle();
  });

  testWidgets('a tab set change restores the destination library saved tab', (tester) async {
    final preferences = _GatedPreferences({
      'selected_library_key': _libraryA.globalKey,
      'library_tab_${_libraryA.globalKey}': LibraryTabType.playlists.name,
      'library_tab_${_sharedLibrary.globalKey}': LibraryTabType.browse.name,
    });
    final harness = await _Harness.create(preferences, libraryOrder: const [_libraryA, _sharedLibrary]);
    addTearDown(harness.dispose);

    await harness.pump(tester);
    expect(harness.controller(tester).index, LibraryTabType.playlists.index);

    // Playlists carries over to index 1 of the two shared tabs; that carry-over
    // must not overwrite the Browse tab the shared library saved.
    (tester.state(find.byType(LibrariesScreen)) as LibraryLoadable).loadLibraryByKey(_sharedLibrary.globalKey);
    await tester.pumpAndSettle();

    expect(harness.controller(tester).index, 0);
    final storage = await StorageService.getInstance();
    expect(storage.getLibraryTab(_sharedLibrary.globalKey), LibraryTabType.browse.name);

    // A stale or missing destination preference must not inherit Playlists
    // from the previously selected library; shared libraries start on Browse.
    await storage.saveLibraryTab(_sharedLibrary.globalKey, 'removed_tab');
    (tester.state(find.byType(LibrariesScreen)) as LibraryLoadable).loadLibraryByKey(_libraryA.globalKey);
    await tester.pumpAndSettle();
    expect(harness.controller(tester).index, LibraryTabType.playlists.index);
    (tester.state(find.byType(LibrariesScreen)) as LibraryLoadable).loadLibraryByKey(_sharedLibrary.globalKey);
    await tester.pumpAndSettle();
    expect(
      harness.controller(tester).index,
      0,
      reason: 'Browse is the first (and only content) tab for a shared library',
    );
  });

  testWidgets('restoration applies a saved first tab', (tester) async {
    final preferences = _GatedPreferences({
      'selected_library_key': _libraryB.globalKey,
      'library_tab_${_libraryA.globalKey}': LibraryTabType.recommended.name,
      'library_tab_${_libraryB.globalKey}': LibraryTabType.browse.name,
    });
    final harness = await _Harness.create(preferences);
    addTearDown(harness.dispose);

    await harness.pump(tester);
    expect(harness.controller(tester).index, 1);

    final loadable = tester.state(find.byType(LibrariesScreen)) as LibraryLoadable;
    loadable.loadLibraryByKey(_libraryA.globalKey);
    await tester.pumpAndSettle();

    expect(harness.controller(tester).index, 0);
  });

  testWidgets('an unavailable saved tab falls back to Browse without replacing the saved value', (tester) async {
    final preferences = _GatedPreferences({
      'selected_library_key': _libraryA.globalKey,
      'library_tab_${_libraryA.globalKey}': 'old_removed_tab',
    });
    final harness = await _Harness.create(preferences);
    addTearDown(harness.dispose);
    await harness.pump(tester);
    expect(harness.controller(tester).index, LibraryTabType.browse.index);
    expect((await StorageService.getInstance()).getLibraryTab(_libraryA.globalKey), 'old_removed_tab');
  });

  for (final isTv in [false, true]) {
    testWidgets('user tab changes are saved for the selected library on ${isTv ? 'TV' : 'mobile'}', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      TvDetectionService.debugSetAppleTVOverride(isTv);
      final harness = await _Harness.create(_GatedPreferences({}), clients: [_HubClient()]);
      addTearDown(harness.dispose);

      await harness.pump(tester, settle: false);
      Future<void> advanceLibraryFrames() async {
        for (var i = 0; i < 5; i++) {
          await tester.pump(const Duration(milliseconds: 200));
        }
      }

      await advanceLibraryFrames();
      final controller = harness.controller(tester);
      expect(controller.index, LibraryTabType.browse.index);

      controller.index = LibraryTabType.recommended.index;
      await advanceLibraryFrames();
      final storage = await StorageService.getInstance();
      expect(storage.getLibraryTab(_libraryA.globalKey), LibraryTabType.recommended.name);
      final loadable = tester.state(find.byType(LibrariesScreen)) as LibraryLoadable;
      loadable.loadLibraryByKey(_libraryB.globalKey);
      await advanceLibraryFrames();
      expect(controller.index, LibraryTabType.browse.index, reason: 'a different library has no saved choice');
      loadable.loadLibraryByKey(_libraryA.globalKey);
      await advanceLibraryFrames();
      expect(controller.index, LibraryTabType.recommended.index, reason: 'the first library keeps its choice');

      controller.index = LibraryTabType.browse.index;
      await advanceLibraryFrames();
      expect(storage.getLibraryTab(_libraryA.globalKey), LibraryTabType.browse.name);
      debugDefaultTargetPlatformOverride = null;
    });
  }

  testWidgets('disposal rejects a pending saved-tab continuation', (tester) async {
    final preferences = _GatedPreferences({
      'selected_library_key': _libraryB.globalKey,
      'library_tab_${_libraryA.globalKey}': LibraryTabType.playlists.name,
    });
    final harness = await _Harness.create(preferences);
    addTearDown(harness.dispose);

    await harness.pump(tester);
    preferences.blockNextSelectedLibraryWrite(_libraryA.globalKey);
    final loadable = tester.state(find.byType(LibrariesScreen)) as LibraryLoadable;
    loadable.loadLibraryByKey(_libraryA.globalKey);
    await preferences.blocked;

    await tester.pumpWidget(const SizedBox());
    preferences.release();
    await tester.pump();

    expect(tester.takeException(), isNull);
  });

  testWidgets('refresh() refetches the selected library tabs in place (#2043)', (tester) async {
    final client = _PagedClient('server-c');
    final preferences = _GatedPreferences({
      'selected_library_key': _musicLibrary.globalKey,
      'library_tab_${_musicLibrary.globalKey}': LibraryTabType.browse.name,
    });
    final harness = await _Harness.create(preferences, clients: [client], libraryOrder: const [_musicLibrary]);
    addTearDown(harness.dispose);
    final selected = <String>[];

    // Paged browse content never quiesces enough for pumpAndSettle.
    await harness.pump(tester, onLibrarySelected: selected.add, settle: false);
    await pumpRequestFrames(tester);
    final loadsBefore = client.pageRequestCount;
    expect(loadsBefore, greaterThan(0));
    final selectionsBefore = selected.length;

    (tester.state(find.byType(LibrariesScreen)) as Refreshable).refresh();
    await pumpRequestFrames(tester);

    // The stale-resume sweep must reach the server again. Re-running
    // initialization (the pre-#2043 refresh) re-selects the unchanged saved
    // library, which never reloads its tabs, and this count stays flat.
    expect(client.pageRequestCount, greaterThan(loadsBefore));
    // In place: no re-selection churn.
    expect(selected.length, selectionsBefore);
  });
  testWidgets('switching through the TV Recommended backdrop keeps sibling tabs mounted', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    final client = _HubClient();
    final harness = await _Harness.create(
      _GatedPreferences({
        'selected_library_key': _libraryA.globalKey,
        'library_tab_${_libraryA.globalKey}': 'recommended',
      }),
      clients: [client],
      libraryOrder: const [_libraryA],
    );
    addTearDown(harness.dispose);
    await harness.pump(tester, settle: false);
    await pumpRequestFrames(tester);
    final controller = harness.controller(tester);
    expect(controller.index, LibraryTabType.recommended.index);
    final tabsBottom = tester.getRect(find.byType(FocusableTabChip).first).bottom;
    expect(tester.getRect(find.byType(LibraryOverviewPreview)).top, greaterThanOrEqualTo(tabsBottom));

    controller.index = LibraryTabType.browse.index;
    await pumpRequestFrames(tester);
    final browse = tester.state(find.byType(LibraryBrowseTab));
    final loads = client.pageRequestCount;
    expect(loads, greaterThan(0));

    controller.index = LibraryTabType.recommended.index;
    await pumpRequestFrames(tester);
    controller.index = LibraryTabType.browse.index;
    await pumpRequestFrames(tester);

    expect(tester.state(find.byType(LibraryBrowseTab)), same(browse));
    expect(client.pageRequestCount, loads, reason: 'a kept-alive tab must not reload');
  });

  testWidgets('mobile Overview restores a featured title and adapts the library toolbar on rotation', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    TvDetectionService.debugSetAppleTVOverride(false);
    final client = _HubClient()
      ..hubs = [
        MediaHub(
          id: 'movies',
          title: 'Movies',
          type: 'movie',
          items: [
            testMediaItem(id: 'featured', title: 'Featured title', kind: MediaKind.movie, serverId: 'server'),
            testMediaItem(id: 'next', title: 'Next title', kind: MediaKind.movie, serverId: 'server'),
          ],
        ),
      ];
    final harness = await _Harness.create(
      _GatedPreferences({
        'selected_library_key': _libraryA.globalKey,
        'library_tab_${_libraryA.globalKey}': 'recommended',
      }),
      clients: [client],
      libraryOrder: const [_libraryA],
    );
    addTearDown(harness.dispose);
    await harness.pump(tester, settle: false);
    await pumpRequestFrames(tester);
    await tester.pumpAndSettle();
    final picker = find.byKey(const ValueKey('mobile_library_picker_trigger'));
    final overview = find.text(t.libraryPolish.overview);
    final initial = tester.widget<TouchSpotlight>(find.byType(TouchSpotlight)).item.id;
    expect(initial, isIn(['featured', 'next']));
    expect(tester.getRect(overview).left, greaterThan(tester.getRect(picker).right));
    tester.view.physicalSize = const Size(390, 844);
    await tester.pumpAndSettle();
    expect(tester.getRect(overview).top, greaterThan(tester.getRect(picker).bottom));
    expect(find.byType(TouchSpotlight), findsOneWidget);
    await tester.drag(find.byType(TouchSpotlight), const Offset(-160, 0));
    await tester.pumpAndSettle();
    expect(
      tester.widget<TouchSpotlight>(find.byType(TouchSpotlight)).item.id,
      initial == 'featured' ? 'next' : 'featured',
    );
    await tester.pump(const Duration(seconds: 10));
    await tester.pumpAndSettle();
    expect(tester.widget<TouchSpotlight>(find.byType(TouchSpotlight)).item.id, initial);
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('TV Overview fits every recommendation poster and preview description', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    final client = _HubClient()
      ..hubs = [
        for (final name in ['Recently Added', 'Recently Watched', 'Top Unwatched'])
          MediaHub(
            id: name,
            title: name,
            type: 'movie',
            items: [
              testMediaItem(
                id: name,
                title: name,
                kind: MediaKind.movie,
                serverId: 'server',
                summary: List.filled(30, 'A lengthy description for the selected title.').join(' '),
              ),
            ],
          ),
      ];
    final harness = await _Harness.create(
      _GatedPreferences({
        'selected_library_key': _libraryA.globalKey,
        'library_tab_${_libraryA.globalKey}': 'recommended',
      }),
      clients: [client],
      libraryOrder: const [_libraryA],
    );
    addTearDown(harness.dispose);
    await harness.pump(tester, settle: false);
    await pumpRequestFrames(tester);
    await tester.pumpAndSettle();
    final rail = find.byType(TvBrowseRail);
    tester.state<TvBrowseRailState>(rail).requestFocus();
    await tester.pumpAndSettle();
    for (var i = 0; i < 3; i++) {
      final name = ['Recently Added', 'Recently Watched', 'Top Unwatched'][i];
      final cards = find.descendant(
        of: rail,
        matching: find.byWidgetPredicate((widget) => widget is MediaCard && (widget.item as MediaItem).id == name),
      );
      expect(cards, findsWidgets);
      final viewport = tester.getRect(rail);
      final first = tester.getRect(cards.first);
      expect(first.top, greaterThanOrEqualTo(viewport.top));
      expect(first.bottom, lessThanOrEqualTo(viewport.bottom), reason: 'row $i must not clip');
      final summary = find.descendant(
        of: find.byType(LibraryOverviewPreview),
        matching: find.textContaining('A lengthy description'),
      );
      // Scrolling text is taller than its clipped synopsis viewport.
      final viewportFinder = find.ancestor(of: summary, matching: find.byKey(const ValueKey('tv-synopsis-scroll')));
      expect(summary, findsOneWidget);
      expect(
        tester.getRect(viewportFinder.evaluate().isEmpty ? summary : viewportFinder).bottom,
        lessThanOrEqualTo(tester.getRect(find.byType(LibraryOverviewPreview)).bottom),
      );
      if (i < 2) {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pumpAndSettle();
      }
    }
  });

  testWidgets('TV Up from Overview reaches the library tab then top navigation', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    final harness = await _Harness.create(
      _GatedPreferences({
        'selected_library_key': _libraryA.globalKey,
        'library_tab_${_libraryA.globalKey}': 'recommended',
      }),
      clients: [_HubClient()],
      libraryOrder: const [_libraryA],
    );
    addTearDown(harness.dispose);
    var navigation = 0;
    await harness.pump(tester, settle: false, onNavigation: () => navigation++);
    await pumpRequestFrames(tester);
    await tester.pumpAndSettle();
    tester.state<TvBrowseRailState>(find.byType(TvBrowseRail)).requestFocus();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    final tab = tester.widget<FocusableTabChip>(find.byType(FocusableTabChip).first);
    expect(tab.focusNode!.hasPrimaryFocus, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump();
    expect(navigation, 1);
  });

  testWidgets('Recommended keeps navigation and selection through pending, failed and successful refreshes', (
    tester,
  ) async {
    final client = _HubClient();
    final harness = await _Harness.create(
      _GatedPreferences({
        'selected_library_key': _libraryA.globalKey,
        'library_tab_${_libraryA.globalKey}': 'recommended',
      }),
      clients: [client],
      libraryOrder: const [_libraryA],
    );
    addTearDown(harness.dispose);
    await harness.pump(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    _rowState(tester, 'A').requestFocusAt(1);
    await tester.pumpAndSettle();

    for (final failure in [
      StateError('fetch failed'),
      MediaServerHttpException(type: MediaServerHttpErrorType.cancelled, message: 'cancelled'),
      null,
    ]) {
      final gate = Completer<List<MediaHub>>();
      client.nextHubs = gate.future;
      LibraryContentNotifier().notifyChanged(
        LibraryChangeEvent(serverId: ServerId('server'), libraryIds: const {'movies'}, itemsAdded: true),
      );
      await tester.pump(const Duration(seconds: 4));
      await tester.pump(const Duration(minutes: 2, seconds: 1));
      // Pointer scrolling can realize a previously lazy row while the same
      // request is pending; its builder must use that rendered key snapshot.
      await tester.drag(find.byType(LibraryRecommendedTab), const Offset(0, -200));
      await tester.pumpAndSettle();
      _rowState(tester, 'A').requestFocusAt(1);
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      expect(_focusedHub(), 'B', reason: 'pending rows retain their real vertical destinations');
      _rowState(tester, 'B').requestFocusAt(1);
      await tester.pumpAndSettle();
      final parked = FocusManager.instance.primaryFocus;
      if (failure == null) {
        gate.complete([_recommendationHub('C'), _recommendationHub('A'), _recommendationHub('B')]);
      } else {
        gate.completeError(failure);
      }
      await tester.pumpAndSettle();
      expect(_focusedHub(), 'B');
      expect(
        FocusManager.instance.primaryFocus,
        same(parked),
        reason: 'successful parent callback must not reset focus',
      );
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pumpAndSettle();
      expect(_focusedHub(), 'A', reason: 'failed or reordered rows remain interactive');
    }

    _rowState(tester, 'B').requestFocusFromMemory();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(tester.widget<CollectionDetailScreen>(find.byType(CollectionDetailScreen)).collection.id, 'B-1');
  });

  testWidgets('Recommended live completion does not reclaim focus from a hosted cover', (tester) async {
    final client = _HubClient();
    final harness = await _Harness.create(
      _GatedPreferences({
        'selected_library_key': _libraryA.globalKey,
        'library_tab_${_libraryA.globalKey}': 'recommended',
      }),
      clients: [client],
      libraryOrder: const [_libraryA],
    );
    addTearDown(harness.dispose);
    await harness.pump(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    _rowState(tester, 'B').requestFocusAt(1);
    await tester.pumpAndSettle();
    final gate = Completer<List<MediaHub>>();
    client.nextHubs = gate.future;
    LibraryContentNotifier().notifyChanged(
      LibraryChangeEvent(serverId: ServerId('server'), libraryIds: const {'movies'}, itemsAdded: true),
    );
    await tester.pump(const Duration(seconds: 4));
    await tester.pump(const Duration(minutes: 2, seconds: 1));
    final cover = FocusNode();
    addTearDown(cover.dispose);
    final controller = OverlaySheetController.of(tester.element(find.byType(LibrariesScreen)));
    unawaited(
      controller.show<void>(
        initialFocusNode: cover,
        builder: (_) => Focus(
          focusNode: cover,
          child: const SizedBox(height: 100, child: Text('Cover')),
        ),
      ),
    );
    await tester.pumpAndSettle();
    gate.complete([_recommendationHub('A'), _recommendationHub('B'), _recommendationHub('C')]);
    await tester.pumpAndSettle();
    expect(cover.hasPrimaryFocus, isTrue);
    controller.close();
    await tester.pumpAndSettle();
    expect(_focusedHub(), 'B');
  });

  testWidgets('entering the screen while its tab loads focuses the content once it lands', (tester) async {
    final client = _HubClient();
    final harness = await _Harness.create(
      _GatedPreferences({
        'selected_library_key': _libraryA.globalKey,
        'library_tab_${_libraryA.globalKey}': 'recommended',
      }),
      clients: [client],
      libraryOrder: const [_libraryA],
    );
    addTearDown(harness.dispose);
    await harness.pump(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();

    final gate = Completer<List<MediaHub>>();
    client.nextHubs = gate.future;
    final screen = tester.state(find.byType(LibrariesScreen));
    (screen as Refreshable).refresh();
    await tester.pump();
    (screen as FocusableTab).focusActiveTabIfReady();
    // The loading tab renders a spinner, so it never settles.
    await tester.pump();
    await tester.pump();

    gate.complete([_recommendationHub('A'), _recommendationHub('B')]);
    await tester.pumpAndSettle();

    expect(_focusedHub(), 'A', reason: 'focus must not stay parked on the tab bar');
  });

  testWidgets('service removals evict Discover and Recommended without bypassing their pacers', (tester) async {
    final client = _HubClient();
    final harness = await _Harness.create(
      _GatedPreferences({
        'selected_library_key': _libraryA.globalKey,
        'library_tab_${_libraryA.globalKey}': 'recommended',
      }),
      clients: [client],
      libraryOrder: const [_libraryA],
    );
    await SettingsService.instance.write(SettingsService.posterDetails, true);
    addTearDown(harness.dispose);
    final enabled = ValueNotifier(true);
    addTearDown(enabled.dispose);
    await harness.pump(tester, enabled: enabled);
    final discover = DiscoverProvider(
      harness.multiServer,
      harness.hiddenLibraries,
      harness.libraries,
      profileId: 'profile',
      isProfileBinding: () => false,
      syncSystemShelf: (_, _) async {},
    );
    addTearDown(discover.dispose);
    await discover.load();
    final service = LibraryEventService(harness.multiServer.serverManager)..sync();
    addTearDown(service.dispose);
    final hubCalls = client.libraryHubCalls;
    final onDeckCalls = client.onDeckCalls;
    client.channel.emit(
      LibraryChangeEvent(
        serverId: ServerId('server'),
        libraryIds: const {'movies'},
        itemsRemoved: true,
        removedItemIds: const {'A-0'},
      ),
    );
    await tester.pump();
    await tester.pump();
    expect(_rowState(tester, 'A').widget.hub.items.map((item) => item.id), ['A-1']);
    expect(discover.onDeck.map((item) => item.id), ['A-1']);
    expect(client.libraryHubCalls, hubCalls);
    expect(client.onDeckCalls, onDeckCalls);
    expect(find.text('B-0'), findsOneWidget, reason: 'surviving rows never enter the loading state');
    await tester.pump(const Duration(seconds: 4));
    expect(client.libraryHubCalls, hubCalls);
    expect(client.onDeckCalls, onDeckCalls);

    enabled.value = false;
    await tester.pump();
    client.channel.emit(
      LibraryChangeEvent(
        serverId: ServerId('server'),
        libraryIds: const {'movies'},
        itemsRemoved: true,
        removedItemIds: const {'A-1'},
      ),
    );
    await tester.pump();
    await tester.pump();
    expect(find.byWidgetPredicate((widget) => widget is HubSection && widget.hub.id == 'A'), findsNothing);
    expect(discover.onDeck, isEmpty);
    expect(client.libraryHubCalls, hubCalls);
    expect(client.onDeckCalls, onDeckCalls);
    client.hubs = [_recommendationHub('B'), _recommendationHub('C')];
    await tester.pump(const Duration(minutes: 2, seconds: 1));
    await tester.pump();
    expect(client.libraryHubCalls, hubCalls + 1, reason: 'only Discover refreshes its per-library rows');
    expect(client.onDeckCalls, onDeckCalls + 1);
    enabled.value = true;
    await tester.pump();
    (tester.state(find.byType(LibrariesScreen)) as TabVisibilityAware).onTabShown();
    await tester.pumpAndSettle();
    expect(client.libraryHubCalls, hubCalls + 2, reason: 'activation consumes the push-marked library epoch');
    expect(_rowState(tester, 'B').widget.hub.items.map((item) => item.id), ['B-0', 'B-1']);
  });
}

final class _Harness {
  _Harness({required this.libraries, required this.hiddenLibraries, required this.multiServer});

  final LibrariesProvider libraries;
  final HiddenLibrariesProvider hiddenLibraries;
  final MultiServerProvider multiServer;

  static Future<_Harness> create(
    _GatedPreferences preferences, {
    List<MediaServerClient> clients = const [],
    List<MediaLibrary> libraryOrder = const [_libraryA, _libraryB],
  }) async {
    SharedPreferencesAsyncPlatform.instance = preferences;
    await SettingsService.getInstance();
    await StorageService.getInstance();
    final libraries = LibrariesProvider();
    await libraries.updateLibraryOrder(libraryOrder);
    final hiddenLibraries = HiddenLibrariesProvider();
    await hiddenLibraries.ensureInitialized();
    final manager = MultiServerManager();
    for (final client in clients) {
      manager.debugRegisterClientForTesting(client);
    }
    final multiServer = testMultiServerProvider(manager);
    return _Harness(libraries: libraries, hiddenLibraries: hiddenLibraries, multiServer: multiServer);
  }

  Future<void> pump(
    WidgetTester tester, {
    Key? boundary,
    ValueChanged<String>? onLibrarySelected,
    bool settle = true,
    VoidCallback? onFirstPostFrame,
    ValueListenable<bool>? enabled,
    VoidCallback? onNavigation,
    MediaKind? kindFilter,
    Widget? child,
  }) async {
    final downloads = NoSyncRulesDownloadProvider();
    addTearDown(downloads.dispose);
    tester.view.physicalSize = const Size(1280, 720);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    // Registered before the mounting frame, so it runs ahead of the callback
    // LibrariesScreen.initState adds during that frame's build.
    if (onFirstPostFrame != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => onFirstPostFrame());
    }

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<LibrariesProvider>.value(value: libraries),
          ChangeNotifierProvider<HiddenLibrariesProvider>.value(value: hiddenLibraries),
          ChangeNotifierProvider<MultiServerProvider>.value(value: multiServer),
          ChangeNotifierProvider<DownloadProvider>.value(value: downloads),
        ],
        child: InputModeTracker(
          child: MaterialApp(
            theme: monoTheme(MonoPalette.dark),
            home: RepaintBoundary(
              key: boundary,
              child: OverlaySheetHost(
                child: MainScreenFocusScope(
                  focusSidebar: onNavigation ?? () {},
                  sideNavigationWidth: 0,
                  child: FocusScope(
                    child:
                        child ??
                        (enabled == null
                            ? LibrariesScreen(onLibrarySelected: onLibrarySelected, kindFilter: kindFilter)
                            : ValueListenableBuilder<bool>(
                                valueListenable: enabled,
                                child: LibrariesScreen(onLibrarySelected: onLibrarySelected, kindFilter: kindFilter),
                                builder: (_, value, child) => TickerMode(enabled: value, child: child!),
                              )),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    if (settle) await tester.pumpAndSettle();
  }

  TabController controller(WidgetTester tester) {
    final dynamic state = tester.state(find.byType(LibrariesScreen));
    return state.tabController as TabController;
  }

  void dispose() {
    libraries.dispose();
    hiddenLibraries.dispose();
    multiServer.dispose();
  }
}

final class _GatedPreferences extends InMemorySharedPreferencesAsync {
  _GatedPreferences(super.data) : super.withData();

  String? _blockedValue;
  Completer<void>? _entered;
  Completer<void>? _release;

  Future<void> get blocked => _entered!.future;

  void blockNextSelectedLibraryWrite(String value) {
    _blockedValue = value;
    _entered = Completer<void>();
    _release = Completer<void>();
  }

  void release() {
    final release = _release;
    if (release != null && !release.isCompleted) release.complete();
  }

  @override
  Future<bool> setString(String key, String value, SharedPreferencesOptions options) async {
    final result = await super.setString(key, value, options);
    if (key.endsWith('selected_library_key') && value == _blockedValue) {
      _blockedValue = null;
      _entered!.complete();
      await _release!.future;
    }
    return result;
  }
}

/// Minimal paged client so the browse tab performs real loads; every other
/// client call (e.g. the recommended tab's hub fetch) throws via
/// [noSuchMethod] and lands in that tab's caught error state.
class _PagedClient implements MediaServerClient {
  _PagedClient(String serverId) : serverId = ServerId(serverId);

  @override
  final ServerId serverId;

  var pageRequestCount = 0;

  @override
  String get serverName => 'Server C';

  @override
  MediaBackend get backend => MediaBackend.jellyfin;

  @override
  ServerCapabilities get capabilities => ServerCapabilities.jellyfin;

  @override
  Future<List<MediaSort>> fetchSortOptions(String libraryId, {String? libraryType}) async => const [];

  @override
  Future<LibraryFilterResult> fetchLibraryFiltersWithValues(String libraryId, {MediaKind? libraryKind}) async {
    return LibraryFilterResult.empty;
  }

  @override
  Future<LibraryPage<MediaItem>> fetchLibraryPagedContent(
    String libraryId, {
    required LibraryQuery query,
    MediaKind? libraryKind,
    AbortController? abort,
  }) async {
    pageRequestCount++;
    return LibraryPage<MediaItem>(
      items: [
        testMediaItem(
          id: 'artist-$pageRequestCount',
          backend: MediaBackend.jellyfin,
          kind: MediaKind.artist,
          title: 'Artist',
          serverId: serverId.value,
          serverName: serverName,
        ),
      ],
      totalCount: 1,
    );
  }

  @override
  void close() {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _KidsMoviesClient extends _PagedClient {
  _KidsMoviesClient() : super('server-c');
  bool moreTitles = false;
  final visited = <String>{};
  final release = Completer<void>();
  @override
  Future<LibraryPage<MediaItem>> fetchLibraryPagedContent(
    String libraryId, {
    required LibraryQuery query,
    MediaKind? libraryKind,
    AbortController? abort,
  }) async {
    visited.add(libraryId);
    if (libraryId == 'anime') await release.future;
    final items = [
      for (final title
          in libraryId == 'anime'
              ? ['A', 'Mature', 'Shared feature']
              : [
                  'Shared feature',
                  if (moreTitles)
                    for (var i = 0; i < 20; i++) 'Title $i',
                  'Z',
                ])
        testMediaItem(
          id: '$libraryId-$title',
          title: title,
          kind: libraryKind ?? MediaKind.movie,
          year: 2024,
          serverId: serverId.value,
          backend: backend,
        ).copyWith(contentRating: title == 'Mature' ? 'R' : 'G'),
    ];
    return LibraryPage(items: items, totalCount: items.length);
  }
}

class _BrowseScores extends CatalogSourcesProvider {
  final ids = <String?>[];
  final ready = Completer<void>();
  @override
  Future<List<MediaRatingSource>> imdbRatingsForCatalogItem(CatalogItem item) async {
    ids.add(item.ids.imdb);
    await ready.future;
    return const [MediaRatingSource(source: 'imdb', value: 8.1)];
  }
}

class _ManyPagedClient extends _PagedClient {
  _ManyPagedClient({this.movies = false}) : super('server-c');
  final bool movies;
  String? prefix;

  @override
  Future<List<MediaHub>> fetchLibraryHubs(
    String libraryId, {
    required String libraryName,
    int limit = defaultHubPreviewLimit,
    bool includePlaybackHubs = true,
    MediaKind? libraryKind,
    HubFetchDiagnostics? diagnostics,
  }) async => [
    MediaHub(
      id: 'recent',
      title: 'Recently Added',
      type: 'movie',
      items: [
        for (var i = 0; i < 10; i++)
          testMediaItem(
            id: 'movie-$i',
            title: 'Cinema $i',
            kind: MediaKind.movie,
            serverId: 'server-c',
            year: 2025,
            summary: 'The first mission to a distant planet brings an unexpected discovery.',
            rating: 7.8,
          ),
      ],
    ),
  ];

  @override
  Future<LibraryPage<MediaItem>> fetchCollectionsPage(
    String libraryId, {
    int? start,
    int? size,
    AbortController? abort,
  }) async => LibraryPage(
    items: [
      for (final title in ['Alpha', 'Bravo'])
        testMediaItem(id: title, title: title, backend: backend, serverId: serverId.value, kind: MediaKind.collection),
    ],
    totalCount: 2,
    offset: 0,
  );

  @override
  Future<LibraryPage<MediaPlaylist>> fetchPlaylistsPage({
    String playlistType = 'video',
    bool? smart,
    int? start,
    int? size,
    AbortController? abort,
  }) async => LibraryPage(
    items: [
      for (final title in ['Alpha', 'Bravo'])
        MediaPlaylist(id: title, title: title, backend: backend, serverId: serverId.value, playlistType: playlistType),
    ],
    totalCount: 2,
    offset: 0,
  );

  @override
  Future<List<MediaSort>> fetchSortOptions(String libraryId, {String? libraryType}) async =>
      movies ? const [MediaSort(key: 'SortName', title: 'Title')] : const [];

  @override
  Future<LibraryFilterResult> fetchLibraryFiltersWithValues(String libraryId, {MediaKind? libraryKind}) async => !movies
      ? LibraryFilterResult.empty
      : LibraryFilterResult(
          filters: [
            MediaFilter(
              filter: 'unwatched',
              filterType: MediaFilterType.boolean,
              key: '',
              title: 'Unwatched',
              type: 'filter',
            ),
            MediaFilter(filter: 'genre', filterType: 'tag', key: 'genre', title: 'Genre', type: 'filter'),
          ],
          cachedValues: {
            'genre': [MediaFilterValue(key: 'Thriller', title: 'Thriller')],
          },
        );

  @override
  Future<LibraryPage<MediaItem>> fetchLibraryPagedContent(
    String libraryId, {
    required LibraryQuery query,
    MediaKind? libraryKind,
    AbortController? abort,
  }) async {
    prefix = query.nameStartsWith;
    return LibraryPage<MediaItem>(
      items: [
        for (var i = query.offset; i < (query.offset + query.limit).clamp(0, 80); i++)
          if (movies)
            testMediaItem(
              id: 'movie-$i',
              title: 'Movie $i',
              backend: backend,
              serverId: serverId.value,
              year: 2025,
              durationMs: 7860000,
            ).copyWith(
              raw: i == 3 || i == 31
                  ? {
                      'ProviderIds': {'Imdb': i == 3 ? 'tt1234567' : 'tt7654321'},
                    }
                  : null,
              ratings: switch (i) {
                2 => const [MediaRatingSource(source: 'audience', value: 7.6)],
                3 => const [MediaRatingSource(source: 'audience', value: 6.9)],
                31 => null,
                _ => const [MediaRatingSource(source: 'imdb', value: 8.4)],
              },
            )
          else
            testMediaItem(
              id: 'artist-$i',
              backend: MediaBackend.jellyfin,
              kind: MediaKind.artist,
              title: 'Artist $i',
              serverId: serverId.value,
              serverName: serverName,
            ),
      ],
      totalCount: 80,
      offset: query.offset,
    );
  }
}

HubSectionState _rowState(WidgetTester tester, String id) =>
    tester.state<HubSectionState>(find.byWidgetPredicate((widget) => widget is HubSection && widget.hub.id == id));

String? _focusedHub() =>
    FocusManager.instance.primaryFocus?.context?.findAncestorWidgetOfExactType<HubSection>()?.hub.id;

MediaHub _recommendationHub(String id) => MediaHub(
  id: id,
  identifier: id,
  title: 'Hub $id',
  type: 'collection',
  serverId: 'server',
  libraryId: 'movies',
  size: 2,
  items: [
    for (var i = 0; i < 2; i++)
      testMediaItem(
        id: '$id-$i',
        title: '$id-$i',
        kind: MediaKind.collection,
        backend: MediaBackend.plex,
        serverId: 'server',
      ),
  ],
);

class _HubClient extends _PagedClient {
  _HubClient() : super('server');

  @override
  final Object authenticationSessionId = Object();

  @override
  MediaBackend get backend => MediaBackend.plex;

  @override
  ServerCapabilities get capabilities => ServerCapabilities.plex;

  List<MediaHub> hubs = [_recommendationHub('A'), _recommendationHub('B'), _recommendationHub('C')];
  Future<List<MediaHub>>? nextHubs;
  int libraryHubCalls = 0;
  int onDeckCalls = 0;
  final channel = _HubPushChannel();

  @override
  LibraryEventChannel createLibraryEventChannel() => channel;

  @override
  Future<LibraryPage<MediaItem>> fetchCollectionPage(
    String collectionId, {
    int? start,
    int? size,
    AbortController? abort,
    String? libraryId,
    String? libraryTitle,
  }) async => const LibraryPage(items: [], totalCount: 0);

  @override
  Future<List<MediaLibrary>> fetchLibraries() async => const [_libraryA];

  @override
  Future<List<MediaHub>> fetchLibraryHubs(
    String libraryId, {
    required String libraryName,
    int limit = defaultHubPreviewLimit,
    bool includePlaybackHubs = true,
    MediaKind? libraryKind,
    HubFetchDiagnostics? diagnostics,
  }) async {
    libraryHubCalls++;
    final pending = nextHubs;
    nextHubs = null;
    return pending == null ? List.of(hubs) : await pending;
  }

  @override
  Future<List<MediaHub>> fetchGlobalHubs({
    int limit = defaultHubPreviewLimit,
    bool includePlaybackHubs = true,
    HubFetchDiagnostics? diagnostics,
  }) async => List.of(hubs);

  @override
  Future<List<MediaItem>> fetchContinueWatching({int? count = 20, Set<String> excludedLibraryIds = const {}}) async {
    onDeckCalls++;
    return hubs.first.items;
  }
}

class _HubPushChannel implements LibraryEventChannel {
  final _events = StreamController<LibraryChangeEvent>.broadcast();

  @override
  Stream<LibraryChangeEvent> get events => _events.stream;

  void emit(LibraryChangeEvent event) => _events.add(event);

  @override
  void start() {}

  @override
  void stop() {}

  @override
  void dispose() => unawaited(_events.close());
}

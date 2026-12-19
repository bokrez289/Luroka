import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/i18n/strings.g.dart';
import 'package:luroka/media/home_layout.dart';
import 'package:luroka/media/icon_style.dart';
import 'package:luroka/media/show_detail_layout.dart';
import 'package:luroka/providers/theme_provider.dart';
import 'package:luroka/providers/home_layout_provider.dart';
import 'package:luroka/screens/settings/appearance_settings_screen.dart';
import 'package:luroka/screens/settings/performance_settings_screen.dart';
import 'package:luroka/screens/settings/theme_settings_screen.dart';
import 'package:luroka/services/settings_service.dart' hide ThemeMode;
import 'package:luroka/services/storage_service.dart';
import 'package:luroka/services/device_performance.dart';
import 'package:luroka/widgets/focusable_list_tile.dart';
import 'package:luroka/widgets/settings_workspace_scope.dart';
import 'package:luroka/widgets/tv_settings_preview.dart';
import 'package:luroka/widgets/tv_library_poster_gallery.dart';
import 'package:luroka/services/settings_service.dart' as settings show ThemeMode;
import 'package:luroka/services/supporter/supporter_mode.dart';
import 'package:luroka/services/supporter/supporter_service.dart';
import 'package:luroka/theme/mono_theme.dart';
import 'package:luroka/utils/platform_detector.dart';
import 'package:provider/provider.dart';

import '../../test_helpers/prefs.dart';

void main() {
  setUp(() async {
    resetSharedPreferencesForTest(initialAsync: const {'custom_home_design': 'classic'});
    SettingsService.resetForTesting();
    await SettingsService.getInstance();
    DevicePerformance.debugReset();
    await DevicePerformance.getInstance(override: VisualEffectsSetting.auto);
    LocaleSettings.setLocaleSync(AppLocale.en);
  });
  tearDown(DevicePerformance.debugReset);

  testWidgets('icon style picker previews and applies the chosen style', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    addTearDown(() => TvDetectionService.debugSetAppleTVOverride(null));
    final supporter = SupporterService.forTesting(availability: SupporterAvailability.hidden);
    addTearDown(supporter.dispose);
    final theme = ThemeProvider(supporter: supporter);
    addTearDown(theme.dispose);
    await tester.pumpWidget(
      ChangeNotifierProvider<ThemeProvider>.value(
        value: theme,
        child: MaterialApp(
          theme: monoTheme(MonoPalette.dark),
          home: const AppearanceSettingsScreen(section: AppearanceSettingsSection.appearance),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.iconStyles.title));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('icon-style-lucide')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('icon-style-lucide')));
    await tester.pumpAndSettle();
    expect(SettingsService.instance.read(SettingsService.iconStyle), AppIconStyle.lucide);
    await tester.tap(find.text(t.common.close));
    await tester.pumpAndSettle();
    expect(find.text(t.iconStyles.lucide), findsOneWidget);
  });

  testWidgets('TV show detail layout can be changed from Library & Cards', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    addTearDown(() => TvDetectionService.debugSetAppleTVOverride(null));
    final supporter = SupporterService.forTesting(availability: SupporterAvailability.hidden);
    addTearDown(supporter.dispose);
    final theme = ThemeProvider(supporter: supporter);
    addTearDown(theme.dispose);
    await tester.pumpWidget(
      ChangeNotifierProvider<ThemeProvider>.value(
        value: theme,
        child: MaterialApp(
          theme: monoTheme(MonoPalette.dark),
          home: const AppearanceSettingsScreen(section: AppearanceSettingsSection.library),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(SettingsService.instance.read(SettingsService.showDetailLayout), ShowDetailLayout.cinematic);
    final layout = find.text(t.showDetailLayout.title);
    await tester.ensureVisible(layout);
    await tester.pumpAndSettle();
    await tester.tap(layout);
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.showDetailLayout.compact).last);
    await tester.pumpAndSettle();
    expect(SettingsService.instance.read(SettingsService.showDetailLayout), ShowDetailLayout.compact);
  });

  testWidgets('TV poster fields follow the master switch and respect independent Browse choices', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    addTearDown(() => TvDetectionService.debugSetAppleTVOverride(null));
    tester.view.physicalSize = const Size(1280, 1800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final supporter = SupporterService.forTesting(availability: SupporterAvailability.hidden);
    addTearDown(supporter.dispose);
    final theme = ThemeProvider(supporter: supporter);
    addTearDown(theme.dispose);
    await tester.pumpWidget(
      ChangeNotifierProvider<ThemeProvider>.value(
        value: theme,
        child: MaterialApp(
          theme: monoTheme(MonoPalette.dark),
          home: const AppearanceSettingsScreen(section: AppearanceSettingsSection.library),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text(t.libraryPolish.compactTvNavigation), findsNothing);
    final tile = find.ancestor(of: find.text(t.posterDetails.title), matching: find.byType(FocusableSwitchListTile));
    expect(tester.widget<FocusableSwitchListTile>(tile).value, isTrue);
    await tester.tap(find.descendant(of: tile, matching: find.byType(Switch)));
    await tester.pumpAndSettle();
    expect(tester.widget<FocusableSwitchListTile>(tile).value, isFalse);
    expect(find.text(t.settingsRedesign.libraryLayout), findsOneWidget);
    expect(find.text(t.settingsRedesign.posterInformation), findsOneWidget);
    expect(find.text(t.settingsRedesign.libraryBehavior), findsOneWidget);
    await tester.tap(find.descendant(of: tile, matching: find.byType(Switch)));
    await tester.pumpAndSettle();
    final prefs = SettingsService.instance;
    await prefs.write(SettingsService.libraryPosterYear, true);
    for (final label in [
      t.libraries.sortLabels.title,
      t.libraries.filterCategories.year,
      t.libraries.sortLabels.runtime,
      t.libraries.sortLabels.rating,
    ]) {
      final option = find.ancestor(of: find.text(label), matching: find.byType(FocusableSwitchListTile));
      await tester.ensureVisible(option);
      await tester.tap(find.descendant(of: option, matching: find.byType(Switch)));
      await tester.pumpAndSettle();
    }
    expect(SettingsService.posterFields.map(prefs.read), everyElement(false));
    expect(prefs.read(SettingsService.libraryPosterYear), isTrue);
    expect(prefs.read(SettingsService.libraryPosterRuntime), isFalse);
  });

  testWidgets('TV library picker stepper updates the contextual preview and saves immediately', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    addTearDown(() => TvDetectionService.debugSetAppleTVOverride(null));
    final storage = (await tester.runAsync(StorageService.getInstance))!;
    final layout = HomeLayoutProvider(storage: storage, profileId: 'picker-test-profile');
    addTearDown(layout.dispose);
    final help = ValueNotifier<SettingsHelp?>(null);
    addTearDown(help.dispose);
    await tester.pumpWidget(
      ChangeNotifierProvider<HomeLayoutProvider>.value(
        value: layout,
        child: MaterialApp(
          theme: monoTheme(MonoPalette.dark),
          home: Scaffold(
            body: Row(
              children: [
                Expanded(
                  child: SettingsWorkspaceScope(
                    help: help,
                    categoryId: 'library',
                    advanced: false,
                    settingKeys: {},
                    onRegistered: (_, _, _) {},
                    child: const AppearanceSettingsScreen(section: AppearanceSettingsSection.library),
                  ),
                ),
                Expanded(
                  child: TvSettingsPreviewPanel(categoryId: 'library', help: help, pinned: true),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final stepper = find.ancestor(
      of: find.text(t.libraries.tvQuickMenu),
      matching: find.byWidgetPredicate((widget) => widget is Focus && !widget.descendantsAreFocusable),
    );
    tester.widget<Focus>(stepper.first).focusNode!.requestFocus();
    await tester.pumpAndSettle();
    expect(help.value?.settingId, 'tvLibraryLayout');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('tv_library_cinema_title')), findsOneWidget);
    expect(layout.layout.tvLibraryLayout, TvLibraryLayout.cinemaShelf);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(find.byType(TvLibraryPosterGallery), findsOneWidget);
    expect(layout.layout.tvLibraryLayout, TvLibraryLayout.posterGallery);
    await tester.tap(find.text(t.common.fullscreen));
    await tester.pumpAndSettle();
    expect(find.byType(Dialog), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.byType(Dialog), findsNothing);
  });

  testWidgets('Customize Home appears before individual Home controls', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    addTearDown(() => TvDetectionService.debugSetAppleTVOverride(null));
    tester.view.physicalSize = const Size(1280, 1800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final storage = await tester.runAsync(StorageService.getInstance);
    final layout = HomeLayoutProvider(storage: storage!, profileId: 'test-profile');
    addTearDown(layout.dispose);
    await tester.pumpWidget(
      ChangeNotifierProvider<HomeLayoutProvider>.value(
        value: layout,
        child: MaterialApp(
          theme: monoTheme(MonoPalette.dark),
          home: const AppearanceSettingsScreen(section: AppearanceSettingsSection.home),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text(t.homeLayout.title), findsOneWidget);
    expect(
      tester.getTopLeft(find.text(t.homeLayout.title)).dy,
      lessThan(tester.getTopLeft(find.text(t.downloadsRedesign.shelfSize)).dy),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('appearance screen renders every reorganized group', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1000, 3000);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    final supporter = SupporterService.forTesting(availability: SupporterAvailability.hidden);
    addTearDown(supporter.dispose);
    final theme = ThemeProvider(supporter: supporter);
    addTearDown(theme.dispose);
    await tester.pumpWidget(
      ChangeNotifierProvider<ThemeProvider>.value(
        value: theme,
        child: MaterialApp(theme: monoTheme(MonoPalette.dark), home: const AppearanceSettingsScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(t.settings.display), findsOneWidget);
    await tester.tap(find.text(t.settingsRedesign.libraryLayout));
    await tester.pumpAndSettle();
    expect(find.text(t.settings.libraryAndCards), findsOneWidget);
    expect(find.text(t.settingsRedesign.livePreview), findsOneWidget);
    await tester.tap(find.text(t.settings.homeScreen).first);
    await tester.pumpAndSettle();
    expect(find.text(t.profileSetupGuide.tabletSpotlightStyle), findsOneWidget);
    expect(find.text(t.settings.homeHeroSize), findsNothing);
    await tester.tap(find.text(t.settings.navigation).first);
    await tester.pumpAndSettle();
    final scrollable = find.byType(Scrollable).first;
    await tester.scrollUntilVisible(find.text(t.settings.liveTv), 500, scrollable: scrollable);
    expect(find.text(t.settings.liveTvDefaultFavorites), findsOneWidget);
    expect(find.text(t.settingsRedesign.showLiveTv), findsOneWidget);
    // Moved away: profile prompt and performance overlay no longer live here.
    expect(find.text(t.settings.requireProfileSelectionOnOpen), findsNothing);
    expect(find.text(t.settings.autoHidePerformanceOverlay), findsNothing);
  });

  testWidgets('low-power preset sits with visual effects and defaults off on TV', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    addTearDown(() => TvDetectionService.debugSetAppleTVOverride(null));
    final supporter = SupporterService.forTesting(availability: SupporterAvailability.hidden);
    addTearDown(supporter.dispose);
    final theme = ThemeProvider(supporter: supporter);
    addTearDown(theme.dispose);
    await tester.pumpWidget(
      TranslationProvider(
        child: ChangeNotifierProvider<ThemeProvider>.value(
          value: theme,
          child: MaterialApp(theme: monoTheme(MonoPalette.dark), home: const AppearanceSettingsScreen()),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(SettingsService.instance.read(SettingsService.visualEffects), VisualEffectsSetting.auto);
    expect(SettingsService.instance.read(SettingsService.fireStickMode), isFalse);
    expect(find.text(t.customPerformance.title), findsNothing);
    expect(find.text(t.customPerformance.detailsTitle), findsNothing);
    expect(find.text(t.customPerformance.fireStickMode), findsOneWidget);
    final switchTile = tester.widget<FocusableSwitchListTile>(
      find
          .ancestor(of: find.text(t.customPerformance.fireStickMode), matching: find.byType(FocusableSwitchListTile))
          .first,
    );
    expect(switchTile.value, isFalse);
    expect(find.text(t.settings.visualEffects), findsOneWidget);
    expect(
      tester.getTopLeft(find.text(t.settings.visualEffects)).dy,
      lessThan(tester.getTopLeft(find.text(t.customPerformance.fireStickMode)).dy),
    );
    await tester.ensureVisible(find.text(t.customPerformance.fireStickMode));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(Switch).first);
    await tester.pumpAndSettle();
    expect(SettingsService.instance.read(SettingsService.fireStickMode), isTrue);
    expect(DevicePerformance.isReduced, isTrue);
  });

  testWidgets('Android mobile exposes the preset by effects and opens the details page', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(800, 1600);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    final supporter = SupporterService.forTesting(availability: SupporterAvailability.hidden);
    addTearDown(supporter.dispose);
    final theme = ThemeProvider(supporter: supporter);
    addTearDown(theme.dispose);
    await tester.pumpWidget(
      TranslationProvider(
        child: ChangeNotifierProvider<ThemeProvider>.value(
          value: theme,
          child: MaterialApp(
            theme: monoTheme(MonoPalette.dark).copyWith(platform: TargetPlatform.android),
            home: const AppearanceSettingsScreen(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(SettingsService.instance.read(SettingsService.visualEffects), VisualEffectsSetting.auto);
    expect(SettingsService.instance.read(SettingsService.fireStickMode), isFalse);
    expect(find.text(t.settings.visualEffects), findsOneWidget);
    expect(find.text(t.customPerformance.fireStickMode), findsOneWidget);
    expect(find.text(t.customPerformance.detailsTitle), findsOneWidget);
    await tester.tap(find.text(t.customPerformance.detailsTitle));
    await tester.pumpAndSettle();
    expect(find.byType(PerformanceSettingsScreen), findsOneWidget);
    expect(find.text(t.customPerformance.title), findsOneWidget);
  });

  testWidgets('the Theme entry opens the theme picker and a pick applies live', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1000, 3000);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    final supporter = SupporterService.forTesting(availability: SupporterAvailability.free);
    addTearDown(supporter.dispose);
    final theme = ThemeProvider(supporter: supporter);
    addTearDown(theme.dispose);
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<SupporterService>.value(value: supporter),
          ChangeNotifierProvider<ThemeProvider>.value(value: theme),
        ],
        child: Consumer<ThemeProvider>(
          builder: (_, provider, _) => MaterialApp(
            theme: provider.lightTheme,
            darkTheme: provider.darkTheme,
            themeMode: provider.materialThemeMode,
            home: const AppearanceSettingsScreen(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text(t.settings.theme));
    await tester.pumpAndSettle();
    expect(find.byType(ThemeSettingsScreen), findsOneWidget);

    await tester.tap(find.text(t.settings.oledTheme));
    await tester.pumpAndSettle();

    expect(SettingsService.instance.read(SettingsService.themeMode), settings.ThemeMode.oled);
    expect(theme.themeMode, settings.ThemeMode.oled);
    final screenTheme = Theme.of(tester.element(find.byType(ThemeSettingsScreen)));
    expect(screenTheme.scaffoldBackgroundColor, MonoPalette.oled.bg);
    expect(screenTheme.colorScheme.primary, MonoPalette.oled.accent);

    await tester.pageBack();
    await tester.pumpAndSettle();
    // Back on Appearance, the entry's subtitle names the active preset.
    expect(
      find.descendant(of: find.byType(AppearanceSettingsScreen), matching: find.text(t.settings.oledTheme)),
      findsOneWidget,
    );
  });

  testWidgets('phone theme cards apply immediately while the live preview stays visible', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 640);
    addTearDown(tester.view.reset);
    TvDetectionService.debugSetAppleTVOverride(false);
    addTearDown(() => TvDetectionService.debugSetAppleTVOverride(null));
    final supporter = SupporterService.forTesting(availability: SupporterAvailability.hidden);
    addTearDown(supporter.dispose);
    final provider = ThemeProvider(supporter: supporter);
    addTearDown(provider.dispose);
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<SupporterService>.value(value: supporter),
          ChangeNotifierProvider<ThemeProvider>.value(value: provider),
        ],
        child: Consumer<ThemeProvider>(
          builder: (_, theme, _) => MaterialApp(
            theme: theme.lightTheme.copyWith(platform: TargetPlatform.android),
            darkTheme: theme.darkTheme.copyWith(platform: TargetPlatform.android),
            themeMode: theme.materialThemeMode,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(1.5)),
              child: child!,
            ),
            home: const ThemeSettingsScreen(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final preview = find.byKey(const ValueKey('mobile-mini-home-preview'));
    expect(preview, findsOneWidget);
    final sage = find.byKey(const ValueKey(settings.ThemeMode.lurokaSage));
    await tester.scrollUntilVisible(
      sage,
      300,
      scrollable: find
          .descendant(of: find.byKey(const ValueKey('mobile-theme-choices')), matching: find.byType(Scrollable))
          .first,
    );
    await tester.pumpAndSettle();
    expect(tester.getRect(preview).bottom, lessThan(640), reason: '${tester.getRect(preview)}');
    await tester.tap(sage);
    await tester.pumpAndSettle();
    expect(provider.themeMode, settings.ThemeMode.lurokaSage);
    expect(Theme.of(tester.element(preview)).scaffoldBackgroundColor, MonoPalette.lurokaSage.bg);
    expect(tester.getRect(preview).bottom, lessThan(640));
    expect(tester.takeException(), isNull);
  });

  testWidgets('TV exposes the screen-margin fit and an always-on carousel size', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    addTearDown(() => TvDetectionService.debugSetAppleTVOverride(null));
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1280, 1800);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    final supporter = SupporterService.forTesting(availability: SupporterAvailability.hidden);
    addTearDown(supporter.dispose);
    final theme = ThemeProvider(supporter: supporter);
    addTearDown(theme.dispose);
    await tester.pumpWidget(
      ChangeNotifierProvider<ThemeProvider>.value(
        value: theme,
        child: MaterialApp(theme: monoTheme(MonoPalette.dark), home: const AppearanceSettingsScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(t.tvLayout.screenMargins), findsOneWidget);
    expect(find.text(t.tvLayout.screenMarginsDefault), findsOneWidget);
    expect(find.text('8%'), findsNothing, reason: 'TV selectors show the current value rather than every option');
    await tester.tap(find.text(t.settings.homeScreen).first);
    await tester.pumpAndSettle();
    expect(find.text(t.settings.homeHeroSize), findsOneWidget);
    expect(find.text(t.settings.homeHeroSizeSmall), findsOneWidget);
  });
}

import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:provider/provider.dart';

import '../../i18n/strings.g.dart';
import '../../media/home_layout.dart';
import '../../providers/catalog_sources_provider.dart';
import '../../providers/theme_provider.dart';
import '../../providers/home_layout_provider.dart';
import '../../services/settings_service.dart' hide ThemeMode;
import '../../focus/focusable_slider.dart';
import '../../services/device_performance.dart';
import '../../utils/platform_detector.dart';
import '../../widgets/app_icon.dart';
import '../../widgets/backdrop_scrim.dart';
import '../../widgets/icon_style_picker.dart';
import '../../media/show_detail_layout.dart';
import '../../utils/error_dialog.dart';
import '../../widgets/overlay_sheet.dart';
import '../../widgets/setting_tile.dart';
import '../../widgets/appearance_workspace.dart';
import '../../widgets/settings_builder.dart';
import '../../widgets/tablet_spotlight_style_selector.dart';
import '../../widgets/settings_section.dart';
import '../../widgets/settings_page.dart';
import '../../widgets/settings_workspace_scope.dart';
import '../../widgets/tv_library_dropdown.dart';
import 'app_icon_setting.dart';
import 'settings_utils.dart';
import 'theme_settings_screen.dart';
import 'home_layout_screen.dart';
import 'performance_settings_screen.dart';

enum AppearanceSettingsSection { all, appearance, library, home }

class AppearanceSettingsScreen extends StatelessWidget {
  const AppearanceSettingsScreen({
    super.key,
    this.firstFocus,
    this.section = AppearanceSettingsSection.all,
    this.extraChildren = const [],
  });
  final FocusNode? firstFocus;
  final AppearanceSettingsSection section;
  final List<Widget> extraChildren;

  @override
  Widget build(BuildContext context) {
    // Hosts the App icon picker and the Supporter sheet it opens. Content
    // builds below the host so they find it instead of falling back to a
    // modal route, which keeps its drag handle and gives no D-pad focus on TV.
    return OverlaySheetHost(canPop: true, child: Builder(builder: _buildContent));
  }

  Widget _buildContent(BuildContext context) {
    // Nullable watch: hosts without the profile session scope (tests) simply
    // never show the Explore toggle, mirroring the tab's own visibility.
    final hasExplore = context.watch<CatalogSourcesProvider?>()?.hasAnySource ?? false;
    final tvWorkspace = PlatformDetector.isTV() && section != AppearanceSettingsSection.all;
    final workspace = SettingsWorkspaceScope.maybeOf(context);
    final categoryWorkspace = workspace != null && section != AppearanceSettingsSection.all;
    final advanced = !categoryWorkspace || workspace.advanced;
    final mobile = PlatformDetector.isMobile(context);
    final homeLayout = PlatformDetector.isTV() ? context.watch<HomeLayoutProvider?>() : null;
    final tabletSpotlight = mobile && MediaQuery.sizeOf(context).shortestSide >= 600;
    final detailLayout = SettingSelectionTile<ShowDetailLayout>(
      pref: SettingsService.showDetailLayout,
      icon: Symbols.view_list_rounded,
      title: t.showDetailLayout.title,
      subtitleBuilder: (value) =>
          value == ShowDetailLayout.cinematic ? t.showDetailLayout.cinematic : t.showDetailLayout.compact,
      options: [
        DialogOption(value: ShowDetailLayout.cinematic, title: t.showDetailLayout.cinematic),
        DialogOption(value: ShowDetailLayout.compact, title: t.showDetailLayout.compact),
      ],
    );
    final unwatchedCount = SettingSwitchTile(
      pref: SettingsService.showUnwatchedCount,
      icon: Symbols.counter_1_rounded,
      title: t.settings.showUnwatchedCount,
      subtitle: t.settings.showUnwatchedCountDescription,
    );
    final focusGlow = SettingSwitchTile(
      pref: SettingsService.focusGlow,
      icon: Symbols.lightbulb_rounded,
      title: t.settings.focusGlow,
      subtitle: t.settings.focusGlowDescription,
    );
    final appearance = SettingsGroup(
      title: t.settings.display,
      children: [
        _themeSelector(),
        if (AppIconSetting.isShown(context)) const AppIconSetting(),
        _backdropBrightnessSlider(),
        if (PlatformDetector.isTV() && !tvWorkspace) detailLayout,
        if (tvWorkspace && advanced) focusGlow,
        SettingValueBuilder(
          pref: SettingsService.iconStyle,
          builder: (context, style, _) => SettingNavigationTile(
            icon: Symbols.palette_rounded,
            title: t.iconStyles.title,
            subtitle: iconStyleLabel(style),
            settingId: SettingsService.iconStyle.key,
            onTap: () => showDialog<void>(
              context: context,
              builder: (dialogContext) => AlertDialog(
                content: SingleChildScrollView(
                  child: SettingValueBuilder(
                    pref: SettingsService.iconStyle,
                    builder: (context, value, _) => IconStylePicker(
                      value: value,
                      autofocus: true,
                      onChanged: (next) async {
                        try {
                          await SettingsService.instance.write(SettingsService.iconStyle, next);
                        } catch (_) {
                          if (dialogContext.mounted) await showErrorDialog(dialogContext, t.household.saveFailed);
                        }
                      },
                    ),
                  ),
                ),
                actions: [TextButton(onPressed: () => Navigator.pop(dialogContext), child: Text(t.common.close))],
              ),
            ),
          ),
        ),
        if (PlatformDetector.isTV())
          SettingSegmentedTile<int>(
            pref: SettingsService.tvScreenMargin,
            icon: Symbols.fit_screen_rounded,
            title: t.tvLayout.screenMargins,
            subtitle: t.tvLayout.screenMarginsDescription,
            segments: [
              for (final value in [0, 2, 3, 5, 8])
                ButtonSegment(value: value, label: Text(value == 0 ? t.tvLayout.screenMarginsDefault : '$value%')),
            ],
          ),
        if (PlatformDetector.isDesktopOS()) _desktopTextScaleSelector(),
        if (PlatformDetector.isAutomotive()) _displayScaleSelector(),
        if (PlatformDetector.isMobile(context) || PlatformDetector.isTV()) _visualEffectsSelector(context),
        if (advanced && (PlatformDetector.isMobile(context) || PlatformDetector.isTV()))
          SettingSwitchTile(
            pref: SettingsService.fireStickMode,
            icon: Symbols.speed_rounded,
            title: t.customPerformance.fireStickMode,
            subtitle: t.customPerformance.description,
          ),
        if (!PlatformDetector.isTV() && PlatformDetector.isMobile(context))
          SettingNavigationTile(
            icon: Symbols.monitor_heart_rounded,
            title: t.customPerformance.detailsTitle,
            subtitle: t.customPerformance.details,
            destinationBuilder: (_) => const PerformanceSettingsScreen(),
          ),
      ],
    );

    final library = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SettingsGroup(
          title: section == AppearanceSettingsSection.all
              ? t.settings.libraryAndCards
              : t.settingsRedesign.libraryLayout,
          children: [
            if (homeLayout?.profileId != null)
              SettingStepper(
                icon: Symbols.video_library_rounded,
                settingId: tvLibraryLayoutSettingId,
                title: t.libraries.tvLayoutTitle,
                values: TvLibraryLayout.values,
                value: homeLayout!.layout.tvLibraryLayout,
                label: tvLibraryLayoutLabel,
                onChanged: (layout) async {
                  try {
                    await homeLayout.setTvLibraryLayout(layout);
                  } catch (_) {
                    if (context.mounted) await showErrorDialog(context, t.household.saveFailed);
                  }
                },
              ),
            _densitySelector(),
            _gridSpacingSelector(),
            if (advanced) _episodePosterModeSelector(),
            if (!PlatformDetector.isTV())
              SettingSwitchTile(
                pref: SettingsService.homeEpisodeThumbnails,
                icon: Symbols.image_rounded,
                title: t.homeLayout.episodeThumbnails,
                subtitle: t.homeLayout.episodeThumbnailsDescription,
              ),
            if (advanced) _viewModeSelector(),
            if (advanced && PlatformDetector.isTV())
              SettingSwitchTile(
                pref: SettingsService.tvFullCardLayout,
                icon: Symbols.image_rounded,
                title: t.settings.tvFullCardLayout,
                subtitle: t.settings.tvFullCardLayoutDescription,
              ),
            if (advanced && PlatformDetector.isTV())
              SettingSwitchTile(
                pref: SettingsService.tvCornerSpotlightBackdrop,
                icon: Symbols.picture_in_picture_alt_rounded,
                title: t.settings.tvCornerSpotlightBackdrop,
                subtitle: t.settings.tvCornerSpotlightBackdropDescription,
              ),
            if (advanced && PlatformDetector.isTV() && !tvWorkspace) focusGlow,
          ],
        ),
        SettingsGroup(
          title: t.settingsRedesign.posterInformation,
          children: [
            SettingSwitchTile(
              pref: SettingsService.posterDetails,
              icon: Symbols.info_rounded,
              title: t.posterDetails.title,
              subtitle: t.posterDetails.description,
            ),
            SettingValueBuilder(
              pref: SettingsService.posterDetails,
              builder: (_, enabled, _) => !enabled
                  ? const SizedBox.shrink()
                  : Padding(
                      padding: const EdgeInsetsDirectional.only(start: 18),
                      child: Column(
                        children: [
                          for (final (pref, icon, label) in [
                            (SettingsService.posterTitle, Symbols.title_rounded, t.libraries.sortLabels.title),
                            (
                              SettingsService.posterYear,
                              Symbols.calendar_today_rounded,
                              t.libraries.filterCategories.year,
                            ),
                            (SettingsService.posterRuntime, Symbols.schedule_rounded, t.libraries.sortLabels.runtime),
                            (SettingsService.posterRating, Symbols.star_rounded, t.libraries.sortLabels.rating),
                          ])
                            SettingSwitchTile(pref: pref, icon: icon, title: label),
                        ],
                      ),
                    ),
            ),
            if (advanced)
              SettingSwitchTile(
                pref: SettingsService.showEpisodeNumberOnCards,
                icon: Symbols.tag_rounded,
                title: t.settings.showEpisodeNumberOnCards,
                subtitle: t.settings.showEpisodeNumberOnCardsDescription,
              ),
            if (!PlatformDetector.isTV())
              SettingSwitchTile(
                pref: SettingsService.showSeasonPostersOnTabs,
                icon: Symbols.image_rounded,
                title: t.settings.showSeasonPostersOnTabs,
                subtitle: t.settings.showSeasonPostersOnTabsDescription,
              ),
            SettingSwitchTile(
              pref: SettingsService.hideSpoilers,
              icon: Symbols.visibility_off_rounded,
              title: t.settings.hideSpoilers,
              subtitle: t.settings.hideSpoilersDescription,
            ),
            SettingSwitchTile(
              pref: SettingsService.showWatchedIndicators,
              icon: Symbols.check_circle_rounded,
              title: t.settings.showWatchedIndicators,
              subtitle: t.settings.showWatchedIndicatorsDescription,
            ),
            if (tvWorkspace) unwatchedCount,
            SettingSwitchTile(
              pref: SettingsService.catalogEpisodeInfo,
              icon: Symbols.movie_info_rounded,
              title: t.posterDetails.catalogEpisodeInfo,
              subtitle: t.posterDetails.catalogEpisodeInfoDescription,
            ),
          ],
        ),
        SettingsGroup(
          title: t.settingsRedesign.libraryBehavior,
          children: [
            if (tvWorkspace) detailLayout,
            SettingSwitchTile(
              pref: SettingsService.showThemeMusic,
              icon: Symbols.music_note_rounded,
              title: t.posterDetails.showThemeMusic,
              subtitle: t.posterDetails.showThemeMusicDescription,
            ),
          ],
        ),
      ],
    );

    final shelfSize = SettingSegmentedTile<int>(
      pref: SettingsService.homeShelfItemCount,
      icon: Symbols.view_carousel_rounded,
      title: t.downloadsRedesign.shelfSize,
      subtitle: t.downloadsRedesign.shelfSizeHint,
      segments: const [
        ButtonSegment(value: 16, label: Text('16')),
        ButtonSegment(value: 32, label: Text('32')),
        ButtonSegment(value: 48, label: Text('48')),
      ],
    );
    final home = SettingsGroup(
      title: t.settings.homeScreen,
      children: [
        if (context.watch<HomeLayoutProvider?>()?.profileId != null)
          SettingNavigationTile(
            icon: Symbols.dashboard_customize_rounded,
            title: t.homeLayout.title,
            settingId: 'customize_home',
            subtitle: t.homeLayout.description,
            onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const HomeLayoutScreen())),
          ),
        if (!tvWorkspace) shelfSize,
        SettingSwitchTile(
          pref: SettingsService.showHeroSection,
          icon: Symbols.featured_play_list_rounded,
          title: t.dashboard.showFeatured,
          subtitle: t.dashboard.showFeaturedDescription,
        ),
        if (PlatformDetector.isTV()) ...[
          SettingValueBuilder(
            pref: SettingsService.showHeroSection,
            builder: (_, enabled, _) => enabled
                ? SettingStepperTile<bool>(
                    pref: SettingsService.tvLivingSpotlight,
                    icon: Icons.movie_outlined,
                    title: t.homeLayout.tvSpotlightStyle,
                    values: const [false, true],
                    label: (living) => living ? t.homeLayout.livingSpotlight : t.homeLayout.immersiveCinema,
                  )
                : const SizedBox.shrink(),
          ),
          for (final (pref, title) in [
            (SettingsService.homeEpisodeThumbnails, t.discover.continueWatching),
            (SettingsService.tvNextUpLandscape, t.discover.nextUp),
          ])
            SettingStepperTile<bool>(
              pref: pref,
              icon: Icons.image_outlined,
              title: title,
              values: const [true, false],
              label: (wide) => wide ? t.homeLayout.landscapeCards : t.homeLayout.posterCards,
            ),
        ],
        if (PlatformDetector.isTV())
          SettingSelectionTile<bool>(
            pref: SettingsService.cinematicTvHomePreview,
            icon: Symbols.view_carousel_rounded,
            title: t.tvSettingsV2.homePreviewStyle,
            subtitleBuilder: (cinematic) =>
                cinematic ? t.showDetailLayout.cinematic : t.profileSetupGuide.spotlightClassic,
            options: [
              DialogOption(value: true, title: t.showDetailLayout.cinematic),
              DialogOption(value: false, title: t.profileSetupGuide.spotlightClassic),
            ],
          ),
        if (!mobile || (!categoryWorkspace && !tabletSpotlight)) _homeHeroSizeSelector(),
        if (mobile && !tabletSpotlight)
          SettingSelectionTile<PhoneSpotlightSize>(
            pref: SettingsService.phoneSpotlightSize,
            icon: Symbols.aspect_ratio_rounded,
            title: 'Phone spotlight size',
            subtitleBuilder: (value) => switch (value) {
              PhoneSpotlightSize.compact => t.settings.compact,
              PhoneSpotlightSize.standard => 'Standard',
              PhoneSpotlightSize.large => t.settings.homeHeroSizeLarge,
            },
            options: [
              DialogOption(value: PhoneSpotlightSize.compact, title: t.settings.compact),
              const DialogOption(value: PhoneSpotlightSize.standard, title: 'Standard'),
              DialogOption(value: PhoneSpotlightSize.large, title: t.settings.homeHeroSizeLarge),
            ],
          ),
        if (mobile && !tabletSpotlight)
          SettingSwitchTile(
            pref: SettingsService.phoneCinematicSpotlight,
            icon: Symbols.aspect_ratio_rounded,
            title: 'Cinematic phone spotlight',
            subtitle: 'Use landscape artwork instead of classic poster cards',
          ),
        if (tabletSpotlight) const TabletSpotlightStyleSelector(),
        SettingStepperTile<int>(
          pref: SettingsService.homePosterSize,
          icon: Symbols.view_carousel_rounded,
          title: 'Home poster size',
          values: const [1, 2, 3, 4, 5],
          label: (value) => switch (value) {
            1 => 'Small',
            2 => 'Medium',
            3 => 'Comfortable (default)',
            4 => 'Large',
            _ => 'Extra large',
          },
        ),
      ],
    );
    final navigation = SettingsGroup(
      title: t.settings.navigation,
      children: [
        if (tvWorkspace) ...[
          SettingSwitchTile(
            pref: SettingsService.showLiveTvTab,
            icon: Symbols.live_tv_rounded,
            title: t.settingsRedesign.showLiveTv,
            subtitle: t.settingsRedesign.showLiveTvHint,
          ),
        ],
        if (hasExplore)
          SettingSwitchTile(
            pref: SettingsService.showExploreTab,
            icon: Symbols.explore_rounded,
            title: t.settings.showExploreTab,
            subtitle: t.settings.showExploreTabDescription,
          ),
        if (PlatformDetector.shouldUseSideNavigation(context) && !PlatformDetector.isTV())
          SettingSwitchTile(
            pref: SettingsService.alwaysKeepSidebarOpen,
            icon: Symbols.dock_to_left_rounded,
            title: t.settings.alwaysKeepSidebarOpen,
            subtitle: t.settings.alwaysKeepSidebarOpenDescription,
          ),
        if (advanced && PlatformDetector.shouldUseSideNavigation(context))
          SettingSwitchTile(
            pref: SettingsService.groupLibrariesByServer,
            icon: Symbols.dns_rounded,
            title: t.settings.groupLibrariesByServer,
            subtitle: t.settings.groupLibrariesByServerDescription,
          ),
        if (!PlatformDetector.shouldUseSideNavigation(context))
          SettingSwitchTile(
            pref: SettingsService.showNavBarLabels,
            icon: Symbols.label_rounded,
            title: t.settings.showNavBarLabels,
            subtitle: t.settings.showNavBarLabelsDescription,
          ),
        if (!tvWorkspace) unwatchedCount,
      ],
    );
    final shelves = SettingsGroup(
      title: t.homeLayout.rows,
      children: [
        if (tvWorkspace) shelfSize,
        if (tvWorkspace && advanced)
          SettingSwitchTile(
            pref: SettingsService.homeSpotlightAutoRotate,
            icon: Symbols.autorenew_rounded,
            title: t.lurokaWorkspace.rotateSpotlight,
            subtitle: t.lurokaWorkspace.rotateDescription,
          ),
        if (tvWorkspace && advanced)
          SettingSegmentedTile<int>(
            pref: SettingsService.homeSpotlightInterval,
            icon: Symbols.timer_rounded,
            title: t.lurokaWorkspace.rotationInterval,
            segments: [
              for (final seconds in [12, 15, 20, 30])
                ButtonSegment(
                  value: seconds,
                  label: Text(t.settings.secondsUnit(seconds: '$seconds')),
                ),
            ],
          ),
        SettingSwitchTile(
          pref: SettingsService.groupRecentEpisodes,
          icon: Symbols.tv_rounded,
          title: 'Group recently added episodes',
          subtitle: 'Show one series poster in View all. Turn off to browse individual episodes.',
        ),
        SettingSwitchTile(
          pref: SettingsService.showRemainingEpisodes,
          icon: Symbols.format_list_numbered_rounded,
          title: 'Remaining episodes',
          subtitle: 'Show available unwatched episodes on Continue Watching cards.',
        ),
        _continueWatchingActionSelector(),
        _episodeActionSelector(),
        if (advanced)
          SettingSwitchTile(
            pref: SettingsService.useGlobalHubs,
            icon: Symbols.home_rounded,
            title: tvWorkspace ? t.tvSettingsV2.serverRecommendations : t.settings.useGlobalHubs,
            subtitle: t.settings.useGlobalHubsDescription,
          ),
        SettingSwitchTile(
          pref: SettingsService.showServerNameOnHubs,
          icon: Symbols.dns_rounded,
          title: tvWorkspace ? t.tvSettingsV2.serverNames : t.settings.showServerNameOnHubs,
          subtitle: t.settings.showServerNameOnHubsDescription,
        ),
      ],
    );

    final liveTv = SettingsGroup(
      title: t.settings.liveTv,
      children: [
        if (!tvWorkspace)
          SettingSwitchTile(
            pref: SettingsService.showLiveTvTab,
            icon: Symbols.live_tv_rounded,
            title: t.settingsRedesign.showLiveTv,
            subtitle: t.settingsRedesign.showLiveTvHint,
          ),
        SettingSwitchTile(
          pref: SettingsService.liveTvDefaultFavorites,
          icon: Symbols.star_rounded,
          title: t.settings.liveTvDefaultFavorites,
          subtitle: t.settings.liveTvDefaultFavoritesDescription,
        ),
      ],
    );
    final homeGroups = tvWorkspace
        ? [home, navigation, shelves, liveTv]
        : [
            SettingsGroup(title: home.title, children: [...home.children, ...shelves.children]),
            navigation,
            liveTv,
          ];
    final allGroups = [appearance, library, ...homeGroups];
    if (section == AppearanceSettingsSection.all) {
      return AppearanceWorkspace(firstFocus: firstFocus, groups: allGroups);
    }
    final selected = switch (section) {
      AppearanceSettingsSection.appearance => [appearance],
      AppearanceSettingsSection.library => [library],
      AppearanceSettingsSection.home => homeGroups,
      AppearanceSettingsSection.all => allGroups,
    };
    return SettingsPage(title: Text(t.settings.appearance), children: [...selected, ...extraChildren]);
  }

  // Opens the theme picker; the subtitle and icon follow the theme on screen,
  // which is the device's default theme while a stored Supporter theme is
  // locked.
  Widget _themeSelector() {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, _) {
        return SettingNavigationTile(
          icon: themeProvider.themeModeIcon,
          title: t.settings.theme,
          settingId: SettingsService.themeMode.key,
          subtitle: themeModeLabel(themeProvider.themeMode),
          destinationBuilder: (_) => const ThemeSettingsScreen(),
        );
      },
    );
  }

  // Same label-row-plus-control layout as SegmentedSetting so slider and
  // button-group tiles read as one family inside a SettingsGroup.
  Widget _densitySelector() {
    if (PlatformDetector.isTV()) {
      return SettingStepperTile<int>(
        pref: SettingsService.libraryDensity,
        icon: Symbols.grid_view_rounded,
        title: section == AppearanceSettingsSection.library ? t.tvSettingsV2.posterSize : t.settings.libraryDensity,
        values: const [1, 2, 3, 4, 5],
        label: (value) => '$value / 5',
      );
    }
    return WorkspaceSettingRow(
      settingId: SettingsService.libraryDensity.key,
      title: t.settings.libraryDensity,
      description: '',
      child: SettingValueBuilder<int>(
        pref: SettingsService.libraryDensity,
        builder: (context, density, _) {
          final theme = Theme.of(context);
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Row(
                  children: [
                    const AppIcon(Symbols.grid_view_rounded, fill: 1),
                    const SizedBox(width: 16),
                    Expanded(child: Text(t.settings.libraryDensity, style: settingsOptionTitleStyle(context))),
                  ],
                ),
                const SizedBox(height: 12),
                FocusableSlider(
                  value: density.toDouble(),
                  min: 1,
                  max: 5,
                  divisions: 4,
                  onChanged: (v) => SettingsService.instance.write(SettingsService.libraryDensity, v.round()),
                ),
                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Text(t.settings.compact, style: theme.textTheme.bodySmall),
                    Text(t.settings.comfortable, style: theme.textTheme.bodySmall),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _backdropBrightnessSlider() => WorkspaceSettingRow(
    settingId: SettingsService.backdropBrightness.key,
    title: t.settings.backdropBrightness,
    description: t.settings.backdropBrightnessDescription,
    child: SettingValueBuilder<int>(
      pref: SettingsService.backdropBrightness,
      builder: (context, value, _) {
        final brightness = value.clamp(BackdropScrim.minBrightness, BackdropScrim.maxBrightness);
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const AppIcon(Symbols.brightness_6_rounded),
                  const SizedBox(width: 16),
                  Expanded(child: Text(t.settings.backdropBrightness, style: settingsOptionTitleStyle(context))),
                  Text('$brightness%'),
                ],
              ),
              Text(t.settings.backdropBrightnessDescription, style: Theme.of(context).textTheme.bodySmall),
              Semantics(
                label: t.settings.backdropBrightness,
                child: FocusableSlider(
                  key: const ValueKey('backdrop-brightness-slider'),
                  min: BackdropScrim.minBrightness.toDouble(),
                  max: BackdropScrim.maxBrightness.toDouble(),
                  divisions: 10,
                  value: brightness.toDouble(),
                  onChanged: (next) => SettingsService.instance.write(SettingsService.backdropBrightness, next.round()),
                ),
              ),
            ],
          ),
        );
      },
    ),
  );

  Widget _desktopTextScaleSelector() {
    return SettingValueBuilder<double>(
      pref: SettingsService.desktopTextScale,
      builder: (context, scale, _) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Row(
                children: [
                  const AppIcon(Symbols.format_size_rounded, fill: 1),
                  const SizedBox(width: 16),
                  Text(t.settings.desktopTextSize, style: settingsOptionTitleStyle(context)),
                  const Spacer(),
                  Text('${(scale * 100).round()}%', style: Theme.of(context).textTheme.bodyMedium),
                ],
              ),
              const SizedBox(height: 12),
              FocusableSlider(
                value: scale,
                min: DesktopTextScale.min,
                max: DesktopTextScale.max,
                divisions: 14,
                onChanged: (value) => SettingsService.instance.write(SettingsService.desktopTextScale, value),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _displayScaleSelector() {
    return SettingValueBuilder<double>(
      pref: SettingsService.automotiveUiScale,
      builder: (context, scale, _) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Row(
                children: [
                  const AppIcon(Symbols.format_size_rounded, fill: 1),
                  const SizedBox(width: 16),
                  Text(t.settings.displayScale, style: settingsOptionTitleStyle(context)),
                  const Spacer(),
                  Text('${scale.toStringAsFixed(2)}×', style: Theme.of(context).textTheme.bodyMedium),
                ],
              ),
              const SizedBox(height: 12),
              FocusableSlider(
                value: scale,
                min: AutomotiveUiScale.min,
                max: AutomotiveUiScale.max,
                divisions: 20,
                onChanged: (value) => SettingsService.instance.write(SettingsService.automotiveUiScale, value),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _viewModeSelector() => SettingSegmentedTile<ViewMode>(
    pref: SettingsService.viewMode,
    icon: Symbols.view_list_rounded,
    title: t.settings.viewMode,
    segments: [
      ButtonSegment(value: ViewMode.grid, label: Text(t.settings.gridView)),
      ButtonSegment(value: ViewMode.list, label: Text(t.settings.listView)),
    ],
  );

  Widget _gridSpacingSelector() => SettingSegmentedTile<GridSpacing>(
    pref: SettingsService.gridSpacing,
    icon: Symbols.padding_rounded,
    title: t.settings.gridSpacing,
    segments: [
      ButtonSegment(value: GridSpacing.tight, label: Text(t.settings.gridSpacingTight)),
      ButtonSegment(value: GridSpacing.normal, label: Text(t.settings.gridSpacingNormal)),
      ButtonSegment(value: GridSpacing.spacious, label: Text(t.settings.gridSpacingSpacious)),
    ],
  );

  Widget _homeHeroSizeSelector() => SettingSegmentedTile<HomeHeroSize>(
    pref: SettingsService.homeHeroSize,
    icon: Symbols.aspect_ratio_rounded,
    title: t.settings.homeHeroSize,
    segments: [
      ButtonSegment(value: HomeHeroSize.compact, label: Text(t.settings.compact)),
      ButtonSegment(value: HomeHeroSize.small, label: Text(t.settings.homeHeroSizeSmall)),
      ButtonSegment(value: HomeHeroSize.medium, label: Text(t.settings.homeHeroSizeMedium)),
      ButtonSegment(value: HomeHeroSize.large, label: Text(t.settings.homeHeroSizeLarge)),
    ],
  );

  Widget _episodePosterModeSelector() => SettingSegmentedTile<EpisodePosterMode>(
    pref: SettingsService.episodePosterMode,
    icon: Symbols.image_rounded,
    title: t.settings.episodePosterMode,
    segments: [
      ButtonSegment(value: EpisodePosterMode.seriesPoster, label: Text(t.settings.seriesPoster)),
      ButtonSegment(value: EpisodePosterMode.seasonPoster, label: Text(t.settings.seasonPoster)),
      ButtonSegment(value: EpisodePosterMode.episodeThumbnail, label: Text(t.settings.episodeThumbnail)),
    ],
  );

  Widget _continueWatchingActionSelector() => SettingSegmentedTile<ContinueWatchingAction>(
    pref: SettingsService.continueWatchingAction,
    icon: Symbols.play_circle_rounded,
    title: t.settings.continueWatchingAction,
    segments: [
      ButtonSegment(value: ContinueWatchingAction.play, label: Text(t.settings.continueWatchingPlay)),
      ButtonSegment(value: ContinueWatchingAction.details, label: Text(t.settings.continueWatchingDetails)),
    ],
  );

  Widget _episodeActionSelector() => SettingSegmentedTile<EpisodeAction>(
    pref: SettingsService.episodeAction,
    icon: Symbols.tv_rounded,
    title: t.settings.episodeAction,
    segments: [
      ButtonSegment(value: EpisodeAction.play, label: Text(t.settings.episodePlay)),
      ButtonSegment(value: EpisodeAction.details, label: Text(t.settings.episodeDetails)),
    ],
  );

  String _visualEffectsLabel(VisualEffectsSetting value) => switch (value) {
    VisualEffectsSetting.auto => t.settings.visualEffectsAuto,
    VisualEffectsSetting.full => t.settings.visualEffectsFull,
    VisualEffectsSetting.reduced => t.settings.visualEffectsReduced,
  };

  Widget _visualEffectsSelector(BuildContext context) => SettingSelectionTile<VisualEffectsSetting>(
    pref: SettingsService.visualEffects,
    icon: Symbols.animation_rounded,
    title: t.settings.visualEffects,
    subtitleBuilder: _visualEffectsLabel,
    options: [
      DialogOption(
        value: VisualEffectsSetting.auto,
        title: t.settings.visualEffectsAuto,
        subtitle: t.settings.visualEffectsAutoDescription,
      ),
      DialogOption(value: VisualEffectsSetting.full, title: t.settings.visualEffectsFull),
      DialogOption(
        value: VisualEffectsSetting.reduced,
        title: t.settings.visualEffectsReduced,
        subtitle: t.settings.visualEffectsReducedDescription,
      ),
    ],
  );
}

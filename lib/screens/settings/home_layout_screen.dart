import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:provider/provider.dart';

import '../../focus/key_event_utils.dart';
import '../../focus/dpad_navigator.dart';
import '../../i18n/strings.g.dart';
import '../../media/home_layout.dart';
import '../../media/home_catalog_rows.dart';
import '../../media/media_hub.dart';
import '../../providers/catalog_sources_provider.dart';
import '../../providers/discover_provider.dart';
import '../../providers/home_layout_provider.dart';
import '../../providers/studios_provider.dart';
import '../../utils/dialogs.dart';
import '../../utils/error_dialog.dart';
import '../../utils/scroll_utils.dart';
import '../../widgets/luroka_mark.dart';
import '../../widgets/app_menu.dart';
import '../../widgets/focusable_list_tile.dart';
import '../../widgets/settings_surface.dart';
import '../../widgets/tablet_spotlight_style_selector.dart';
import '../../widgets/settings_section.dart';
import '../../widgets/setting_tile.dart';
import '../../widgets/mobile_settings_preview.dart';
import '../../utils/platform_detector.dart';
import '../../widgets/settings_workspace_scope.dart';
import '../../widgets/tv_settings_chrome.dart';
import '../../services/settings_service.dart';
import '../../services/kids_profile_service.dart';
import 'settings_utils.dart';
import 'source_libraries_screen.dart';
import 'studio_preferences_screen.dart';
import '../../profiles/active_profile_provider.dart';
import '../../profiles/profile_avatar.dart';
import '../mdblist_shelves_screen.dart';
import '../../media/ids.dart';
import '../../media/library_query.dart';
import '../../media/media_item.dart';
import '../../media/media_kind.dart';
import '../../media/media_item_types.dart';
import '../../providers/libraries_provider.dart';
import '../../providers/hidden_libraries_provider.dart';
import '../../utils/provider_extensions.dart';
import '../../widgets/expanded_settings_preview.dart';
import '../../widgets/live_home_preview.dart';
import '../../widgets/optimized_media_image.dart';
import '../../widgets/settings_builder.dart';

part 'mobile_home_editor.dart';
part 'wide_home_editor.dart';

/// Row actions use the same focusable menu on touch and D-pad. Reordering
/// doesn't rely on dragging, which is unavailable on a Fire Stick remote.
class HomeLayoutScreen extends StatefulWidget {
  const HomeLayoutScreen({super.key});

  @override
  State<HomeLayoutScreen> createState() => _HomeLayoutScreenState();
}

class _HomeLayoutScreenState extends State<HomeLayoutScreen> {
  final _searchFocus = FocusNode();
  final _addFocus = FocusNode();
  FocusNode? _returnFocus;
  bool _inspecting = false;
  int? _moving;
  double? _panelWidth;
  bool get _remote => PlatformDetector.isTV() && !PlatformDetector.isDesktopOS();
  bool _saving = false;
  HomeLayout? _undo;
  int _tab = 0;
  String? _selected;
  String _query = '';
  bool _hiddenExpanded = false;
  final _search = TextEditingController();
  void _update(VoidCallback change) => setState(change);

  @override
  void dispose() {
    _search.dispose();
    _searchFocus.dispose();
    _addFocus.dispose();
    super.dispose();
  }

  Future<void> _save(Future<void> Function() operation, {bool undoable = true}) async {
    if (_saving) return;
    final provider = context.read<HomeLayoutProvider>();
    final before = provider.layout;
    setState(() => _saving = true);
    try {
      await operation();
      if (mounted && !identical(provider.layout, before)) _undo = undoable ? before : null;
    } catch (_) {
      if (mounted) await showErrorDialog(context, t.homeLayout.saveFailed);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _editRow(MediaHub hub, List<MediaHub> rows) async {
    final provider = context.read<HomeLayoutProvider>();
    final key = homeRowKey(hub);
    final index = rows.indexOf(hub);
    final hidden = provider.layout.isHidden(hub);
    final action = await showAdaptiveAppMenu<String>(
      context,
      title: hub.title,
      position: Offset(MediaQuery.sizeOf(context).width / 2, MediaQuery.sizeOf(context).height / 3),
      focusFirstItem: true,
      entries: [
        AppMenuItem(
          value: 'visibility',
          icon: hidden ? Symbols.visibility_rounded : Symbols.visibility_off_rounded,
          label: hidden ? t.homeLayout.showRow : t.homeLayout.hideRow,
        ),
        if (index > 0) ...[
          AppMenuItem(value: 'top', icon: Icons.vertical_align_top_rounded, label: t.homeLayout.moveToTop),
          AppMenuItem(value: 'up', icon: Symbols.arrow_upward_rounded, label: t.homeLayout.moveUp),
        ],
        if (index < rows.length - 1)
          AppMenuItem(value: 'down', icon: Symbols.arrow_downward_rounded, label: t.homeLayout.moveDown),
        if (index >= 0 && index < rows.length - 1)
          AppMenuItem(value: 'bottom', icon: Icons.vertical_align_bottom, label: t.homeLayout.moveToBottom),
      ],
    );
    if (!mounted || action == null) return;
    await _save(
      () => switch (action) {
        'visibility' => provider.setHidden(key, !hidden),
        'top' => provider.moveRowToTop(rows, key),
        'up' => provider.moveRow(rows, key, -1),
        'down' => provider.moveRow(rows, key, 1),
        'bottom' => provider.moveRow(rows, key, rows.length - 1 - index),
        _ => Future.value(),
      },
    );
  }

  Future<void> _reset() async {
    final provider = context.read<HomeLayoutProvider>();
    if (await showConfirmDialog(
          context,
          title: t.homeLayout.reset,
          message: t.homeLayout.resetDescription,
          confirmText: t.homeLayout.reset,
        ) &&
        mounted) {
      await _save(provider.resetRows);
    }
  }

  Future<void> _editProgressLayout() async {
    final provider = context.read<HomeLayoutProvider>();
    final current = provider.layout.splitContinueWatching;
    final selected = await showAdaptiveAppMenu<bool>(
      context,
      title: t.homeLayout.progressLayout,
      position: Offset(MediaQuery.sizeOf(context).width / 2, MediaQuery.sizeOf(context).height / 3),
      focusFirstItem: true,
      entries: [
        AppMenuItem(value: false, label: t.homeLayout.progressCombined, selected: !current),
        AppMenuItem(
          value: true,
          label: t.homeLayout.progressSeparate,
          subtitle: PlatformDetector.isTV() ? t.homeLayout.progressDescription : null,
          selected: current,
        ),
      ],
    );
    if (mounted && selected != null && selected != current) {
      await _save(() => provider.setSplitContinueWatching(selected, reveal: true));
    }
  }

  Future<void> _editUpcoming() async {
    final provider = context.read<HomeLayoutProvider>();
    final layout = provider.layout;
    final selected = await showAdaptiveAppMenu<String>(
      context,
      title: t.homeLayout.upcomingEpisodes,
      position: Offset(MediaQuery.sizeOf(context).width / 2, MediaQuery.sizeOf(context).height / 3),
      focusFirstItem: true,
      entries: [
        if (PlatformDetector.isTV()) AppMenuHeader(child: Text(t.homeLayout.upcomingHint, maxLines: 4)),
        AppMenuItem(value: 'off', label: t.homeLayout.upcomingOff, selected: !layout.upcomingEpisodesEnabled),
        for (final source in UpcomingEpisodesSource.values)
          AppMenuItem(
            value: source.name,
            selected: layout.upcomingEpisodesEnabled && layout.upcomingEpisodesSource == source,
            label: switch (source) {
              UpcomingEpisodesSource.favorites => t.homeLayout.upcomingFavorites,
              UpcomingEpisodesSource.previouslyWatched => t.homeLayout.upcomingWatched,
              UpcomingEpisodesSource.both => t.homeLayout.upcomingBoth,
              UpcomingEpisodesSource.watchedFavorites => t.homeLayout.upcomingWatchedFavorites,
            },
          ),
      ],
    );
    if (!mounted || selected == null) return;
    await _save(
      () => selected == 'off'
          ? provider.setUpcomingEpisodes(enabled: false)
          : provider.setUpcomingEpisodes(
              enabled: true,
              reveal: true,
              source: UpcomingEpisodesSource.values.firstWhere((value) => value.name == selected),
            ),
    );
  }

  Future<void> _editHiddenUpcoming() async {
    final provider = context.read<HomeLayoutProvider>();
    final hidden = provider.layout.hiddenUpcoming;
    final key = await showAdaptiveAppMenu<String>(
      context,
      title: t.homeLayout.hiddenUpcoming,
      focusFirstItem: true,
      position: MediaQuery.sizeOf(context).center(Offset.zero),
      entries: [
        if (hidden.isEmpty) ...[
          AppMenuHeader(label: t.homeLayout.noHiddenUpcoming),
          AppMenuItem(value: '', label: t.common.close),
        ],
        for (final entry in hidden.entries)
          AppMenuItem(value: entry.key, label: '${t.seerr.restoreRequest} · ${entry.value}'),
      ],
    );
    if (mounted && key != null && hidden.containsKey(key)) {
      await _save(() => provider.setUpcomingHidden(key));
    }
  }

  String _spotlightSourceLabel(HomeSpotlightSource source) => switch (source) {
    HomeSpotlightSource.forYou => t.homeLayout.spotlightForYou,
    HomeSpotlightSource.trending => t.homeLayout.spotlightTrending,
    HomeSpotlightSource.continueWatching => t.homeLayout.spotlightContinue,
  };

  String _spotlightSourceDescription(HomeSpotlightSource source) => switch (source) {
    HomeSpotlightSource.forYou => t.homeLayout.spotlightForYouDescription,
    HomeSpotlightSource.trending => t.homeLayout.spotlightTrendingDescription,
    HomeSpotlightSource.continueWatching => t.homeLayout.spotlightContinueDescription,
  };

  Future<void> _editSpotlightSource() async {
    final provider = context.read<HomeLayoutProvider>();
    final current = provider.layout.spotlightSource;
    final selected = await showAdaptiveAppMenu<HomeSpotlightSource>(
      context,
      title: t.homeLayout.spotlightSource,
      position: Offset(MediaQuery.sizeOf(context).width / 2, MediaQuery.sizeOf(context).height / 3),
      focusFirstItem: true,
      entries: [
        for (final source in HomeSpotlightSource.values)
          AppMenuItem(
            value: source,
            label: _spotlightSourceLabel(source),
            subtitle: _spotlightSourceDescription(source),
            selected: source == current,
          ),
      ],
    );
    if (mounted && selected != null && selected != current) {
      await _save(() => provider.setSpotlightSource(selected));
    }
  }

  @override
  Widget build(BuildContext context) {
    final tv = PlatformDetector.isTV();
    final workspace = SettingsWorkspaceScope.maybeOf(context);
    final provider = context.watch<HomeLayoutProvider>();
    final discover = context.watch<DiscoverProvider>();
    final catalogs = context.watch<CatalogSourcesProvider?>();
    final available = buildHomeRows(
      hubs: [
        ...discover.hubs,
        if (!KidsProfileService.instance.isActiveKids)
          ...provider.layout.mixes(discover.hubs, discover.onDeck, choices: true),
        if (!KidsProfileService.instance.isActiveKids) ...homeCatalogChoices(catalogs?.discoverySource),
        if (!KidsProfileService.instance.isActiveKids) ...homeMdblistChoices(provider.layout),
      ],
      onDeck: discover.onDeck.where((item) => !provider.layout.isProgressHidden(item)).toList(),
      pins: provider.layout.pins,
      continueWatchingTitle: t.discover.continueWatching,
      pinnedTitle: t.homeLayout.pinnedCollections,
      studios: provider.layout
          .arrangeStudios(context.watch<StudiosProvider?>()?.groups ?? const <StudioGroup>[], (group) => group.key)
          .map((group) => group.homeItem)
          .toList(),
      studiosTitle: t.studios.title,
      splitContinueWatching: provider.layout.splitContinueWatching,
      nextUpTitle: t.discover.nextUp,
      includeEmpty: true,
      includeUpcomingPlaceholder: provider.layout.upcomingEpisodesEnabled,
      upcomingTitle: t.homeLayout.upcomingEpisodes,
    );
    final rows = provider.layout.arrange(available, includeHidden: true);
    // Duplicate server rows share presentation preferences; edit each identity once.
    final seen = <String>{};
    final uniqueRows = rows.where((row) {
      if (KidsProfileService.instance.isActiveKids &&
          [homeStudiosId, homePinnedCollectionsId, homeUpcomingEpisodesId].contains(row.id)) {
        return false;
      }
      return seen.add(homeRowKey(row));
    }).toList();
    final homeOptions = <Widget>[
      if (!KidsProfileService.instance.isActiveKids)
        SettingNavigationTile(
          key: const ValueKey('home-upcoming-episodes'),
          icon: Symbols.event_upcoming_rounded,
          title: t.homeLayout.upcomingEpisodes,
          subtitle: provider.layout.upcomingEpisodesEnabled
              ? switch (provider.layout.upcomingEpisodesSource) {
                  UpcomingEpisodesSource.favorites => t.homeLayout.upcomingFavorites,
                  UpcomingEpisodesSource.previouslyWatched => t.homeLayout.upcomingWatched,
                  UpcomingEpisodesSource.both => t.homeLayout.upcomingBoth,
                  UpcomingEpisodesSource.watchedFavorites => t.homeLayout.upcomingWatchedFavorites,
                }
              : t.homeLayout.upcomingOff,
          onTap: _saving ? () {} : _editUpcoming,
        ),
      if (!KidsProfileService.instance.isActiveKids && provider.layout.upcomingEpisodesEnabled)
        SettingNavigationTile(
          key: const ValueKey('home-hidden-upcoming-shows'),
          icon: Symbols.visibility_off_rounded,
          title: t.homeLayout.hiddenUpcoming,
          onTap: _saving ? () {} : _editHiddenUpcoming,
        ),
      SettingNavigationTile(
        key: const ValueKey('home-studios'),
        icon: Symbols.movie_rounded,
        title: t.homeLayout.manageStudios,
        subtitle: tv ? null : t.homeLayout.manageStudiosDescription,
        destinationBuilder: (_) => const StudioPreferencesScreen(),
      ),
      SettingNavigationTile(
        key: const ValueKey('home-libraries'),
        icon: Symbols.video_library_rounded,
        title: t.sourceLibraries.title,
        subtitle: tv ? null : t.sourceLibraries.description,
        onTap: () {
          final id = context.read<ActiveProfileProvider>().activeId;
          if (id != null) {
            TvSettingsNavigation.push(context, (_) => SourceLibrariesScreen(profileId: id), t.sourceLibraries.title);
          }
        },
      ),
      SettingNavigationTile(
        key: const ValueKey('home-progress-layout'),
        icon: Symbols.view_agenda_rounded,
        title: t.homeLayout.progressLayout,
        subtitle: provider.layout.splitContinueWatching ? t.homeLayout.progressSeparate : t.homeLayout.progressCombined,
        onTap: _saving ? () {} : _editProgressLayout,
      ),
      if (!KidsProfileService.instance.isActiveKids)
        SettingNavigationTile(
          key: const ValueKey('home-spotlight-source'),
          icon: Symbols.view_carousel_rounded,
          title: t.homeLayout.spotlightSource,
          subtitle: _spotlightSourceLabel(provider.layout.spotlightSource),
          onTap: _saving ? () {} : _editSpotlightSource,
        ),
    ];
    final spotlight = SettingsGroup(
      title: t.lurokaWorkspace.spotlight,
      children: [
        if (PlatformDetector.isTV())
          SettingSelectionTile<HomeHeroSize>(
            pref: SettingsService.homeHeroSize,
            icon: Symbols.aspect_ratio_rounded,
            title: t.settings.homeHeroSize,
            subtitleBuilder: (value) => switch (value) {
              HomeHeroSize.compact => 'Compact',
              HomeHeroSize.small => t.settings.homeHeroSizeSmall,
              HomeHeroSize.medium => t.settings.homeHeroSizeMedium,
              HomeHeroSize.large => t.settings.homeHeroSizeLarge,
            },
            options: [
              const DialogOption(value: HomeHeroSize.compact, title: 'Compact'),
              DialogOption(value: HomeHeroSize.small, title: t.settings.homeHeroSizeSmall),
              DialogOption(value: HomeHeroSize.medium, title: t.settings.homeHeroSizeMedium),
              DialogOption(value: HomeHeroSize.large, title: t.settings.homeHeroSizeLarge),
            ],
          ),
        if (PlatformDetector.isMobile(context) && MediaQuery.sizeOf(context).shortestSide < 600)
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
        if (PlatformDetector.isMobile(context) && MediaQuery.sizeOf(context).shortestSide < 600)
          SettingSwitchTile(
            pref: SettingsService.phoneCinematicSpotlight,
            icon: Symbols.aspect_ratio_rounded,
            title: 'Cinematic phone spotlight',
            subtitle: 'Use landscape artwork instead of classic poster cards',
          ),
        if (PlatformDetector.isMobile(context) && MediaQuery.sizeOf(context).shortestSide >= 600)
          const TabletSpotlightStyleSelector(),
        SettingSwitchTile(
          pref: SettingsService.showHeroSection,
          icon: Symbols.view_carousel_rounded,
          title: t.dashboard.showFeatured,
          subtitle: t.dashboard.showFeaturedDescription,
        ),
        SettingSwitchTile(
          pref: SettingsService.homeSpotlightAutoRotate,
          icon: Symbols.autorenew_rounded,
          title: t.lurokaWorkspace.rotateSpotlight,
          subtitle: t.lurokaWorkspace.rotateDescription,
        ),
        SettingsBuilder(
          prefs: const [SettingsService.homeSpotlightAutoRotate],
          builder: (_) => !tv && !SettingsService.instance.read<bool>(SettingsService.homeSpotlightAutoRotate)
              ? const SizedBox.shrink()
              : SettingSelectionTile<int>(
                  pref: SettingsService.homeSpotlightInterval,
                  icon: Symbols.timer_rounded,
                  title: t.lurokaWorkspace.rotationInterval,
                  subtitleBuilder: (value) => t.settings.secondsUnit(seconds: '$value'),
                  options: [
                    for (final seconds in [12, 15, 20, 30])
                      DialogOption(
                        value: seconds,
                        title: t.settings.secondsUnit(seconds: '$seconds'),
                      ),
                  ],
                ),
        ),
      ],
    );
    return _editor(provider, uniqueRows, homeOptions, spotlight, workspace != null);
  }
}

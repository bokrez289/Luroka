import 'dart:async';
import '../../providers/discover_provider.dart';
import '../../providers/multi_server_provider.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../widgets/tv_edge_menu.dart';
import 'package:provider/provider.dart';

import '../../focus/focusable_button.dart';
import '../../focus/key_event_utils.dart';
import '../../i18n/strings.g.dart';
import '../../media/home_layout.dart';
import '../../media/ids.dart';
import '../../media/library_query.dart';
import '../../media/media_item.dart';
import '../../media/media_kind.dart';
import '../../media/show_detail_layout.dart';
import '../../profiles/active_profile_provider.dart';
import '../../providers/home_layout_provider.dart';
import '../../providers/hidden_libraries_provider.dart';
import '../../providers/libraries_provider.dart';
import '../../providers/theme_provider.dart';
import '../../services/profile_appearance_service.dart';
import '../../services/settings_service.dart' as settings;
import '../../theme/mono_theme.dart';
import '../../utils/error_dialog.dart';
import '../../utils/platform_detector.dart';
import '../../widgets/focusable_list_tile.dart';
import '../../widgets/live_home_preview.dart';
import '../../widgets/device_preview_frame.dart';
import '../../widgets/expanded_settings_preview.dart';
import '../../widgets/settings_preview_thumbnail.dart';
import '../../widgets/settings_surface.dart';
import '../../widgets/setting_tile.dart';
import '../../widgets/tv_settings_chrome.dart';
import '../../widgets/tv_library_dropdown.dart';
import '../../widgets/tv_library_layout_preview.dart';
import '../../widgets/palette_swatch.dart';
import '../media_detail_screen.dart';
import '../settings/settings_utils.dart';
import '../settings/studio_preferences_screen.dart';

/// Optional, device-local customization shown only to newly created profiles.
class ProfileSetupGuideScreen extends StatefulWidget {
  const ProfileSetupGuideScreen({super.key, required this.profileId});
  final String profileId;

  @override
  State<ProfileSetupGuideScreen> createState() => _ProfileSetupGuideScreenState();
}

class _ProfileSetupGuideScreenState extends State<ProfileSetupGuideScreen> {
  late final settings.SettingsService _settings;
  late final ActiveProfileProvider _active;
  late final HomeLayoutProvider _home;
  late final int _ownerGeneration;
  late final settings.ThemeMode _initialTheme;
  late final bool _initialPosterDetails;
  late final bool _initialThemeMusic;
  late final bool _initialShowSpotlight;
  late final HomeSpotlightSource _initialSpotlight;
  late final bool _initialSplit;
  late final bool _initialEpisodeThumbnails;
  late final bool _initialLivingSpotlight;
  late final bool _initialNextUpLandscape;
  late bool _livingSpotlight;
  late bool _nextUpLandscape;
  String? _previewChoice;
  late final ShowDetailLayout _initialShowLayout;
  late final TvLibraryLayout _initialLibraryLayout;
  late TvLibraryLayout _libraryLayout;
  late HomeLayout _studioDraft;
  bool _studiosEdited = false;
  late settings.ThemeMode _theme;
  late bool _posterDetails;
  late bool _themeMusic;
  late bool _showSpotlight;
  late HomeSpotlightSource _spotlight;
  late bool _cinematic, _initialCinematic;
  late bool _tvCinematic, _initialTvCinematic;
  bool _previewHomeStyle = false;
  late bool _marquee, _initialMarquee;
  late bool _tonightPicks, _initialTonightPicks;
  late bool _split;
  late bool _episodeThumbnails;
  late ShowDetailLayout _showLayout;
  bool _previewShowLayout = false;
  bool _previewLibraryPicker = false;
  bool _previewPosters = false;
  late bool _edgeMenu, _initialEdgeMenu;
  bool _previewEdgeMenu = false;
  MediaItem? _previewShow;
  bool _loadingPreviewShow = false;
  bool _initialized = false;
  bool _moreThemes = false;
  bool _busy = false;
  int _page = 0;
  final FocusNode _pageStart = FocusNode(debugLabel: 'guide_page_start');
  final ScrollController _formScroll = ScrollController();

  @override
  void dispose() {
    _pageStart.dispose();
    _formScroll.dispose();
    super.dispose();
  }

  void _showPage(int page) {
    if (_formScroll.hasClients) _formScroll.jumpTo(0);
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() {
      _page = page;
      _previewShowLayout = false;
      _previewLibraryPicker = false;
      _previewEdgeMenu = false;
      _previewPosters = false;
      _previewHomeStyle = false;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _pageStart.requestFocus();
      if (_formScroll.hasClients) _formScroll.jumpTo(0);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;
    _settings = settings.SettingsService.instance;
    _active = context.read<ActiveProfileProvider>();
    _home = context.read<HomeLayoutProvider>();
    _ownerGeneration = _active.committedIdentityGeneration;
    _theme = _initialTheme = _settings.readForProfile(widget.profileId, settings.SettingsService.themeMode);
    _edgeMenu = _initialEdgeMenu = _settings.readForProfile(widget.profileId, settings.SettingsService.tvEdgeMenu);
    _posterDetails = _initialPosterDetails = _settings.readForProfile(
      widget.profileId,
      settings.SettingsService.posterDetails,
    );
    _themeMusic = _initialThemeMusic = _settings.readForProfile(
      widget.profileId,
      settings.SettingsService.showThemeMusic,
    );
    _showSpotlight = _initialShowSpotlight = _settings.readForProfile(
      widget.profileId,
      settings.SettingsService.showHeroSection,
    );
    _spotlight = _initialSpotlight = _home.layout.spotlightSource;
    _cinematic = _initialCinematic = _settings.readForProfile(
      widget.profileId,
      settings.SettingsService.phoneCinematicSpotlight,
    );
    _tvCinematic = _initialTvCinematic = _settings.readForProfile(
      widget.profileId,
      settings.SettingsService.cinematicTvHomePreview,
    );
    _marquee = _initialMarquee = _settings.readForProfile(widget.profileId, settings.SettingsService.tabletMarquee);
    _tonightPicks = _initialTonightPicks = _settings.readForProfile(
      widget.profileId,
      settings.SettingsService.tabletTonightPicks,
    );
    _split = _initialSplit = _home.layout.splitContinueWatching;
    _libraryLayout = _initialLibraryLayout = _home.layout.tvLibraryLayout;
    _episodeThumbnails = _initialEpisodeThumbnails = _settings.readForProfile(
      widget.profileId,
      settings.SettingsService.homeEpisodeThumbnails,
    );
    _livingSpotlight = _initialLivingSpotlight = _settings.readForProfile(
      widget.profileId,
      settings.SettingsService.tvLivingSpotlight,
    );
    _nextUpLandscape = _initialNextUpLandscape = _settings.readForProfile(
      widget.profileId,
      settings.SettingsService.tvNextUpLandscape,
    );
    _showLayout = _initialShowLayout = _settings.readForProfile(
      widget.profileId,
      settings.SettingsService.showDetailLayout,
    );
    _studioDraft = _home.layout;
    final discover = context.read<DiscoverProvider?>();
    final servers = context.read<MultiServerProvider?>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _pageStart.requestFocus();
        if (_formScroll.hasClients) _formScroll.jumpTo(0);
      }
      unawaited(() async {
        if (_active.isBinding) await _active.awaitBindingSettle();
        if (!_isCurrent || discover == null || servers == null) return;
        await discover.syncToOnlineServers(servers.onlineServerIds.toSet());
      }());
    });
  }

  bool get _isCurrent =>
      mounted && _active.activeId == widget.profileId && _active.committedIdentityGeneration == _ownerGeneration;

  Future<void> _finish({required bool useDefaults}) async {
    if (_busy || !_isCurrent) return;
    setState(() => _busy = true);
    try {
      if (!useDefaults) {
        if (_spotlight != _initialSpotlight ||
            _split != _initialSplit ||
            _studiosEdited ||
            _libraryLayout != _initialLibraryLayout) {
          await _home.setGuideChoices(
            spotlight: _spotlight != _initialSpotlight ? _spotlight : null,
            splitProgress: _split != _initialSplit ? _split : null,
            tvLibraryLayout: _libraryLayout != _initialLibraryLayout ? _libraryLayout : null,
            studioOrder: _studiosEdited ? _studioDraft.studioOrder : null,
            hiddenStudios: _studiosEdited ? _studioDraft.hiddenStudios : null,
          );
          if (!_isCurrent) return;
        }
        await _settings.saveProfileAppearanceChoices(
          profileId: widget.profileId,
          useTvEdgeMenu: _edgeMenu != _initialEdgeMenu ? _edgeMenu : null,
          theme: _theme != _initialTheme ? _theme : null,
          showPosterDetails: _posterDetails != _initialPosterDetails ? _posterDetails : null,
          playThemeMusic: _themeMusic != _initialThemeMusic ? _themeMusic : null,
          showSpotlight: _showSpotlight != _initialShowSpotlight ? _showSpotlight : null,
          cinematicSpotlight: _cinematic != _initialCinematic ? _cinematic : null,
          cinematicHomePreview: _tvCinematic != _initialTvCinematic ? _tvCinematic : null,
          marqueeSpotlight: _marquee != _initialMarquee ? _marquee : null,
          tonightPicks: _tonightPicks != _initialTonightPicks ? _tonightPicks : null,
          showEpisodeThumbnails: _episodeThumbnails != _initialEpisodeThumbnails ? _episodeThumbnails : null,
          livingSpotlight: _livingSpotlight != _initialLivingSpotlight ? _livingSpotlight : null,
          nextUpLandscape: _nextUpLandscape != _initialNextUpLandscape ? _nextUpLandscape : null,
          showLayout: _showLayout != _initialShowLayout ? _showLayout : null,
        );
        if (!_isCurrent) return;
      }
      await ProfileAppearanceService.instance.completePersonalization(widget.profileId);
      if (mounted && _isCurrent) Navigator.of(context).pop();
    } catch (_) {
      if (mounted && _isCurrent) await showErrorDialog(context, t.household.saveFailed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _back() {
    if (_busy) return;
    if (_page == 1) {
      _showPage(0);
    } else {
      _finish(useDefaults: true);
    }
  }

  void _selectShowLayout(ShowDetailLayout layout) {
    _previewEdgeMenu = false;
    setState(() {
      _showLayout = layout;
      _previewShowLayout = true;
      _previewLibraryPicker = false;
      _previewPosters = false;
    });
    if (_previewShow == null && !_loadingPreviewShow) unawaited(_loadPreviewShow());
  }

  Future<void> _loadPreviewShow() async {
    setState(() => _loadingPreviewShow = true);
    final servers = context.read<MultiServerProvider?>();
    final libraries = context.read<LibrariesProvider?>();
    final hidden = context.read<HiddenLibrariesProvider?>();
    try {
      if (_active.isBinding) await _active.awaitBindingSettle();
      await hidden?.ensureInitialized();
      if (!_isCurrent || servers == null || libraries == null) return;
      if (libraries.libraries.isEmpty) await libraries.syncToOnlineServers(servers.onlineServerIds.toSet());
      if (!_isCurrent) return;
      final eligible = libraries.libraries.where(
        (library) =>
            library.kind == MediaKind.show &&
            library.serverId != null &&
            servers.onlineServerIds.contains(library.serverId) &&
            !(hidden?.hiddenLibraryKeys.contains(library.globalKey) ?? false),
      );
      for (final library in eligible.take(6)) {
        if (!_isCurrent) return;
        final client = servers.getClientForServer(ServerId(library.serverId!));
        if (client == null) continue;
        try {
          final page = await client
              .fetchLibraryPagedContent(
                library.id,
                libraryKind: library.kind,
                query: const LibraryQuery(kind: MediaKind.show, limit: 1),
              )
              .timeout(const Duration(seconds: 5));
          if (!_isCurrent) return;
          if (!identical(servers.getClientForServer(ServerId(library.serverId!)), client) ||
              !servers.onlineServerIds.contains(library.serverId)) {
            continue;
          }
          final item = page.items
              .where(
                (item) =>
                    item.kind == MediaKind.show &&
                    (item.serverId == null || item.serverId == library.serverId) &&
                    (item.libraryId == null || item.libraryId == library.id),
              )
              .firstOrNull;
          if (item == null) continue;
          final show = item.copyWith(
            serverId: library.serverId,
            serverName: library.serverName,
            libraryId: library.id,
            libraryTitle: library.title,
          );
          if (hidden?.allowsItem(show) == false) continue;
          setState(() => _previewShow = show);
          break;
        } catch (_) {
          // Try another accessible library.
        }
      }
    } catch (_) {
      // The layout can still be selected when a preview cannot be loaded.
    } finally {
      if (mounted) setState(() => _loadingPreviewShow = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tv = PlatformDetector.isTV();
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _back();
      },
      child: Focus(
        canRequestFocus: false,
        onKeyEvent: (_, event) => handleBackKeyAction(event, _back),
        child: Scaffold(
          body: tv
              ? _tvGuide(context)
              : SafeArea(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final tablet = PlatformDetector.isMobile(context) && PlatformDetector.isTablet(context);
                      final wide =
                          constraints.maxWidth >= (tablet ? 820 : 900) &&
                          constraints.maxHeight >= 480 &&
                          (!tablet || constraints.maxWidth > constraints.maxHeight);
                      final controls = Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            _page == 0 ? t.profileSetupGuide.appearanceStep : t.profileSetupGuide.homeStep,
                            style: theme.textTheme.labelLarge?.copyWith(color: theme.colorScheme.primary),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              for (var i = 0; i < 2; i++) ...[
                                if (i > 0) const SizedBox(width: 6),
                                Expanded(
                                  child: Container(
                                    height: 4,
                                    decoration: BoxDecoration(
                                      color: i <= _page ? theme.colorScheme.primary : theme.colorScheme.outlineVariant,
                                      borderRadius: BorderRadius.circular(3),
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 8),
                          Focus(
                            focusNode: _pageStart,
                            child: Text(t.profileSetupGuide.title, style: theme.textTheme.headlineMedium),
                          ),
                          const SizedBox(height: 8),
                          Text(t.profileSetupGuide.description, style: theme.textTheme.bodyMedium),
                          const SizedBox(height: 20),
                          if (_page == 0) _appearanceChoices(context) else _homeChoices(context),
                          const SizedBox(height: 24),
                          Wrap(
                            spacing: 12,
                            runSpacing: 10,
                            children: [
                              if (_page == 1)
                                _button(
                                  key: const ValueKey('profile-guide-back'),
                                  label: t.profileSetupGuide.back,
                                  onPressed: _back,
                                ),
                              _button(
                                key: const ValueKey('profile-guide-next'),
                                label: _page == 0 ? t.profileSetupGuide.kContinue : t.profileSetupGuide.finish,
                                primary: true,
                                onPressed: _page == 0 ? () => _showPage(1) : () => _finish(useDefaults: false),
                              ),
                              _button(
                                key: const ValueKey('profile-guide-skip'),
                                label: t.profileSetupGuide.skip,
                                onPressed: () => _finish(useDefaults: true),
                              ),
                            ],
                          ),
                        ],
                      );
                      final form = SingleChildScrollView(
                        key: const ValueKey('profile-guide-form'),
                        controller: _formScroll,
                        padding: EdgeInsets.fromLTRB(
                          wide
                              ? 40
                              : tablet
                              ? 32
                              : 20,
                          24,
                          wide
                              ? 0
                              : tablet
                              ? 32
                              : 20,
                          24,
                        ),
                        child: controls,
                      );
                      if (wide) {
                        return Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 1100),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(flex: 6, child: form),
                                const SizedBox(width: 32),
                                Expanded(
                                  flex: 5,
                                  child: SingleChildScrollView(
                                    padding: const EdgeInsets.fromLTRB(0, 24, 48, 24),
                                    child: _preview(context, thumbnailHeight: tablet ? 280 : null),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }
                      final previewHeight = tablet
                          ? (constraints.maxHeight * .31).clamp(210.0, 330.0)
                          : (constraints.maxHeight * .25).clamp(90.0, 180.0);
                      return Column(
                        children: [
                          SizedBox(
                            height: previewHeight,
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                              child: _preview(context, thumbnailHeight: previewHeight - 64),
                            ),
                          ),
                          Expanded(child: form),
                        ],
                      );
                    },
                  ),
                ),
        ),
      ),
    );
  }

  Widget _tvGuide(BuildContext context) {
    final theme = Theme.of(context);
    return DecoratedBox(
      decoration: tvSettingsBackdrop(theme),
      child: SafeArea(
        child: Padding(
          padding: tvSettingsInsets(MediaQuery.sizeOf(context).width).copyWith(top: 14, bottom: 12),
          child: SettingsSurfaceScope(
            largeTargets: false,
            focusOutline: true,
            child: ListTileTheme.merge(
              minTileHeight: 42,
              minVerticalPadding: 3,
              contentPadding: const EdgeInsets.symmetric(horizontal: 10),
              titleTextStyle: theme.textTheme.titleSmall,
              subtitleTextStyle: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TvSettingsHeader(path: [t.profileSetupGuide.title], onBack: _busy ? null : _back),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: Focus(
                        focusNode: _pageStart,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                          child: SettingsFocusOutline(
                            focusNode: _pageStart,
                            child: Text(
                              _page == 0 ? t.profileSetupGuide.appearanceStep : t.profileSetupGuide.homeStep,
                              style: theme.textTheme.titleSmall?.copyWith(color: theme.colorScheme.primary),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, bounds) {
                        final form = SingleChildScrollView(
                          key: const ValueKey('profile-guide-form'),
                          controller: _formScroll,
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _page == 0 ? _appearanceChoices(context) : _homeChoices(context),
                        );
                        if (bounds.maxWidth >= 640) {
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(flex: 4, child: form),
                              const SizedBox(width: 28),
                              Expanded(
                                flex: 6,
                                child: _preview(
                                  context,
                                  thumbnailHeight: (bounds.maxHeight - 56).clamp(0, double.infinity),
                                ),
                              ),
                            ],
                          );
                        }
                        final height = (bounds.maxHeight * .42).clamp(0.0, 170.0);
                        return Column(
                          children: [
                            if (height >= 88)
                              SizedBox(
                                height: height,
                                child: SingleChildScrollView(
                                  primary: false,
                                  child: _preview(context, thumbnailHeight: height - 76),
                                ),
                              ),
                            Expanded(child: form),
                          ],
                        );
                      },
                    ),
                  ),
                  const Divider(height: 1),
                  const SizedBox(height: 8),
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 12,
                    runSpacing: 8,
                    children: [
                      _button(
                        key: const ValueKey('profile-guide-skip'),
                        label: t.profileSetupGuide.useDefaults,
                        quiet: true,
                        onPressed: () => _finish(useDefaults: true),
                      ),
                      _button(
                        key: const ValueKey('profile-guide-next'),
                        label: _page == 0 ? t.profileSetupGuide.kContinue : t.profileSetupGuide.finish,
                        primary: true,
                        onPressed: _page == 0 ? () => _showPage(1) : () => _finish(useDefaults: false),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _button({
    required Key key,
    required String label,
    required VoidCallback onPressed,
    bool primary = false,
    bool autofocus = false,
    bool quiet = false,
  }) {
    final callback = _busy ? null : onPressed;
    final style = PlatformDetector.isTV()
        ? ButtonStyle(
            minimumSize: const WidgetStatePropertyAll(Size(0, 44)),
            padding: const WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 16, vertical: 6)),
          )
        : null;
    return FocusableButton(
      autofocus: autofocus,
      onPressed: callback,
      child: primary
          ? FilledButton(key: key, onPressed: callback, style: style, child: Text(label))
          : quiet
          ? TextButton(key: key, onPressed: callback, style: style, child: Text(label))
          : OutlinedButton(key: key, onPressed: callback, style: style, child: Text(label)),
    );
  }

  Widget _appearanceChoices(BuildContext context) {
    final tv = PlatformDetector.isTV();
    final featured = [settings.ThemeMode.lurokaCoral, settings.ThemeMode.dark, settings.ThemeMode.light];
    final modes = [
      ...featured,
      ...{
        if (_moreThemes) ...settings.ThemeMode.cinemaDark,
        if (_moreThemes) ...settings.ThemeMode.cinemaLight,
        if (tv) _theme,
      }.where((mode) => !featured.contains(mode) && !mode.isSupporterPerk),
    ];
    void choose(settings.ThemeMode mode) => setState(() {
      _theme = mode;
      _previewEdgeMenu = false;
      _previewPosters = false;
      _previewShowLayout = false;
      _previewLibraryPicker = false;
    });
    void toggleMore() => setState(() => _moreThemes = !_moreThemes);
    final themeRows = <Widget>[
      for (final mode in modes)
        FocusableListTile(
          key: ValueKey('profile-guide-theme-${mode.name}'),
          title: Text(themeModeLabel(mode)),
          leading: PaletteSwatch(palette: ThemeProvider.paletteFor(mode), size: 23, aspectRatio: 1.65),
          minLeadingWidth: 38,
          horizontalTitleGap: 12,
          trailing: _theme == mode
              ? Icon(Icons.check_rounded, size: 19, color: Theme.of(context).colorScheme.primary)
              : const SizedBox(width: 19),
          selected: _theme == mode,
          onTap: _busy ? null : () => choose(mode),
        ),
    ];
    themeRows.insert(
      featured.length,
      FocusableListTile(
        key: const ValueKey('profile-guide-more-themes'),
        title: Text(_moreThemes ? t.profileSetupGuide.fewerThemes : t.profileSetupGuide.moreThemes),
        trailing: Icon(_moreThemes ? Icons.expand_less_rounded : Icons.expand_more_rounded, size: 19),
        onTap: _busy ? null : toggleMore,
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (tv)
          _guideGroup(t.settings.theme, themeRows)
        else ...[
          Text(t.settings.theme, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          LayoutBuilder(
            builder: (context, bounds) {
              final columns = bounds.maxWidth >= MediaQuery.textScalerOf(context).scale(500) ? 3 : 2;
              final width = (bounds.maxWidth - (columns - 1) * 8) / columns;
              return Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final mode in modes)
                    SizedBox(
                      width: width,
                      child: Semantics(
                        selected: _theme == mode,
                        child: FocusableButton(
                          onPressed: _busy ? null : () => choose(mode),
                          child: OutlinedButton(
                            key: ValueKey('profile-guide-theme-${mode.name}'),
                            onPressed: _busy ? null : () => choose(mode),
                            style: OutlinedButton.styleFrom(
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                              foregroundColor: Theme.of(context).colorScheme.onSurface,
                              backgroundColor: Theme.of(context).colorScheme.surfaceContainerLow,
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                              alignment: Alignment.centerLeft,
                              side: BorderSide(
                                color: _theme == mode
                                    ? Theme.of(context).colorScheme.primary
                                    : Theme.of(context).colorScheme.outlineVariant,
                                width: _theme == mode ? 2 : 1,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Center(
                                  child: PaletteSwatch(
                                    palette: ThemeProvider.paletteFor(mode),
                                    size: 64,
                                    aspectRatio: 1.6,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    Expanded(
                                      child: SizedBox(
                                        height: MediaQuery.textScalerOf(context).scale(16) * 2.6,
                                        child: Align(
                                          alignment: Alignment.centerLeft,
                                          child: Text(
                                            themeModeLabel(mode),
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    Icon(
                                      _theme == mode ? Icons.check_circle : Icons.circle_outlined,
                                      size: 18,
                                      color: Theme.of(context).colorScheme.primary,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
          const SizedBox(height: 8),
          _button(
            key: const ValueKey('profile-guide-more-themes'),
            label: _moreThemes ? t.profileSetupGuide.fewerThemes : t.profileSetupGuide.moreThemes,
            onPressed: toggleMore,
          ),
          const SizedBox(height: 16),
        ],
        _guideGroup(t.settings.display, [
          if (tv)
            Focus(
              canRequestFocus: false,
              onFocusChange: (focused) {
                if (focused && !_previewLibraryPicker) setState(() => _previewLibraryPicker = true);
              },
              child: SettingStepper<TvLibraryLayout>(
                key: const ValueKey('profile-guide-tv-libraries'),
                icon: Symbols.video_library_rounded,
                title: t.libraries.tvLayoutTitle,
                values: TvLibraryLayout.values,
                value: _libraryLayout,
                label: tvLibraryLayoutLabel,
                onChanged: _busy
                    ? null
                    : (layout) => setState(() {
                        _libraryLayout = layout;
                        _previewLibraryPicker = true;
                      }),
              ),
            ),
          if (tv)
            FocusableSwitchListTile(
              key: const ValueKey('profile-guide-tv-navigation'),
              title: Text(t.tvEdgeMenu.title),
              subtitle: Text(_edgeMenu ? t.tvEdgeMenu.both : t.tvEdgeMenu.top),
              value: _edgeMenu,
              onChanged: _busy
                  ? null
                  : (value) => setState(() {
                      _edgeMenu = value;
                      _previewEdgeMenu = value;
                      _previewLibraryPicker = false;
                      _previewShowLayout = false;
                      _previewPosters = false;
                    }),
            ),
          Focus(
            canRequestFocus: false,
            onFocusChange: (focused) {
              if (tv && focused && !_previewPosters) setState(_showPosters);
            },
            child: FocusableSwitchListTile(
              key: const ValueKey('profile-guide-posters'),
              title: Text(t.posterDetails.title),
              subtitle: Text(
                _posterDetails ? t.profileSetupGuide.posterWithDetails : t.profileSetupGuide.posterArtwork,
              ),
              value: _posterDetails,
              onChanged: _busy
                  ? null
                  : (value) => setState(() {
                      _posterDetails = value;
                      if (tv || PlatformDetector.isTablet(context)) _showPosters();
                    }),
            ),
          ),
          FocusableSwitchListTile(
            key: const ValueKey('profile-guide-music'),
            title: Text(t.posterDetails.showThemeMusic),
            subtitle: Text(t.profileSetupGuide.musicDescription),
            value: _themeMusic,
            onChanged: _busy ? null : (value) => setState(() => _themeMusic = value),
          ),
        ]),
        if (tv)
          _guideGroup(t.showDetailLayout.title, [
            for (final layout in ShowDetailLayout.values)
              FocusableListTile(
                key: ValueKey('profile-guide-show-layout-${layout.name}'),
                title: Text(
                  layout == ShowDetailLayout.cinematic ? t.showDetailLayout.cinematic : t.showDetailLayout.compact,
                ),
                trailing: _showLayout == layout ? const Icon(Icons.check_rounded) : null,
                selected: _showLayout == layout,
                onTap: _busy ? null : () => _selectShowLayout(layout),
              ),
          ]),
      ],
    );
  }

  void _showPosters() {
    _previewLibraryPicker = false;
    _previewPosters = true;
    _previewEdgeMenu = false;
    _previewShowLayout = false;
  }

  Widget _guideGroup(String title, List<Widget> children) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      if (PlatformDetector.isTV())
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(10, 10, 10, 4),
          child: Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.labelLarge?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
          ),
        ),
      for (final child in children) ...[
        child,
        if (PlatformDetector.isTV()) const Divider(height: 1, indent: 10, endIndent: 10),
      ],
    ],
  );

  Widget _homeChoices(BuildContext context) {
    final tv = PlatformDetector.isTV();
    Widget choice(String id, String title, bool value, ValueChanged<bool> update) {
      final style = id == settings.SettingsService.tvLivingSpotlight.key;
      void preview() {
        _previewChoice = id;
        _previewHomeStyle = false;
        _previewPosters = false;
      }

      return Focus(
        canRequestFocus: false,
        onFocusChange: (focused) {
          if (focused) setState(preview);
        },
        child: SettingStepper<bool>(
          key: ValueKey(id),
          settingId: id,
          icon: style ? Icons.movie_outlined : Icons.image_outlined,
          title: title,
          values: style ? const [false, true] : const [true, false],
          value: value,
          label: (option) => style
              ? (option ? t.homeLayout.livingSpotlight : t.homeLayout.immersiveCinema)
              : (option ? t.homeLayout.landscapeCards : t.homeLayout.posterCards),
          onChanged: _busy
              ? null
              : (next) => setState(() {
                  preview();
                  update(next);
                }),
        ),
      );
    }

    String description(HomeSpotlightSource source) => switch (source) {
      HomeSpotlightSource.forYou => t.homeLayout.spotlightForYouDescription,
      HomeSpotlightSource.trending => t.homeLayout.spotlightTrendingDescription,
      HomeSpotlightSource.continueWatching => t.homeLayout.spotlightContinueDescription,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _guideGroup(t.profileSetupGuide.spotlightHeading, [
          FocusableSwitchListTile(
            key: const ValueKey('profile-guide-show-spotlight'),
            title: Text(t.dashboard.showFeatured),
            subtitle: tv ? null : Text(t.dashboard.showFeaturedDescription),
            value: _showSpotlight,
            onChanged: _busy
                ? null
                : (value) => setState(() {
                    _showSpotlight = value;
                    _previewChoice = null;
                    _previewPosters = false;
                    _previewHomeStyle = false;
                  }),
          ),
          if (tv && _showSpotlight)
            choice(
              settings.SettingsService.tvLivingSpotlight.key,
              t.homeLayout.tvSpotlightStyle,
              _livingSpotlight,
              (v) => _livingSpotlight = v,
            ),
          if (!tv) Text(t.profileSetupGuide.spotlightHeading, style: Theme.of(context).textTheme.titleMedium),
          if (_showSpotlight && PlatformDetector.isMobile(context) && MediaQuery.sizeOf(context).shortestSide >= 600)
            SegmentedButton<String>(
              segments: [
                ButtonSegment(value: 'classic', label: Text(t.profileSetupGuide.spotlightClassic)),
                ButtonSegment(value: 'marquee', label: Text(t.profileSetupGuide.spotlightMarquee)),
                ButtonSegment(value: 'picks', label: Text(t.profileSetupGuide.spotlightTonight)),
              ],
              selected: {
                _tonightPicks
                    ? 'picks'
                    : _marquee
                    ? 'marquee'
                    : 'classic',
              },
              onSelectionChanged: _busy
                  ? null
                  : (values) => setState(() {
                      _marquee = values.single == 'marquee';
                      _tonightPicks = values.single == 'picks';
                      _previewShowLayout = false;
                      _previewPosters = false;
                    }),
            ),
          if (_showSpotlight && PlatformDetector.isMobile(context) && MediaQuery.sizeOf(context).shortestSide < 600)
            FocusableSwitchListTile(
              title: Text(t.profileSetupGuide.phoneSpotlight),
              subtitle: Text(
                _cinematic ? t.profileSetupGuide.phoneSpotlightCinematic : t.profileSetupGuide.phoneSpotlightClassic,
              ),
              value: _cinematic,
              onChanged: _busy
                  ? null
                  : (value) => setState(() {
                      _cinematic = value;
                      _previewShowLayout = false;
                    }),
            ),
          for (final source in HomeSpotlightSource.values)
            FocusableListTile(
              key: ValueKey('profile-guide-spotlight-${source.name}'),
              title: Text(_spotlightLabel(source)),
              subtitle: Text(description(source)),
              leading: Icon(_spotlight == source ? Icons.radio_button_checked : Icons.radio_button_unchecked),
              selected: _spotlight == source,
              onTap: _busy
                  ? null
                  : () => setState(() {
                      _spotlight = source;
                      _previewChoice = null;
                      _previewPosters = false;
                      _previewHomeStyle = false;
                    }),
            ),
        ]),
        if (tv) ...[
          const SizedBox(height: 12),
          Focus(
            canRequestFocus: false,
            onFocusChange: (focused) {
              if (focused && !_previewHomeStyle) setState(() => _previewHomeStyle = true);
            },
            child: _guideGroup(t.tvSettingsV2.homePreviewStyle, [
              for (final (cinematic, label) in [
                (true, t.showDetailLayout.cinematic),
                (false, t.profileSetupGuide.spotlightClassic),
              ])
                FocusableListTile(
                  key: ValueKey('profile-guide-tv-preview-$cinematic'),
                  title: Text(label),
                  leading: Icon(_tvCinematic == cinematic ? Icons.radio_button_checked : Icons.radio_button_unchecked),
                  selected: _tvCinematic == cinematic,
                  onTap: _busy
                      ? null
                      : () => setState(() {
                          _tvCinematic = cinematic;
                          _previewHomeStyle = true;
                        }),
                ),
            ]),
          ),
        ],
        const SizedBox(height: 12),
        _guideGroup(t.profileSetupGuide.progressHeading, [
          if (!tv) ...[
            Text(t.profileSetupGuide.progressHeading, style: Theme.of(context).textTheme.titleMedium),
            Text(t.homeLayout.progressDescription, style: Theme.of(context).textTheme.bodySmall),
          ],
          for (final split in [false, true])
            FocusableListTile(
              key: ValueKey('profile-guide-progress-$split'),
              title: Text(split ? t.homeLayout.progressSeparate : t.homeLayout.progressCombined),
              subtitle: tv && split ? Text(t.homeLayout.progressDescription) : null,
              leading: Icon(_split == split ? Icons.radio_button_checked : Icons.radio_button_unchecked),
              selected: _split == split,
              onTap: _busy
                  ? null
                  : () => setState(() {
                      _split = split;
                      if (!tv && PlatformDetector.isTablet(context)) _showPosters();
                    }),
            ),
          if (tv) ...[
            choice(
              settings.SettingsService.homeEpisodeThumbnails.key,
              t.discover.continueWatching,
              _episodeThumbnails,
              (v) => _episodeThumbnails = v,
            ),
            choice(
              settings.SettingsService.tvNextUpLandscape.key,
              t.discover.nextUp,
              _nextUpLandscape,
              (v) => _nextUpLandscape = v,
            ),
          ] else
            FocusableSwitchListTile(
              key: const ValueKey('profile-guide-episode-thumbnails'),
              title: Text(t.homeLayout.episodeThumbnails),
              subtitle: Text(t.homeLayout.episodeThumbnailsDescription),
              value: _episodeThumbnails,
              onChanged: _busy
                  ? null
                  : (value) => setState(() {
                      _episodeThumbnails = value;
                      if (!tv && PlatformDetector.isTablet(context)) _showPosters();
                    }),
            ),
          FocusableListTile(
            key: const ValueKey('profile-guide-studios'),
            title: Text(t.homeLayout.manageStudios),
            subtitle: Text(t.homeLayout.manageStudiosDescription),
            trailing: const Icon(Icons.chevron_right),
            onTap: _busy
                ? null
                : () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => StudioPreferencesScreen(
                        draft: _studioDraft.copyWith(spotlightSource: _spotlight, splitContinueWatching: _split),
                        previewTheme: monoTheme(
                          ThemeProvider.paletteFor(
                                _theme,
                                customPalette: _settings.readForProfile(
                                  widget.profileId,
                                  settings.SettingsService.customThemePalette,
                                ),
                              ) ??
                              (Theme.of(context).brightness == Brightness.dark ? MonoPalette.dark : MonoPalette.light),
                        ).copyWith(platform: Theme.of(context).platform),
                        onDraftChanged: (layout) {
                          if (_isCurrent) {
                            setState(() {
                              _studioDraft = layout;
                              _studiosEdited = true;
                            });
                          }
                        },
                      ),
                    ),
                  ),
          ),
        ]),
      ],
    );
  }

  String _spotlightLabel(HomeSpotlightSource source) => switch (source) {
    HomeSpotlightSource.forYou => t.homeLayout.spotlightForYou,
    HomeSpotlightSource.trending => t.homeLayout.spotlightTrending,
    HomeSpotlightSource.continueWatching => t.homeLayout.spotlightContinue,
  };

  Widget _preview(BuildContext context, {bool expanded = false, double? thumbnailHeight}) {
    final theme = Theme.of(context);
    if (!expanded && PlatformDetector.isTV()) {
      final preview = _preview(context, expanded: true);
      void open() => unawaited(
        showExpandedSettingsPreview(
          context,
          preview,
          viewportPreview: (height) =>
              _previewContent(context, viewportHeight: height, interactive: _previewLibraryPicker),
          interactive: _previewLibraryPicker,
        ),
      );
      final thumbnail = SettingsPreviewThumbnail(preview: preview, interactive: false);
      return Column(
        key: const ValueKey('profile-guide-preview'),
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  t.tvSettingsV2.previewLive,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleSmall,
                ),
              ),
              FocusableButton(
                onPressed: open,
                child: IconButton(
                  tooltip: t.common.fullscreen,
                  onPressed: open,
                  icon: const Icon(Icons.open_in_full_rounded),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: ConstrainedBox(
              constraints: BoxConstraints(maxHeight: thumbnailHeight ?? double.infinity),
              child: AspectRatio(aspectRatio: 16 / 9, child: thumbnail),
            ),
          ),
        ],
      );
    }
    return Semantics(
      label: t.profileSetupGuide.preview,
      child: Container(
        key: ValueKey(expanded ? 'profile-guide-preview-expanded' : 'profile-guide-preview'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!expanded)
              Row(
                children: [
                  Expanded(
                    child: Text(t.profileSetupGuide.previewTitle, style: Theme.of(context).textTheme.titleSmall),
                  ),
                  IconButton(
                    tooltip: t.common.fullscreen,
                    icon: const Icon(Icons.open_in_full_rounded),
                    onPressed: () => showExpandedSettingsPreview(context, _preview(context, expanded: true)),
                  ),
                ],
              ),
            const SizedBox(height: 8),
            if (!expanded)
              SizedBox(
                height: thumbnailHeight ?? 240,
                child: SettingsPreviewThumbnail(
                  preview: _preview(context, expanded: true),
                  onExpand: () => showExpandedSettingsPreview(context, _preview(context, expanded: true)),
                ),
              )
            else
              _previewContent(context),
          ],
        ),
      ),
    );
  }

  Widget _previewContent(BuildContext context, {double? viewportHeight, bool interactive = false}) {
    final theme = Theme.of(context);
    final custom = _settings.readForProfile(widget.profileId, settings.SettingsService.customThemePalette);
    final palette =
        ThemeProvider.paletteFor(_theme, customPalette: custom) ??
        (theme.brightness == Brightness.dark ? MonoPalette.dark : MonoPalette.light);
    final content = _previewLibraryPicker
        ? TvLibraryLayoutPreview(layout: _libraryLayout, viewportHeight: viewportHeight, interactive: interactive)
        : _previewShowLayout
        ? _showPreview()
        : Stack(
            children: [
              LiveHomePreview(
                showEmptyExample: true,
                layout: _studioDraft.copyWith(spotlightSource: _spotlight, splitContinueWatching: _split),
                showSpotlight: _showSpotlight && !_previewPosters,
                phoneCinematic: _cinematic,
                tvCinematic: _tvCinematic,
                showBrowsePreview: _previewHomeStyle,
                tabletMarquee: _marquee,
                tabletTonightPicks: _tonightPicks,
                posterDetails: _posterDetails,
                episodeThumbnails: _episodeThumbnails,
                livingSpotlight: _page == 1 ? _livingSpotlight : null,
                nextUpLandscape: _nextUpLandscape,
                focusedSetting: _previewHomeStyle || _previewPosters ? null : _previewChoice,
                focusPosters: _previewPosters,
                viewportHeight: viewportHeight,
              ),
              if (_previewEdgeMenu) Positioned.fill(child: IgnorePointer(child: _sampleMenu())),
            ],
          );
    return Theme(
      data: monoTheme(palette).copyWith(platform: theme.platform),
      child: viewportHeight == null && !_previewLibraryPicker ? DevicePreviewFrame(child: content) : content,
    );
  }

  Widget _sampleMenu() => TvEdgeMenu(
    current: 'library:movies',
    libraryLabel: t.navigation.libraries,
    libraryEntries: [
      (id: 'library:movies', label: t.discover.movie, icon: Icons.movie),
      (id: 'library:shows', label: t.discover.tvShow, icon: Icons.tv),
    ],
    entries: [
      (id: 'libraries', label: t.navigation.libraries, icon: Icons.video_library_outlined),
      (id: 'studios', label: t.studios.title, icon: Icons.movie_filter_outlined),
    ],
    onClose: () {},
    onChoose: (_) {},
    autofocus: false,
  );

  Widget _showPreview() {
    final show = _previewShow;
    if (show == null) {
      return SizedBox(
        key: const ValueKey('profile-guide-show-preview-empty'),
        height: 540,
        child: Center(
          child: _loadingPreviewShow ? const CircularProgressIndicator() : Text(t.messages.noItemsAvailable),
        ),
      );
    }
    return AspectRatio(
      key: const ValueKey('profile-guide-show-preview'),
      aspectRatio: 16 / 9,
      child: FittedBox(
        child: SizedBox(
          width: 1280,
          height: 720,
          child: MediaQuery(
            data: MediaQuery.of(context).copyWith(size: const Size(1280, 720), padding: EdgeInsets.zero),
            child: ExcludeFocus(
              child: IgnorePointer(
                child: MediaDetailScreen(
                  key: ValueKey('profile-guide-show-${show.globalKey}'),
                  metadata: show,
                  previewShowLayout: _showLayout,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

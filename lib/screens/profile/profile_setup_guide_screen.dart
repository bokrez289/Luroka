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
import '../../media/studio_brands.dart';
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
import '../../widgets/studio_card.dart';
import '../../widgets/onboarding_scaffold.dart';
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

enum _Preview {
  home,
  libraries,
  menu,
  posters,
  music,
  details,
  spotlight,
  browse,
  progress,
  watching,
  nextUp,
  studios;

  String? get settingId => switch (this) {
    spotlight => settings.SettingsService.tvLivingSpotlight.key,
    watching => settings.SettingsService.homeEpisodeThumbnails.key,
    nextUp => settings.SettingsService.tvNextUpLandscape.key,
    progress => homeContinueWatchingId,
    _ => null,
  };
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
  _Preview _target = _Preview.home;
  settings.ThemeMode? _focusedTheme;
  ShowDetailLayout? _focusedLayout;
  HomeSpotlightSource? _focusedSource;
  bool? _focusedStyle;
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
  late bool _marquee, _initialMarquee;
  late bool _tonightPicks, _initialTonightPicks;
  late bool _split;
  late bool _episodeThumbnails;
  late ShowDetailLayout _showLayout;
  late bool _edgeMenu, _initialEdgeMenu;
  MediaItem? _previewShow;
  bool _loadingPreviewShow = false;
  bool _initialized = false;
  bool _moreThemes = false;
  bool _busy = false;
  int _page = 0;
  final FocusNode _pageStart = FocusNode(debugLabel: 'guide_page_start');
  final _homeStart = FocusNode(debugLabel: 'guide_home_start');
  final ScrollController _formScroll = ScrollController();

  @override
  void dispose() {
    _pageStart.dispose();
    _homeStart.dispose();
    _formScroll.dispose();
    super.dispose();
  }

  void _showPage(int page) {
    if (_formScroll.hasClients) _formScroll.jumpTo(0);
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() {
      _page = page;
      _target = _Preview.home;
      _focusedTheme = null;
      _focusedLayout = null;
      _focusedSource = null;
      _focusedStyle = null;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (PlatformDetector.isTV()) (_page == 0 ? _pageStart : _homeStart).requestFocus();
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
        if (PlatformDetector.isTV()) (_page == 0 ? _pageStart : _homeStart).requestFocus();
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

  // Focus previews a choice without changing the draft that Continue saves.
  Widget _onFocus(
    _Preview target,
    Widget child, {
    settings.ThemeMode? theme,
    ShowDetailLayout? layout,
    HomeSpotlightSource? source,
    bool? style,
  }) {
    if (!PlatformDetector.isTV()) return child;
    return Focus(
      canRequestFocus: false,
      onFocusChange: (focused) {
        if (!focused || !mounted) return;
        setState(() {
          _target = target;
          _focusedTheme = theme;
          _focusedLayout = layout;
          _focusedSource = source;
          _focusedStyle = style;
        });
        if (target == _Preview.details) _ensurePreviewShow();
      },
      child: child,
    );
  }

  void _ensurePreviewShow() {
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
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _back();
      },
      child: Focus(
        canRequestFocus: false,
        onKeyEvent: (_, event) => handleBackKeyAction(event, _back),
        child: StudioSurface(
          soft: true,
          child: SettingsSurfaceScope(
            largeTargets: false,
            focusOutline: PlatformDetector.isTV(),
            child: Builder(
              builder: (context) {
                final theme = Theme.of(context);
                return Theme(
                  data: PlatformDetector.isTV()
                      ? theme.copyWith(
                          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          visualDensity: VisualDensity.compact,
                        )
                      : theme,
                  child: LayoutBuilder(builder: _guide),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _guide(BuildContext context, BoxConstraints bounds) {
    final theme = Theme.of(context);
    final tv = PlatformDetector.isTV();
    final wide = bounds.maxWidth >= (tv ? 700 : 820) && bounds.maxWidth > bounds.maxHeight;
    final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
    final inset = wide ? (bounds.maxWidth * .05).clamp(22.0, 80.0) : 18.0;
    final short = bounds.maxHeight < 420 || bounds.maxHeight < 280 * scale;
    final header = StudioHeader(step: _page + 1, total: 2, caption: t.profileSetupGuide.title);
    final heading = Row(
      children: [
        if (tv || _page == 1)
          IconButton(
            key: const ValueKey('profile-guide-back'),
            onPressed: _back,
            tooltip: t.profileSetupGuide.back,
            icon: const BackButtonIcon(),
          ),
        Expanded(
          child: Text(
            _page == 0 ? t.profileSetupGuide.appearanceStep : t.profileSetupGuide.homeStep,
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: wide ? 30 : 24, height: 1.16, letterSpacing: -.6),
          ),
        ),
      ],
    );
    final choices = ListTileTheme.merge(
      minTileHeight: tv ? 35 : 52,
      minLeadingWidth: 20,
      horizontalTitleGap: 10,
      minVerticalPadding: 3,
      contentPadding: const EdgeInsets.symmetric(horizontal: 6),
      titleTextStyle: theme.textTheme.titleSmall,
      subtitleTextStyle: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
      child: _page == 0 ? _appearanceChoices(context) : _homeChoices(context),
    );
    final fixedActions = tv || (bounds.maxHeight >= 640 && scale <= 1.25);
    final actions = Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 12,
      runSpacing: 6,
      children: [
        _button(
          key: const ValueKey('profile-guide-skip'),
          label: fixedActions ? t.profileSetupGuide.useDefaults : t.profileSetupGuide.skip,
          quiet: tv,
          onPressed: () => _finish(useDefaults: true),
        ),
        _button(
          key: const ValueKey('profile-guide-next'),
          label: _page == 0 ? t.profileSetupGuide.kContinue : t.profileSetupGuide.finish,
          primary: true,
          onPressed: _page == 0 ? () => _showPage(1) : () => _finish(useDefaults: false),
        ),
      ],
    );
    Widget form(List<Widget> children) => SingleChildScrollView(
      key: const ValueKey('profile-guide-form'),
      controller: _formScroll,
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 6),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children),
    );
    final content = form([
      if (wide) heading,
      choices,
      if (!fixedActions) ...[const SizedBox(height: 18), actions],
    ]);
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1560),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: inset,
            vertical: tv
                ? 16
                : wide
                ? 18
                : 12,
          ),
          child: short
              ? form([header, heading, _preview(context, thumbnailHeight: 156), choices, actions])
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    header,
                    if (!wide) heading,
                    const SizedBox(height: 6),
                    Expanded(
                      child: LayoutBuilder(
                        builder: (context, area) {
                          if (wide) {
                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(flex: 43, child: content),
                                const SizedBox(width: 32),
                                Expanded(
                                  flex: 57,
                                  child: SingleChildScrollView(
                                    primary: false,
                                    padding: EdgeInsets.only(top: area.maxHeight > 330 ? 40 : 0),
                                    child: _preview(
                                      context,
                                      thumbnailHeight: (area.maxHeight - (area.maxHeight > 330 ? 104 : 64)).clamp(
                                        84.0,
                                        (area.maxWidth * .32).clamp(100.0, 620.0),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          }
                          final height = (area.maxHeight * .38).clamp(80.0, 340.0);
                          return Column(
                            children: [
                              SizedBox(
                                height: height,
                                child: SingleChildScrollView(
                                  primary: false,
                                  child: _preview(context, thumbnailHeight: (height - 58).clamp(54.0, 300.0)),
                                ),
                              ),
                              Expanded(child: content),
                            ],
                          );
                        },
                      ),
                    ),
                    if (fixedActions) ...[const Divider(height: 16), actions],
                  ],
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
      unfocusedOpacity: 1,
      borderRadius: 12,
      onPressed: callback,
      child: primary
          ? FilledButton.icon(
              key: key,
              onPressed: callback,
              style: style,
              iconAlignment: IconAlignment.end,
              icon: const Icon(Icons.arrow_forward_rounded, size: 19),
              label: Text(label),
            )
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
        _theme,
      }.where((mode) => !featured.contains(mode) && !mode.isSupporterPerk),
    ];
    void choose(settings.ThemeMode mode) => setState(() {
      _theme = mode;
      _target = _Preview.home;
      _focusedTheme = null;
    });
    void toggleMore() => setState(() => _moreThemes = !_moreThemes);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(t.settings.theme, style: Theme.of(context).textTheme.titleMedium),
            _onFocus(
              _Preview.home,
              TextButton.icon(
                key: const ValueKey('profile-guide-more-themes'),
                onPressed: _busy ? null : toggleMore,
                icon: Icon(_moreThemes ? Icons.expand_less : Icons.expand_more),
                iconAlignment: IconAlignment.end,
                label: Text(_moreThemes ? t.profileSetupGuide.fewerThemes : t.profileSetupGuide.moreThemes),
              ),
            ),
          ],
        ),
        LayoutBuilder(
          builder: (context, box) {
            final count = (box.maxWidth / MediaQuery.textScalerOf(context).scale(90)).floor().clamp(1, 3);
            final width = (box.maxWidth - 12 * (count - 1)) / count;
            return Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                for (final mode in featured)
                  SizedBox(
                    width: width,
                    child: _onFocus(
                      _Preview.home,
                      Semantics(
                        selected: mode == _theme,
                        child: FocusableButton(
                          key: ValueKey('profile-guide-theme-${mode.name}'),
                          focusNode: mode == _initialTheme || (!modes.contains(_initialTheme) && mode == featured.first)
                              ? _pageStart
                              : null,
                          unfocusedOpacity: 1,
                          borderRadius: 11,
                          onPressed: _busy ? null : () => choose(mode),
                          child: Builder(
                            builder: (context) {
                              final focused = Focus.of(context).hasFocus;
                              final selected = mode == _theme;
                              return Material(
                                color: focused ? const Color(0xfffff8f2) : const Color(0xff242d42),
                                borderRadius: BorderRadius.circular(10),
                                child: InkWell(
                                  onTap: _busy ? null : () => choose(mode),
                                  borderRadius: BorderRadius.circular(10),
                                  child: Padding(
                                    padding: const EdgeInsets.all(6),
                                    child: Column(
                                      children: [
                                        PaletteSwatch(
                                          palette: ThemeProvider.paletteFor(mode),
                                          size: (width * .4).clamp(32.0, 66.0),
                                          aspectRatio: 2.2,
                                        ),
                                        const SizedBox(height: 5),
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                themeModeLabel(mode),
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w600,
                                                  color: focused ? const Color(0xff141728) : Colors.white,
                                                ),
                                              ),
                                            ),
                                            if (selected)
                                              Icon(
                                                Icons.check_circle,
                                                size: 17,
                                                color: focused ? const Color(0xffb03f23) : const Color(0xffff9c80),
                                              ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      theme: mode,
                    ),
                  ),
              ],
            );
          },
        ),
        for (final mode in modes.skip(featured.length))
          _onFocus(
            _Preview.home,
            FocusableListTile(
              key: ValueKey('profile-guide-theme-${mode.name}'),
              focusNode: mode == _initialTheme ? _pageStart : null,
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
            theme: mode,
          ),

        _guideGroup(t.onboarding.displaySound, [
          if (tv)
            _onFocus(
              _Preview.libraries,
              SettingStepper<TvLibraryLayout>(
                compact: true,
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
                        _target = _Preview.libraries;
                      }),
              ),
            ),
          if (tv)
            _onFocus(
              _Preview.menu,
              FocusableSwitchListTile(
                key: const ValueKey('profile-guide-tv-navigation'),
                title: Text(t.onboarding.sideMenu),
                secondary: const Icon(Icons.view_sidebar_outlined, size: 20),
                value: _edgeMenu,
                onChanged: _busy
                    ? null
                    : (value) => setState(() {
                        _edgeMenu = value;
                        _target = _Preview.menu;
                      }),
              ),
            ),
          _onFocus(
            _Preview.posters,
            FocusableSwitchListTile(
              key: const ValueKey('profile-guide-posters'),
              title: Text(t.posterDetails.title),
              secondary: const Icon(Icons.photo_outlined, size: 20),
              subtitle: tv
                  ? null
                  : Text(_posterDetails ? t.profileSetupGuide.posterWithDetails : t.profileSetupGuide.posterArtwork),
              value: _posterDetails,
              onChanged: _busy
                  ? null
                  : (value) => setState(() {
                      _posterDetails = value;
                      if (tv || PlatformDetector.isTablet(context)) _target = _Preview.posters;
                    }),
            ),
          ),
          _onFocus(
            _Preview.music,
            FocusableSwitchListTile(
              key: const ValueKey('profile-guide-music'),
              title: Text(t.posterDetails.showThemeMusic),
              secondary: const Icon(Icons.music_note_outlined, size: 20),
              subtitle: tv ? null : Text(t.profileSetupGuide.musicDescription),
              value: _themeMusic,
              onChanged: _busy
                  ? null
                  : (value) => setState(() {
                      _themeMusic = value;
                      if (tv) _target = _Preview.music;
                    }),
            ),
          ),
        ]),
        if (tv)
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(t.showDetailLayout.title, style: Theme.of(context).textTheme.titleSmall),
              for (final layout in ShowDetailLayout.values)
                _onFocus(
                  _Preview.details,
                  ChoiceChip(
                    key: ValueKey('profile-guide-show-layout-${layout.name}'),
                    padding: EdgeInsets.zero,
                    labelPadding: const EdgeInsets.symmetric(horizontal: 8),
                    selectedColor: const Color(0xff723824),
                    label: Text(
                      layout == ShowDetailLayout.cinematic ? t.showDetailLayout.cinematic : t.settings.compact,
                      style: const TextStyle(fontSize: 13),
                    ),
                    selected: _showLayout == layout,
                    onSelected: _busy
                        ? null
                        : (_) {
                            setState(() {
                              _showLayout = layout;
                              _focusedLayout = null;
                              _target = _Preview.details;
                            });
                            _ensurePreviewShow();
                          },
                  ),
                  layout: layout,
                ),
            ],
          ),
      ],
    );
  }

  Widget _guideGroup(String title, List<Widget> children) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(10, 10, 10, 4),
        child: Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
      ),
      for (final child in children) ...[
        child,
        if (PlatformDetector.isTV()) const Divider(height: 1, indent: 10, endIndent: 10),
      ],
    ],
  );

  Widget _homeChoices(BuildContext context) {
    final tv = PlatformDetector.isTV();
    Widget choice(_Preview target, String title, bool value, ValueChanged<bool> update) {
      final style = target == _Preview.spotlight;
      final id = target.settingId!;
      return _onFocus(
        target,
        SettingStepper<bool>(
          compact: true,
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
                  _target = target;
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
          _onFocus(
            _Preview.home,
            SettingsFocusOutline(
              focusNode: _homeStart,
              child: SwitchListTile(
                key: const ValueKey('profile-guide-show-spotlight'),
                focusNode: _homeStart,
                title: Text(t.dashboard.showFeatured),
                subtitle: tv ? null : Text(t.dashboard.showFeaturedDescription),
                value: _showSpotlight,
                onChanged: _busy
                    ? null
                    : (value) => setState(() {
                        _showSpotlight = value;
                        _target = _Preview.home;
                        _focusedSource = null;
                      }),
              ),
            ),
          ),
          if (tv && _showSpotlight)
            choice(_Preview.spotlight, t.homeLayout.tvSpotlightStyle, _livingSpotlight, (v) => _livingSpotlight = v),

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
                      _target = _Preview.home;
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
                      _target = _Preview.home;
                    }),
            ),
          for (final source in HomeSpotlightSource.values)
            _onFocus(
              _Preview.home,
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
                        _target = _Preview.home;
                        _focusedSource = null;
                      }),
              ),
              source: source,
            ),
        ]),
        if (tv) ...[
          const SizedBox(height: 12),
          _guideGroup(t.tvSettingsV2.homePreviewStyle, [
            for (final (cinematic, label) in [
              (true, t.showDetailLayout.cinematic),
              (false, t.profileSetupGuide.spotlightClassic),
            ])
              _onFocus(
                _Preview.browse,
                FocusableListTile(
                  key: ValueKey('profile-guide-tv-preview-$cinematic'),
                  title: Text(label),
                  leading: Icon(_tvCinematic == cinematic ? Icons.radio_button_checked : Icons.radio_button_unchecked),
                  selected: _tvCinematic == cinematic,
                  onTap: _busy
                      ? null
                      : () => setState(() {
                          _tvCinematic = cinematic;
                          _target = _Preview.browse;
                          _focusedStyle = null;
                        }),
                ),
                style: cinematic,
              ),
          ]),
        ],
        const SizedBox(height: 12),
        _guideGroup(t.profileSetupGuide.progressHeading, [
          if (!tv) ...[Text(t.homeLayout.progressDescription, style: Theme.of(context).textTheme.bodySmall)],
          for (final split in [false, true])
            _onFocus(
              _Preview.progress,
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
                        _focusedStyle = null;
                        if (tv || PlatformDetector.isTablet(context)) _target = _Preview.progress;
                      }),
              ),
              style: split,
            ),
          if (tv) ...[
            choice(_Preview.watching, t.discover.continueWatching, _episodeThumbnails, (v) => _episodeThumbnails = v),
            choice(_Preview.nextUp, t.discover.nextUp, _nextUpLandscape, (v) => _nextUpLandscape = v),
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
                      if (PlatformDetector.isTablet(context)) _target = _Preview.progress;
                    }),
            ),
          _onFocus(
            _Preview.studios,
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
                                (Theme.of(context).brightness == Brightness.dark
                                    ? MonoPalette.dark
                                    : MonoPalette.light),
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
              _previewContent(context, viewportHeight: height, interactive: _target == _Preview.libraries),
          interactive: _target == _Preview.libraries,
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
              Flexible(
                fit: FlexFit.tight,
                child: Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: FocusableButton(
                    unfocusedOpacity: 1,
                    onPressed: open,
                    child: TextButton.icon(
                      onPressed: open,
                      label: Text(t.common.fullscreen),
                      icon: const Icon(Icons.open_in_full_rounded, size: 17),
                    ),
                  ),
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
                  Expanded(child: Text(t.tvSettingsV2.previewLive, style: Theme.of(context).textTheme.titleSmall)),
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
    final mode = _target == _Preview.home ? _focusedTheme ?? _theme : _theme;
    final palette =
        ThemeProvider.paletteFor(mode, customPalette: custom) ??
        (theme.brightness == Brightness.dark ? MonoPalette.dark : MonoPalette.light);
    final picker = _target == _Preview.libraries;
    final browse = _target == _Preview.browse;
    final progress = _target == _Preview.progress;
    final shelves =
        progress ||
        _target == _Preview.posters ||
        _target == _Preview.watching ||
        _target == _Preview.nextUp ||
        _target == _Preview.studios;
    final content = picker
        ? TvLibraryLayoutPreview(layout: _libraryLayout, viewportHeight: viewportHeight, interactive: interactive)
        : _target == _Preview.details
        ? _showPreview()
        : _target == _Preview.studios
        ? _studioPreview()
        : Stack(
            children: [
              LiveHomePreview(
                showEmptyExample: true,
                layout: _studioDraft.copyWith(
                  spotlightSource: _target == _Preview.home ? _focusedSource ?? _spotlight : _spotlight,
                  splitContinueWatching: progress ? _focusedStyle ?? _split : _split,
                ),
                showSpotlight: _showSpotlight && !shelves,
                phoneCinematic: _cinematic,
                tvCinematic: browse ? _focusedStyle ?? _tvCinematic : _tvCinematic,
                showBrowsePreview: browse,
                tabletMarquee: _marquee,
                tabletTonightPicks: _tonightPicks,
                posterDetails: _posterDetails,
                episodeThumbnails: _episodeThumbnails,
                livingSpotlight: _page == 1 ? _livingSpotlight : null,
                nextUpLandscape: _nextUpLandscape,
                focusedSetting: _target.settingId,
                focusPosters: _target == _Preview.posters || progress,
                viewportHeight: viewportHeight,
              ),
              if (_target == _Preview.menu && _edgeMenu) Positioned.fill(child: IgnorePointer(child: _sampleMenu())),
              if (_target == _Preview.music)
                Positioned.fill(
                  child: Center(
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(_themeMusic ? Icons.music_note : Icons.music_off, size: 52),
                            Text(t.posterDetails.showThemeMusic, style: const TextStyle(fontSize: 24)),
                            const SizedBox(height: 8),
                            Text(t.profileSetupGuide.musicDescription, textAlign: TextAlign.center),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          );
    return Theme(
      data: monoTheme(palette).copyWith(platform: theme.platform),
      child: viewportHeight == null && !picker ? DevicePreviewFrame(child: content) : content,
    );
  }

  Widget _studioPreview() {
    final visible = _studioDraft.arrangeStudios(studioBrands, (brand) => brand.key);
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(t.studios.title, style: const TextStyle(fontSize: 28)),
          const SizedBox(height: 16),
          if (visible.isEmpty) Text(t.messages.noItemsAvailable),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              for (final brand in visible.take(8))
                StudioCard(
                  item: MediaItem.plex(
                    id: brand.key,
                    kind: MediaKind.collection,
                    title: brand.name,
                    raw: {'customStudio': brand.key},
                  ),
                  width: 190,
                  height: 110,
                  onTap: () {},
                ),
            ],
          ),
        ],
      ),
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
                  previewShowLayout: _focusedLayout ?? _showLayout,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

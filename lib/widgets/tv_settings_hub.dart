import 'dart:async';
import 'dart:io' show Platform;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../focus/dpad_navigator.dart';
import '../focus/focusable_button.dart';
import '../focus/focusable_text_field.dart';
import '../focus/key_event_utils.dart';
import '../i18n/strings.g.dart';
import '../profiles/active_profile_provider.dart';
import '../profiles/profile_avatar.dart';
import '../utils/app_identity.dart';
import '../utils/desktop_window_padding.dart';
import '../utils/platform_detector.dart';
import '../services/settings_service.dart';
import '../utils/error_dialog.dart';
import 'app_icon.dart';
import 'focusable_list_tile.dart';
import 'luroka_mark.dart';
import 'settings_surface.dart';
import 'settings_workspace_scope.dart';
import 'setting_tile.dart';
import 'system_clock.dart';
import 'tv_settings_preview.dart';
import 'tv_library_dropdown.dart';
import 'tv_settings_chrome.dart';
import 'appearance_workspace.dart';
import 'mobile_settings_preview.dart';
import 'account_recovery_menu.dart';

class TvSettingsSearchEntry {
  const TvSettingsSearchEntry({
    required this.categoryId,
    required this.title,
    this.settingId,
    this.keywords = '',
    this.advanced = false,
  });
  final String categoryId, title, keywords;
  final String? settingId;
  final bool advanced;
}

class TvSettingsCategory {
  const TvSettingsCategory({
    required this.id,
    required this.title,
    required this.icon,
    required this.builder,
    required this.firstFocus,
    this.description,
    this.onOpen,
    this.advanced = false,
    this.preview = false,
    this.keywords = '',
  });
  final String id, title, keywords;
  final IconData icon;
  final String? description;
  final WidgetBuilder builder;
  final FocusNode firstFocus;
  final VoidCallback? onOpen;
  final bool advanced;

  /// Opt-in live preview. Compact layouts place it above the settings.
  final bool preview;
}

/// Dedicated theme-aware workspace. Selected categories and remote focus are
/// independent; visited pages retain their scroll and local tab state.
class TvSettingsHub extends StatefulWidget {
  const TvSettingsHub({
    super.key,
    required this.categories,
    required this.onExitLeft,
    this.searchEntries = const [],
    this.overview = false,
  });
  final List<TvSettingsCategory> categories;
  final List<TvSettingsSearchEntry> searchEntries;
  final VoidCallback onExitLeft;
  final bool overview;
  @override
  State<TvSettingsHub> createState() => TvSettingsHubState();
}

class TvSettingsHubState extends State<TvSettingsHub> {
  final Map<String, FocusNode> _nodes = {};
  final Map<String, FocusScopeNode> _scopes = {};
  final Map<String, GlobalKey> _settingKeys = {};
  final Map<String, TvSettingsSearchEntry> _registered = {};
  final Set<String> _visited = {};
  final Set<String> _entered = {};
  final _everyday = FocusNode(debugLabel: 'settings_everyday');
  final _advancedFocus = FocusNode(debugLabel: 'settings_advanced');
  final _searchFocus = FocusNode(debugLabel: 'settings_search');
  final _overviewBackFocus = FocusNode(debugLabel: 'settings_overview_back');
  final _previewFocus = FocusNode(debugLabel: 'settings_preview');
  final _help = ValueNotifier<SettingsHelp?>(null);
  final _routeMode = ValueNotifier(false);
  final _subpages = <MaterialPageRoute<Object?>>[];
  late bool _advanced;
  bool _writingMode = false;
  bool _showCategory = false;
  String? _selected;
  bool get _hasOverview => widget.overview && MediaQuery.sizeOf(context).width >= 600;
  FocusNode _node(String id) => _nodes.putIfAbsent(id, () => FocusNode(debugLabel: 'SettingsCategory:$id'));
  FocusScopeNode _scope(String id) => _scopes.putIfAbsent(
    id,
    () => FocusScopeNode(
      debugLabel: 'SettingsContent:$id',
      directionalTraversalEdgeBehavior: TraversalEdgeBehavior.parentScope,
    ),
  );
  List<TvSettingsCategory> get _visible => widget.categories.where((c) => !c.advanced || _advanced).toList();
  TvSettingsCategory? get _category => _visible.where((c) => c.id == _selected).firstOrNull ?? _visible.firstOrNull;

  @override
  void initState() {
    super.initState();
    _advanced = SettingsService.instanceOrNull?.read(_modePreference) ?? false;
    _routeMode.value = _advanced;
  }

  BoolPref get _modePreference =>
      PlatformDetector.isTV() ? SettingsService.tvSettingsAdvancedMode : SettingsService.mobileSettingsAdvancedMode;

  void requestFocus() {
    if (_hasOverview && _showCategory) {
      _focusContent();
      return;
    }
    final category = _category;
    if (category != null) _node(category.id).requestFocus();
  }

  void _returnToOverview() {
    _help.value = null;
    setState(() => _showCategory = false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && !_showCategory) requestFocus();
    });
  }

  void _focusContent() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final category = _category;
      if (category == null) return;
      if (_entered.add(category.id) && category.firstFocus.context != null) {
        category.firstFocus.requestFocus();
        return;
      }
      final scope = _scope(category.id);
      final previous = scope.focusedChild;
      if (previous != null && previous.canRequestFocus) {
        previous.requestFocus();
      } else if (category.firstFocus.context != null) {
        category.firstFocus.requestFocus();
      } else {
        final nodes = scope.traversalDescendants.where((n) => n.canRequestFocus && !n.skipTraversal);
        if (nodes.isNotEmpty) {
          nodes.first.requestFocus();
        } else if (_hasOverview) {
          _overviewBackFocus.requestFocus();
        }
      }
    });
    // Returning from the preview does not rebuild the category. Ensure the
    // deferred focus request runs even when there is no animation or new frame.
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  void _select(TvSettingsCategory category, {bool enter = false}) {
    if (_selected != category.id) _help.value = null;
    setState(() {
      _selected = category.id;
      _visited.add(category.id);
      if (_hasOverview) _showCategory = true;
    });
    if (enter) _focusContent();
  }

  Future<void> _mode(bool advanced) async {
    if (_advanced == advanced || _writingMode) return;
    _writingMode = true;
    try {
      await SettingsService.instanceOrNull?.write(_modePreference, advanced);
      if (!mounted) return;
      setState(() {
        _advanced = advanced;
        // Registrations from the previous mode may describe controls that are
        // now hidden. Re-register the mounted pages for the current mode.
        _registered.clear();
        if (!_visible.any((c) => c.id == _selected)) _selected = _visible.firstOrNull?.id;
      });
      _routeMode.value = advanced;
      if (!advanced) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted && FocusManager.instance.primaryFocus?.context == null) requestFocus();
        });
      }
    } catch (_) {
      if (mounted) unawaited(showErrorDialog(context, t.household.saveFailed));
    } finally {
      _writingMode = false;
    }
  }

  void _back() {
    if (_hasOverview) {
      if (_showCategory) {
        _returnToOverview();
      } else {
        widget.onExitLeft();
      }
      return;
    }
    final category = _category;
    if (category != null && (_scope(category.id).hasFocus || _previewFocus.hasFocus)) {
      _node(category.id).requestFocus();
    } else {
      widget.onExitLeft();
    }
  }

  void _focusSetting(String? id) {
    final target = _settingKeys['${_category?.id}:$id']?.currentContext;
    if (target == null) {
      _focusContent();
      return;
    }
    final appearance = target.findAncestorStateOfType<AppearanceWorkspaceState>();
    if (appearance?.revealSetting(id) == true) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _focusSetting(id);
      });
      return;
    }
    Scrollable.ensureVisible(target, alignment: .2);
    FocusNode? found;
    void visit(Element element) {
      final candidate = element.widget;
      if (candidate is Focus && candidate.focusNode?.canRequestFocus == true && !candidate.skipTraversal) {
        found ??= candidate.focusNode;
      }
      if (found == null) element.visitChildElements(visit);
    }

    (target as Element).visitChildElements(visit);
    if (found != null) {
      found!.requestFocus();
    } else {
      _focusContent();
    }
  }

  Future<Object?> _openSubpage(
    BuildContext context,
    WidgetBuilder builder,
    String title, {
    List<String>? parent,
  }) async {
    final path = [
      ...(parent ?? [t.settings.title, if (_category case final category?) category.title]),
      title,
    ];
    final navigator = Navigator.of(context);
    final route = MaterialPageRoute<Object?>(
      builder: (context) => TvSettingsNavigation(
        subpage: true,
        open: (context, next, label) => _openSubpage(context, next, label, parent: path),
        child: Focus(
          canRequestFocus: false,
          onKeyEvent: (_, event) => handleBackKeyNavigation(context, event),
          child: Material(
            child: DecoratedBox(
              decoration: tvSettingsBackdrop(Theme.of(context)),
              child: SafeArea(
                child: Column(
                  children: [
                    Padding(
                      padding: tvSettingsInsets(MediaQuery.sizeOf(context).width).copyWith(top: 14),
                      child: ValueListenableBuilder<bool>(
                        valueListenable: _routeMode,
                        builder: (_, advanced, _) => TvSettingsHeader(
                          path: path,
                          advanced: advanced,
                          onBack: () => Navigator.of(context).maybePop(),
                          onMode: _mode,
                          onSearch: () => _search(context),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: tvSettingsInsets(MediaQuery.sizeOf(context).width),
                        child: SettingsSurface(child: Builder(builder: builder)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
    _subpages.add(route);
    try {
      return await navigator.push<Object?>(route);
    } finally {
      _subpages.remove(route);
    }
  }

  Future<void> _search([BuildContext? routeContext]) async {
    final all = <String, TvSettingsSearchEntry>{};
    for (final c in widget.categories) {
      all['category:${c.id}'] = TvSettingsSearchEntry(
        categoryId: c.id,
        title: c.title,
        keywords: '${c.keywords} ${c.description ?? ''}',
      );
    }
    // Explicit entries provide synonyms and advanced-mode metadata even after
    // the page has been visited and registered its ordinary visible rows.
    for (final entry in [..._registered.values, ...widget.searchEntries]) {
      all['${entry.categoryId}:${entry.settingId ?? entry.title}'] = entry;
    }
    final picked = await showDialog<TvSettingsSearchEntry>(
      context: routeContext ?? context,
      useRootNavigator: routeContext == null,
      builder: (_) => _SettingsSearchDialog(entries: all.values.toList()),
    );
    if (!mounted || picked == null) return;
    final category = widget.categories.where((c) => c.id == picked.categoryId).firstOrNull;
    if (category == null) return;
    // Let drafts and other guarded pages handle Back before leaving them.
    while (_subpages.lastOrNull?.isCurrent == true) {
      final route = _subpages.last;
      final blocked = route.popDisposition != RoutePopDisposition.pop;
      await route.navigator?.maybePop();
      if (blocked || !mounted || route.isCurrent) return;
      _subpages.remove(route);
    }
    if ((category.advanced || picked.advanced) && !_advanced) {
      await _mode(true);
      if (!mounted || !_advanced) return;
    }
    if (!PlatformDetector.isTV() || MediaQuery.sizeOf(context).width < 600) {
      await _openMobile(category, settingId: picked.settingId);
      return;
    }
    _select(category);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _focusSetting(picked.settingId);
    });
  }

  @override
  void dispose() {
    for (final node in _nodes.values) {
      node.dispose();
    }
    for (final node in _scopes.values) {
      node.dispose();
    }
    _everyday.dispose();
    _advancedFocus.dispose();
    _searchFocus.dispose();
    _overviewBackFocus.dispose();
    _previewFocus.dispose();
    _help.dispose();
    _routeMode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!PlatformDetector.isTV() || MediaQuery.sizeOf(context).width < 600) return _buildMobile(context);
    final category = _category;
    final overview = _hasOverview;
    final onOverview = overview && !_showCategory;
    if (!overview && category != null) _visited.add(category.id);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final viewportWidth = MediaQuery.sizeOf(context).width;
    final compact = viewportWidth < 1200;
    final headerTextScale = MediaQuery.textScalerOf(context).scale(16) / 16;
    final narrowHeader = viewportWidth < 850 * headerTextScale;
    final active = context.watch<ActiveProfileProvider?>();
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _back();
      },
      child: Scaffold(
        body: Focus(
          canRequestFocus: false,
          onKeyEvent: (_, event) =>
              event.logicalKey.isBackKey ? handleBackKeyAction(event, _back) : KeyEventResult.ignored,
          child: DecoratedBox(
            decoration: tvSettingsBackdrop(theme),
            child: SafeArea(
              child: Padding(
                // macOS transparent titlebar: keep the header clear of the
                // traffic lights at the window's top-left.
                padding: overview
                    ? tvSettingsInsets(viewportWidth).copyWith(
                        top: 14,
                        bottom: 20,
                        left:
                            tvSettingsInsets(viewportWidth).left +
                            (Platform.isMacOS ? DesktopWindowPadding.macOSLeftCurrent : 0.0),
                      )
                    : EdgeInsets.fromLTRB(
                        24 + (Platform.isMacOS ? DesktopWindowPadding.macOSLeftCurrent : 0.0),
                        12,
                        24,
                        20,
                      ),
                child: Column(
                  children: [
                    if (overview)
                      TvSettingsHeader(
                        path: [t.settings.title, if (!onOverview && category != null) category.title],
                        advanced: _advanced,
                        onBack: onOverview ? null : _returnToOverview,
                        onDown: requestFocus,
                        onMode: _mode,
                        onSearch: _search,
                        backFocus: _overviewBackFocus,
                        simpleFocus: _everyday,
                        advancedFocus: _advancedFocus,
                        searchFocus: _searchFocus,
                      )
                    else
                      SizedBox(
                        height: 58,
                        child: Row(
                          children: [
                            const LurokaMark(size: 30),
                            const SizedBox(width: 10),
                            if (!narrowHeader)
                              Text(
                                AppIdentity.name.toUpperCase(),
                                style: theme.textTheme.titleLarge?.copyWith(
                                  letterSpacing: 2,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            if (!narrowHeader)
                              Container(
                                height: 28,
                                width: 1,
                                margin: const EdgeInsets.symmetric(horizontal: 22),
                                color: colors.outlineVariant,
                              ),
                            if (!narrowHeader) const Icon(Icons.settings_outlined, size: 24),
                            if (!narrowHeader) const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                t.settings.title,
                                style: theme.textTheme.titleLarge,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            _tvModeSwitch(compact: narrowHeader),
                            const SizedBox(width: 10),
                            FocusableButton(
                              focusNode: _searchFocus,
                              onPressed: _search,
                              onNavigateDown: requestFocus,
                              child: IconButton(
                                tooltip: t.lurokaWorkspace.searchSettings,
                                onPressed: _search,
                                icon: const Icon(Icons.search_rounded),
                              ),
                            ),
                            if (active?.active != null)
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 14),
                                child: ProfileAvatar(
                                  profile: active!.active!,
                                  size: 32,
                                  avatarUrl: active.avatarUrlFor(active.active!.id),
                                ),
                              ),
                            if (!narrowHeader) ...[const SizedBox(width: 10), const SystemClock()],
                          ],
                        ),
                      ),
                    SizedBox(height: compact ? 8 : 18),
                    if (overview && !onOverview && category?.description != null) ...[
                      Padding(
                        padding: const EdgeInsets.only(top: 4, bottom: 12),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                category!.description!,
                                style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                              ),
                            ),
                            if (!narrowHeader)
                              Padding(
                                padding: const EdgeInsetsDirectional.only(start: 16),
                                child: Text(
                                  t.tvSettingsV2.settingsSaved,
                                  style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                    Expanded(
                      child: Builder(
                        builder: (context) {
                          final detail = LayoutBuilder(
                            builder: (context, bounds) => Row(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                if (!overview)
                                  SizedBox(
                                    width: (bounds.maxWidth * .19).clamp(160, 260),
                                    child: SettingsSurface(
                                      child: ListView(
                                        children: [
                                          for (final (index, entry) in _visible.indexed)
                                            Padding(
                                              padding: const EdgeInsets.only(bottom: 8),
                                              child: Focus(
                                                canRequestFocus: false,
                                                onKeyEvent: (_, event) {
                                                  if (!event.isActionable) return KeyEventResult.ignored;
                                                  if (event.logicalKey == LogicalKeyboardKey.arrowRight) {
                                                    _select(entry, enter: true);
                                                    return KeyEventResult.handled;
                                                  }
                                                  if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
                                                    return KeyEventResult.handled;
                                                  }
                                                  if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
                                                    if (index + 1 < _visible.length) {
                                                      _node(_visible[index + 1].id).requestFocus();
                                                    }
                                                    return KeyEventResult.handled;
                                                  }
                                                  if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
                                                    if (index > 0) {
                                                      _node(_visible[index - 1].id).requestFocus();
                                                    } else {
                                                      (_advanced ? _advancedFocus : _everyday).requestFocus();
                                                    }
                                                    return KeyEventResult.handled;
                                                  }
                                                  return KeyEventResult.ignored;
                                                },
                                                child: ListTileTheme.merge(
                                                  minTileHeight: compact ? 56 : 64,
                                                  titleTextStyle: theme.textTheme.bodyMedium?.copyWith(
                                                    fontSize: compact ? 15 : 17,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                  selectedTileColor: colors.primary.withValues(alpha: .16),
                                                  selectedColor: colors.onSurface,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius: BorderRadius.circular(12),
                                                  ),
                                                  child: FocusableListTile(
                                                    focusNode: _node(entry.id),
                                                    selected: category?.id == entry.id,
                                                    leading: AppIcon(entry.icon, size: 22),
                                                    title: Text(entry.title, maxLines: 2),
                                                    contentPadding: const EdgeInsets.symmetric(
                                                      horizontal: 10,
                                                      vertical: 4,
                                                    ),
                                                    onTap: () => _select(entry, enter: true),
                                                  ),
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  ),
                                if (!overview) SizedBox(width: compact ? 12 : 22),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.stretch,
                                    children: [
                                      if (!overview && category != null)
                                        Padding(
                                          padding: EdgeInsets.fromLTRB(16, 0, 16, compact ? 10 : 16),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                category.title,
                                                style: theme.textTheme.headlineMedium?.copyWith(
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: compact ? 22 : 26,
                                                ),
                                              ),
                                              if (category.description?.isNotEmpty == true) ...[
                                                const SizedBox(height: 6),
                                                Text(
                                                  category.description!,
                                                  style: theme.textTheme.bodyMedium?.copyWith(
                                                    color: colors.onSurfaceVariant,
                                                    fontSize: 14,
                                                  ),
                                                ),
                                              ],
                                            ],
                                          ),
                                        ),
                                      if (category?.id == 'subtitles' && bounds.maxWidth < 740)
                                        TvSettingsPreviewPanel(
                                          categoryId: 'subtitles',
                                          help: _help,
                                          previewFocus: _previewFocus,
                                          onReturn: _focusContent,
                                          pinned: true,
                                        )
                                      else if ((category?.preview ?? false) &&
                                          bounds.maxWidth < (overview ? 740 : 1050))
                                        ValueListenableBuilder<SettingsHelp?>(
                                          valueListenable: _help,
                                          builder: (_, help, _) => MobileSettingsPreviewFrame(
                                            focusedSetting: help?.settingId,
                                            categoryId:
                                                category!.id == 'library' &&
                                                    help?.title == t.homeLayout.episodeThumbnails
                                                ? 'home'
                                                : category.id,
                                            previewFocus: _previewFocus,
                                            onReturn: _focusContent,
                                            showBrowsePreview:
                                                help?.settingId == SettingsService.cinematicTvHomePreview.key,
                                            showLibraryPicker:
                                                category.id == 'library' && help?.settingId == tvLibraryLayoutSettingId,
                                          ),
                                        ),
                                      Expanded(
                                        child: IndexedStack(
                                          index: widget.categories
                                              .indexWhere((c) => c.id == category?.id)
                                              .clamp(0, widget.categories.length - 1),
                                          children: [
                                            for (final c in widget.categories)
                                              ExcludeFocus(
                                                excluding: c.id != category?.id,
                                                child: TickerMode(
                                                  enabled: c.id == category?.id,
                                                  child: !_visited.contains(c.id)
                                                      ? const SizedBox.shrink()
                                                      : FocusScope(
                                                          node: _scope(c.id),
                                                          child: Focus(
                                                            canRequestFocus: false,
                                                            onKeyEvent: (_, event) {
                                                              if (event.isActionable &&
                                                                  c.preview &&
                                                                  event.logicalKey ==
                                                                      (Directionality.of(context) == TextDirection.ltr
                                                                          ? LogicalKeyboardKey.arrowRight
                                                                          : LogicalKeyboardKey.arrowLeft) &&
                                                                  _previewFocus.canRequestFocus &&
                                                                  _previewFocus.context != null) {
                                                                _previewFocus.requestFocus();
                                                                return KeyEventResult.handled;
                                                              }
                                                              if (event.isActionable &&
                                                                  !overview &&
                                                                  event.logicalKey == LogicalKeyboardKey.arrowLeft) {
                                                                _node(c.id).requestFocus();
                                                                return KeyEventResult.handled;
                                                              }
                                                              return KeyEventResult.ignored;
                                                            },
                                                            child: SettingsWorkspaceScope(
                                                              help: _help,
                                                              categoryId: c.id,
                                                              advanced: _advanced,
                                                              settingKeys: _settingKeys,
                                                              onRegistered: (id, title, description) =>
                                                                  _registered['${c.id}:$id'] = TvSettingsSearchEntry(
                                                                    categoryId: c.id,
                                                                    title: title,
                                                                    settingId: id,
                                                                    keywords: description,
                                                                  ),
                                                              child: c.onOpen == null && overview
                                                                  ? TvSettingsNavigation(
                                                                      open: _openSubpage,
                                                                      child: SettingsSurface(
                                                                        child: Builder(builder: c.builder),
                                                                      ),
                                                                    )
                                                                  : SettingsSurface(
                                                                      child: c.onOpen == null
                                                                          ? Builder(builder: c.builder)
                                                                          : SingleChildScrollView(
                                                                              child: SettingNavigationTile(
                                                                                icon: c.icon,
                                                                                title: c.title,
                                                                                subtitle: c.description,
                                                                                onTap: c.onOpen,
                                                                              ),
                                                                            ),
                                                                    ),
                                                            ),
                                                          ),
                                                        ),
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if ((category?.preview ?? false) && bounds.maxWidth >= (overview ? 740 : 1050))
                                  SizedBox(
                                    width: overview
                                        ? bounds.maxWidth * .485
                                        : (bounds.maxWidth * .30).clamp(150.0, 400.0),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.only(start: overview ? 16 : 4),
                                      child: TvSettingsPreviewPanel(
                                        categoryId: category!.id,
                                        help: _help,
                                        previewFocus: _previewFocus,
                                        onReturn: _focusContent,
                                        pinned: overview,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          );
                          if (!overview) return detail;
                          return Stack(
                            fit: StackFit.expand,
                            children: [
                              if (onOverview) _buildTvOverview(),
                              Offstage(
                                key: const ValueKey('tv-settings-detail'),
                                offstage: onOverview,
                                child: ExcludeFocus(
                                  excluding: onOverview,
                                  child: TickerMode(enabled: !onOverview, child: detail),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _tvModeSwitch({required bool compact}) {
    final colors = Theme.of(context).colorScheme;
    final buttons = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final advanced in [false, true])
          Semantics(
            selected: _advanced == advanced,
            child: FocusableButton(
              focusNode: advanced ? _advancedFocus : _everyday,
              onNavigateDown: requestFocus,
              onPressed: () => _mode(advanced),
              child: TextButton(
                style: TextButton.styleFrom(
                  backgroundColor: _advanced == advanced ? colors.primary : null,
                  foregroundColor: _advanced == advanced ? colors.onPrimary : colors.onSurfaceVariant,
                  padding: EdgeInsets.symmetric(horizontal: compact ? 10 : 16),
                ),
                onPressed: () => _mode(advanced),
                child: Text(advanced ? t.settings.advanced : t.tvSettingsV2.simple),
              ),
            ),
          ),
      ],
    );
    return buttons;
  }

  Widget _buildTvOverview() {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final categories = _visible;
    final split = (categories.length + 1) ~/ 2;
    final columns = [categories.take(split).toList(), categories.skip(split).toList()];
    final headings = [t.tvSettingsV2.watchingAppearance, t.tvSettingsV2.accountsSystem];
    final isLtr = Directionality.of(context) == TextDirection.ltr;
    final width = MediaQuery.sizeOf(context).width;
    final titleSize = (width / 68).clamp(15.0, 27.0);
    final subtitleSize = (width / 84).clamp(12.0, 21.0);
    final rowHeight = MediaQuery.textScalerOf(context).scale((width / 18.5).clamp(50.0, 104.0));

    return SingleChildScrollView(
      key: const PageStorageKey('tv-settings-overview'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: Text(
              t.tvSettingsV2.settingsSaved,
              style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant, fontSize: subtitleSize),
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final (column, entries) in columns.indexed) ...[
                if (column > 0) SizedBox(width: (width * .027).clamp(16.0, 52.0)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        headings[column],
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: subtitleSize,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Material(
                        color: colors.surface,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                          side: BorderSide(color: colors.outlineVariant),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: SettingsSurfaceScope(
                          largeTargets: true,
                          child: Column(
                            children: [
                              for (final (row, entry) in entries.indexed) ...[
                                if (row > 0)
                                  Divider(
                                    height: 1,
                                    indent: 14,
                                    endIndent: 14,
                                    color: colors.outlineVariant.withValues(alpha: .5),
                                  ),
                                Focus(
                                  canRequestFocus: false,
                                  onKeyEvent: (_, event) {
                                    if (!event.isActionable) return KeyEventResult.ignored;
                                    final key = event.logicalKey;
                                    if (!key.isUpKey && !key.isDownKey && !key.isLeftKey && !key.isRightKey) {
                                      return KeyEventResult.ignored;
                                    }
                                    final next = switch (key) {
                                      LogicalKeyboardKey.arrowUp =>
                                        row > 0 ? _node(entries[row - 1].id) : (_advanced ? _advancedFocus : _everyday),
                                      LogicalKeyboardKey.arrowDown when row + 1 < entries.length => _node(
                                        entries[row + 1].id,
                                      ),
                                      LogicalKeyboardKey.arrowLeft || LogicalKeyboardKey.arrowRight
                                          when key.isRightKey == (isLtr == (column == 0)) &&
                                              columns[1 - column].isNotEmpty =>
                                        _node(columns[1 - column][row.clamp(0, columns[1 - column].length - 1)].id),
                                      _ => null,
                                    };
                                    next?.requestFocus();
                                    return KeyEventResult.handled;
                                  },
                                  child: SizedBox(
                                    height: rowHeight,
                                    child: ListTileTheme.merge(
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                      child: FocusableListTile(
                                        key: ValueKey('tv-settings-category-${entry.id}'),
                                        focusNode: _node(entry.id),
                                        autofocus: entry.id == _category?.id,
                                        contentPadding: const EdgeInsets.symmetric(horizontal: 14),
                                        horizontalTitleGap: 12,
                                        minLeadingWidth: 24,
                                        leading: AppIcon(entry.icon, size: titleSize + 4, color: colors.primary),
                                        title: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              entry.title,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: theme.textTheme.titleMedium?.copyWith(
                                                fontSize: titleSize,
                                                fontWeight: FontWeight.w600,
                                                height: 1.2,
                                              ),
                                            ),
                                            if (entry.description?.isNotEmpty == true) ...[
                                              const SizedBox(height: 3),
                                              Text(
                                                entry.description!,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: theme.textTheme.bodyMedium?.copyWith(
                                                  fontSize: subtitleSize,
                                                  color: colors.onSurfaceVariant,
                                                  height: 1.2,
                                                ),
                                              ),
                                            ],
                                          ],
                                        ),
                                        trailing: Icon(
                                          Directionality.of(context) == TextDirection.ltr
                                              ? Icons.chevron_right_rounded
                                              : Icons.chevron_left_rounded,
                                          color: colors.onSurfaceVariant,
                                        ),
                                        onTap: () => _select(entry, enter: true),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMobile(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final active = context.watch<ActiveProfileProvider?>();
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const LurokaMark(size: 27),
            const SizedBox(width: 10),
            Flexible(child: Text(t.settings.title, overflow: TextOverflow.ellipsis)),
          ],
        ),
        actions: [
          const AccountRecoveryMenu(),
          if (active?.active != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: ProfileAvatar(
                profile: active!.active!,
                size: 32,
                avatarUrl: active.avatarUrlFor(active.active!.id),
              ),
            ),
          IconButton(
            tooltip: t.lurokaWorkspace.searchSettings,
            onPressed: _search,
            icon: const Icon(Icons.search_rounded),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: SettingsSurface(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  color: colors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: colors.outlineVariant.withValues(alpha: .45)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(5),
                  child: Row(
                    children: [
                      for (final advanced in [false, true])
                        Expanded(
                          child: TextButton(
                            key: ValueKey('mobile-settings-mode-${advanced ? 'advanced' : 'simple'}'),
                            onPressed: _writingMode ? null : () => _mode(advanced),
                            style: TextButton.styleFrom(
                              minimumSize: const Size(0, 48),
                              backgroundColor: _advanced == advanced ? colors.primary : Colors.transparent,
                              foregroundColor: _advanced == advanced ? colors.onPrimary : colors.onSurfaceVariant,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
                            ),
                            child: Text(
                              advanced ? t.settings.advanced : t.tvSettingsV2.simple,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 12, 4, 20),
                child: Text(
                  t.tvSettingsV2.settingsSaved,
                  style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                ),
              ),
              for (final entry in _visible)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Material(
                    color: theme.colorScheme.surfaceContainerLow,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: BorderSide(color: theme.colorScheme.outlineVariant.withValues(alpha: .5)),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: ListTileTheme.merge(
                      minTileHeight: 72,
                      child: FocusableListTile(
                        key: ValueKey('mobile-settings-category-${entry.id}'),
                        dense: false,
                        visualDensity: VisualDensity.standard,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        leading: Container(
                          width: 46,
                          height: 46,
                          decoration: BoxDecoration(
                            color: colors.primary.withValues(alpha: .12),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Center(child: AppIcon(entry.icon, color: colors.primary, size: 23)),
                        ),
                        title: Text(
                          entry.title,
                          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        subtitle: entry.description == null
                            ? null
                            : Text(entry.description!, maxLines: 2, overflow: TextOverflow.ellipsis),
                        trailing: Icon(Icons.chevron_right_rounded, color: colors.onSurfaceVariant),
                        onTap: () => _openMobile(entry),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openMobile(TvSettingsCategory category, {String? settingId}) async {
    setState(() => _selected = category.id);
    final closed = Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => Scaffold(
          appBar: AppBar(title: Text(category.title)),
          body: SafeArea(
            top: false,
            minimum: const EdgeInsets.only(bottom: 12),
            child: SettingsWorkspaceScope(
              help: _help,
              categoryId: category.id,
              advanced: _advanced,
              settingKeys: _settingKeys,
              onRegistered: (id, title, description) => _registered['${category.id}:$id'] = TvSettingsSearchEntry(
                categoryId: category.id,
                title: title,
                settingId: id,
                keywords: description,
              ),
              child: SettingsSurface(child: _MobileSettingsCategory(category: category)),
            ),
          ),
        ),
      ),
    );
    if (settingId != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _focusSetting(settingId);
      });
    }
    await closed;
  }
}

/// Keeps a compact preview visible while settings scroll; it can be collapsed
/// when the viewer wants more room for the form.
class _MobileSettingsCategory extends StatefulWidget {
  const _MobileSettingsCategory({required this.category});
  final TvSettingsCategory category;

  @override
  State<_MobileSettingsCategory> createState() => _MobileSettingsCategoryState();
}

class _MobileSettingsCategoryState extends State<_MobileSettingsCategory> {
  bool? _expanded;

  @override
  Widget build(BuildContext context) {
    final showPreview =
        PlatformDetector.isMobile(context) && (const {'appearance', 'library'}.contains(widget.category.id) ||
            (widget.category.id == 'home' && !PlatformDetector.isTablet(context)));
    if (!showPreview) return Builder(builder: widget.category.builder);
    final size = MediaQuery.sizeOf(context);
    final tablet = PlatformDetector.isTablet(context);
    _expanded ??= size.height >= 500;
    final preview = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (_expanded!) MobileSettingsPreviewFrame(categoryId: widget.category.id),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton.icon(
            key: const ValueKey('mobile-settings-preview-toggle'),
            onPressed: () => setState(() => _expanded = !_expanded!),
            icon: Icon(_expanded! ? Icons.expand_less_rounded : Icons.visibility_outlined, size: 18),
            label: Text(t.tvSettingsV2.previewLive),
          ),
        ),
      ],
    );
    final settings = Builder(builder: widget.category.builder);
    if (tablet && _expanded! && size.width >= 900 && size.width > size.height) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 3, child: settings),
          Expanded(
            flex: 2,
            child: Padding(padding: const EdgeInsets.only(top: 14), child: preview),
          ),
        ],
      );
    }
    return Column(
      children: [
        preview,
        Expanded(child: settings),
      ],
    );
  }
}

class _SettingsSearchDialog extends StatefulWidget {
  const _SettingsSearchDialog({required this.entries});
  final List<TvSettingsSearchEntry> entries;
  @override
  State<_SettingsSearchDialog> createState() => _SettingsSearchDialogState();
}

class _SettingsSearchDialogState extends State<_SettingsSearchDialog> {
  final _query = TextEditingController();
  final _first = FocusNode();
  @override
  void dispose() {
    _query.dispose();
    _first.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final query = _query.text.trim().toLowerCase();
    final results = widget.entries
        .where((e) => query.isEmpty ? e.settingId == null : '${e.title} ${e.keywords}'.toLowerCase().contains(query))
        .toList();
    return Dialog(
      child: SizedBox(
        width: 640,
        height: MediaQuery.sizeOf(context).height * .75,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              FocusableTextField(
                controller: _query,
                autofocus: true,
                decoration: InputDecoration(
                  labelText: t.lurokaWorkspace.searchSettings,
                  prefixIcon: const Icon(Icons.search_rounded),
                ),
                onChanged: (_) => setState(() {}),
                onNavigateDown: _first.requestFocus,
                onSubmitted: (_) => _first.requestFocus(),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.builder(
                  itemCount: results.length,
                  itemBuilder: (context, index) => FocusableListTile(
                    focusNode: index == 0 ? _first : null,
                    title: Text(results[index].title),
                    subtitle: results[index].advanced ? Text(t.settings.advanced) : null,
                    onTap: () => Navigator.of(context).pop(results[index]),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../i18n/strings.g.dart';
import '../../media/studio_brands.dart';
import '../../media/home_layout.dart';
import '../../providers/home_layout_provider.dart';
import '../../utils/error_dialog.dart';
import '../../widgets/app_menu.dart';
import '../../widgets/focusable_list_tile.dart';
import '../../widgets/settings_page.dart';
import '../../widgets/settings_surface.dart';
import '../../widgets/studio_card.dart';
import '../../widgets/tv_settings_chrome.dart';
import '../../media/media_item.dart';
import '../../media/media_backend.dart';
import '../../media/media_kind.dart';
import '../../focus/focusable_button.dart';
import '../../focus/key_event_utils.dart';
import '../../providers/studios_provider.dart';
import '../../utils/platform_detector.dart';

/// Profile-owned studio visibility and ordering, usable with a TV remote.
class StudioPreferencesScreen extends StatefulWidget {
  const StudioPreferencesScreen({super.key, this.draft, this.onDraftChanged, this.previewTheme});
  final HomeLayout? draft;
  final ValueChanged<HomeLayout>? onDraftChanged;
  final ThemeData? previewTheme;
  @override
  State<StudioPreferencesScreen> createState() => _StudioPreferencesScreenState();
}

class _StudioPreferencesScreenState extends State<StudioPreferencesScreen> {
  HomeLayout? _draft;
  HomeLayout? _optimistic;
  int _pending = 0;

  @override
  void initState() {
    super.initState();
    _draft = widget.draft;
  }

  List<StudioBrand> _ordered(HomeLayout layout) {
    final positions = {for (final (index, key) in layout.studioOrder.indexed) key: index};
    final ordered = studioBrands.indexed.toList()
      ..sort((a, b) {
        final compare = (positions[a.$2.key] ?? positions.length).compareTo(positions[b.$2.key] ?? positions.length);
        return compare == 0 ? a.$1.compareTo(b.$1) : compare;
      });
    return ordered.map((entry) => entry.$2).toList();
  }

  HomeLayout _current(HomeLayoutProvider provider) => _draft ?? _optimistic ?? provider.layout;

  void _update(HomeLayout next, HomeLayoutProvider provider) {
    if (_draft != null) {
      setState(() => _draft = next);
      widget.onDraftChanged?.call(next);
      return;
    }
    // Keep rapid switches responsive while the profile-owned write queue
    // persists each snapshot in order. Intermediate notifications must not
    // roll the visible selection back over later taps.
    setState(() {
      _optimistic = next;
      _pending++;
    });
    provider
        .setStudios(order: next.studioOrder, hidden: next.hiddenStudios)
        .then(
          (_) {},
          onError: (Object _) {
            if (mounted) showErrorDialog(context, t.homeLayout.saveFailed);
          },
        )
        .whenComplete(() {
          if (!mounted) return;
          setState(() {
            _pending--;
            if (_pending == 0) _optimistic = null;
          });
        });
  }

  void _toggle(StudioBrand brand, bool visible, HomeLayoutProvider provider) {
    final layout = _current(provider);
    final hidden = {...layout.hiddenStudios};
    visible ? hidden.remove(brand.key) : hidden.add(brand.key);
    _update(layout.copyWith(hiddenStudios: hidden), provider);
  }

  void _setAll(bool visible, HomeLayoutProvider provider) {
    final layout = _current(provider);
    final hidden = {...layout.hiddenStudios};
    final keys = studioBrands.map((brand) => brand.key);
    visible ? hidden.removeAll(keys) : hidden.addAll(keys);
    _update(layout.copyWith(hiddenStudios: hidden), provider);
  }

  Future<void> _edit(
    BuildContext anchor,
    StudioBrand brand,
    List<StudioBrand> ordered,
    HomeLayoutProvider provider,
  ) async {
    final index = ordered.indexOf(brand);
    final box = anchor.findRenderObject();
    final action = await showAdaptiveAppMenu<String>(
      anchor,
      title: brand.name,
      anchorRect: box is RenderBox && box.hasSize ? box.localToGlobal(Offset.zero) & box.size : null,
      anchorAlignment: AppMenuAnchorAlignment.end,
      focusFirstItem: true,
      entries: [
        if (index > 0) AppMenuItem(value: 'up', label: t.homeLayout.moveUp),
        if (index + 1 < ordered.length) AppMenuItem(value: 'down', label: t.homeLayout.moveDown),
      ],
    );
    if (!mounted || action == null) return;
    final layout = _current(provider);
    final keys = _ordered(layout).map((item) => item.key).toList();
    final currentIndex = keys.indexOf(brand.key);
    final target = currentIndex + (action == 'up' ? -1 : 1);
    if (currentIndex < 0 || target < 0 || target >= keys.length) return;
    _move(provider, currentIndex, target);
  }

  void _move(HomeLayoutProvider provider, int from, int target) {
    final layout = _current(provider);
    final keys = _ordered(layout).map((item) => item.key).toList();
    keys.insert(target, keys.removeAt(from));
    final order = [...keys, ...layout.studioOrder.where((key) => !keys.contains(key))];
    _update(layout.copyWith(studioOrder: order), provider);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HomeLayoutProvider>();
    final layout = _current(provider);
    final brands = _ordered(layout);
    final visible = brands.where((brand) => !layout.hiddenStudios.contains(brand.key)).toList();
    final tv = PlatformDetector.isTV();
    final actions = Row(
      children: [
        Expanded(
          child: FocusableListTile(
            key: const ValueKey('studio-show-all'),
            leading: const Icon(Icons.visibility_outlined),
            title: Text(t.homeLayout.showAllStudios),
            onTap: () => _setAll(true, provider),
          ),
        ),
        Expanded(
          child: FocusableListTile(
            key: const ValueKey('studio-hide-all'),
            leading: const Icon(Icons.visibility_off_outlined),
            title: Text(t.homeLayout.hideAllStudios),
            onTap: () => _setAll(false, provider),
          ),
        ),
      ],
    );
    final rows = [
      for (final (index, brand) in brands.indexed)
        Row(
          key: ValueKey(brand.key),
          children: [
            if (!tv) ReorderableDragStartListener(index: index, child: const Padding(
              padding: EdgeInsets.all(8), child: Icon(Icons.drag_indicator))),
            Expanded(
              child: FocusableSwitchListTile(
                key: ValueKey('studio-pref-${brand.key}'),
                autofocus: tv && index == 0,
                title: Text(brand.name),
                secondary: tv ? SizedBox(width: 27, child: Text('${index + 1}')) : null,
                horizontalTitleGap: tv ? 5 : null,
                minLeadingWidth: tv ? 27 : null,
                value: !layout.hiddenStudios.contains(brand.key),
                onChanged: (visible) => _toggle(brand, visible, provider),
              ),
            ),
            Builder(
              builder: (context) {
                void reorder() => _edit(context, brand, brands, provider);
                return FocusableButton(
                  onPressed: reorder,
                  borderRadius: tv ? 10 : 100,
                  child: IconButton(
                    key: ValueKey('studio-reorder-${brand.key}'),
                    tooltip: '${t.homeLayout.reorderStudio}: ${brand.name}',
                    style: tv
                        ? IconButton.styleFrom(
                            backgroundColor: Theme.of(context).colorScheme.surfaceContainerHigh,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          )
                        : null,
                    onPressed: reorder,
                    icon: const Icon(Icons.swap_vert_rounded, size: 20),
                  ),
                );
              },
            ),
            if (!tv) const SizedBox(width: 8),
          ],
        ),
    ];
    if (tv) {
      final available = context.watch<StudiosProvider?>()?.groups.map((group) => group.key).toSet();
      final lineup = available == null || available.isEmpty
          ? visible
          : visible.where((brand) => available.contains(brand.key)).toList();
      return Theme(
        data: widget.previewTheme ?? Theme.of(context),
        child: Builder(builder: (context) => _tvEditor(context, actions, rows, lineup, allHidden: visible.isEmpty)),
      );
    }
    return SettingsPage(
      title: Text(t.homeLayout.manageStudios),
      previewHeader: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(t.studios.title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            SizedBox(
              height: 112,
              child: ListView(
                key: const ValueKey('studio-order-preview'),
                scrollDirection: Axis.horizontal,
                children: [
                  for (final brand in visible) _card(brand, width: 172, height: 100),
                  if (visible.isEmpty) Center(child: Text(t.homeLayout.hideAllStudios)),
                ],
              ),
            ),
          ],
        ),
      ),
      children: [
        Padding(padding: const EdgeInsets.all(16), child: Text(t.homeLayout.studioUnavailable)),
        actions,
        ReorderableListView(
          primary: false, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
          buildDefaultDragHandles: false,
          onReorderItem: (from, to) => _move(provider, from, to),
          children: rows,
        ),
      ],
    );
  }

  Widget _tvEditor(
    BuildContext context,
    Widget actions,
    List<Widget> rows,
    List<StudioBrand> lineup, {
    required bool allHidden,
  }) {
    final theme = Theme.of(context);
    final captionStyle = theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant);
    final subpage = TvSettingsNavigation.maybeOf(context)?.subpage == true;
    final hint = Text(t.homeLayout.studioUnavailable, style: captionStyle);
    return Focus(
      canRequestFocus: false,
      onKeyEvent: (_, event) => handleBackKeyNavigation(context, event),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: DecoratedBox(
          decoration: tvSettingsBackdrop(theme),
          child: SafeArea(
            child: Padding(
              padding: subpage
                  ? const EdgeInsets.symmetric(horizontal: 12, vertical: 8)
                  : tvSettingsInsets(MediaQuery.sizeOf(context).width).copyWith(top: 14, bottom: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (!subpage)
                    TvSettingsHeader(path: [t.homeLayout.manageStudios], onBack: () => Navigator.maybePop(context)),
                  const SizedBox(height: 12),
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, bounds) {
                        final split = bounds.maxWidth >= 640;
                        final list = SettingsSurfaceScope(
                          largeTargets: false,
                          focusOutline: true,
                          child: ListTileTheme.merge(
                            minTileHeight: 44,
                            minVerticalPadding: 2,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                            titleTextStyle: theme.textTheme.titleSmall,
                            child: SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  if (!split) hint,
                                  actions,
                                  const Divider(height: 12),
                                  for (final row in rows) ...[row, const Divider(height: 1)],
                                ],
                              ),
                            ),
                          ),
                        );
                        if (!split) return list;
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(flex: 5, child: list),
                            const SizedBox(width: 32),
                            Expanded(
                              flex: 6,
                              child: ExcludeFocus(
                                child: SingleChildScrollView(
                                  primary: false,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(t.studios.title, style: theme.textTheme.titleMedium),
                                      const SizedBox(height: 6),
                                      hint,
                                      const SizedBox(height: 14),
                                      if (lineup.isEmpty)
                                        Text(
                                          allHidden ? t.homeLayout.hideAllStudios : t.messages.noItemsAvailable,
                                          style: captionStyle,
                                        ),
                                      LayoutBuilder(
                                        builder: (context, bounds) {
                                          final width = (bounds.maxWidth / 3).floorToDouble();
                                          return Wrap(
                                            children: [
                                              for (final brand in lineup.take(6))
                                                IgnorePointer(
                                                  child: _card(brand, width: width, height: width * .55),
                                                ),
                                            ],
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                ),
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
    );
  }

  Widget _card(StudioBrand brand, {required double width, required double height}) => StudioCard(
    key: ValueKey('studio-preview-${brand.key}'),
    item: MediaItem(
      id: brand.key,
      backend: MediaBackend.plex,
      kind: MediaKind.collection,
      title: brand.name,
      raw: {'customStudio': brand.key},
    ),
    width: width,
    height: height,
    onTap: () {},
  );
}

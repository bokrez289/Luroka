import 'package:flutter/material.dart';

import '../utils/error_dialog.dart';
import '../utils/platform_detector.dart';
import 'settings/home_layout_screen.dart';
import '../widgets/app_menu.dart';
import 'package:provider/provider.dart';

import '../focus/focusable_action_bar.dart';
import '../i18n/strings.g.dart';
import '../providers/catalog_sources_provider.dart';
import '../providers/explore_provider.dart';
import '../services/catalog/award_catalog.dart';
import '../services/catalog/catalog_source.dart';
import '../services/catalog/discovery_shelves.dart';
import '../widgets/desktop_app_bar.dart';
import '../widgets/focusable_list_tile.dart';
import '../widgets/tv_screen_insets.dart';

/// Changes are staged, then saved once so browsing checkboxes does not trigger
/// repeated network refreshes or disrupt focus on the Discover shelves behind it.
class DiscoveryShelvesScreen extends StatefulWidget {
  const DiscoveryShelvesScreen({super.key});

  @override
  State<DiscoveryShelvesScreen> createState() => _DiscoveryShelvesScreenState();
}

class _DiscoveryShelvesScreenState extends State<DiscoveryShelvesScreen> {
  late final _sources = context.read<CatalogSourcesProvider>();
  late Set<String> _selected = {..._sources.discoveryShelfIds};
  bool _saving = false;
  bool _ordering = false;
  String? _highlight;

  void _reorder(int from, int to) {
    final ids = _selected.toList();
    final id = ids.removeAt(from);
    ids.insert(to, id);
    setState(() {
      _highlight = id;
      _selected = ids.toSet();
    });
  }

  Future<void> _move(String id, String title) async {
    final ids = _selected.toList();
    final index = ids.indexOf(id);
    final target = await showAdaptiveAppMenu<int>(
      context,
      title: title,
      position: MediaQuery.sizeOf(context).center(Offset.zero),
      focusFirstItem: true,
      entries: [
        if (index > 1) AppMenuItem(value: 0, label: t.homeLayout.moveToTop),
        if (index > 0) AppMenuItem(value: index - 1, label: t.homeLayout.moveUp),
        if (index < ids.length - 1) AppMenuItem(value: index + 1, label: t.homeLayout.moveDown),
        if (index < ids.length - 2) AppMenuItem(value: ids.length - 1, label: t.homeLayout.moveToBottom),
      ],
    );
    if (!mounted || target == null) return;
    _reorder(index, target);
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      await _sources.setDiscoveryShelves(_selected);
      if (mounted) Navigator.of(context).pop();
    } catch (_) {
      if (mounted) {
        setState(() => _saving = false);
        await showErrorDialog(context, t.awardsCatalog.saveShelvesFailed);
      }
    }
  }

  Widget _heading(String text) => Padding(
    padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
    child: Text(text, style: Theme.of(context).textTheme.titleMedium),
  );

  Widget _toggle(String id, String title, {bool autofocus = false}) => FocusableSwitchListTile(
    key: ValueKey('discover_shelf_$id'),
    title: Text(title),
    value: _selected.contains(id),
    dense: false,
    autofocus: autofocus,
    onChanged: _saving
        ? null
        : (enabled) => setState(() {
            if (enabled) {
              _selected.add(id);
            } else {
              _selected.remove(id);
            }
          }),
  );

  Widget _orderEditor(Map<String, String> titles) {
    final ids = _selected.toList();
    final active = _highlight ?? ids.first;
    final colors = Theme.of(context).colorScheme;
    final hubs = {
      for (final row in context.watch<ExploreProvider?>()?.rowHubs ?? const <ExploreRowHub>[])
        row.row?.name ?? row.providerHubId: row.hub,
    };
    final tv = PlatformDetector.isTV();
    final list = ReorderableListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      buildDefaultDragHandles: false,
      onReorderItem: _saving ? (_, _) {} : _reorder,
      itemCount: ids.length,
      itemBuilder: (context, index) {
        final id = ids[index];
        final hub = hubs[id];
        final title = hub?.title ?? titles[id]!;
        return Focus(
          key: ValueKey(id),
          canRequestFocus: false,
          onFocusChange: (focused) {
            if (focused && mounted && id != _highlight) setState(() => _highlight = id);
          },
          child: Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Material(
              color: active == id ? colors.primary.withValues(alpha: .16) : colors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(12),
              clipBehavior: Clip.antiAlias,
              child: FocusableListTile(
                autofocus: tv && index == 0,
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                leading: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 28,
                      child: Text('${index + 1}', style: TextStyle(color: colors.onSurfaceVariant)),
                    ),
                    if (hub != null)
                      ShelfArtworkStack(row: hub)
                    else
                      CircleAvatar(
                        backgroundColor: colors.surfaceContainerHighest,
                        child: Icon(
                          id.startsWith('award:') ? Icons.emoji_events_outlined : Icons.local_movies_outlined,
                          color: colors.primary,
                        ),
                      ),
                  ],
                ),
                title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
                trailing: tv
                    ? const Icon(Icons.chevron_right_rounded)
                    : ReorderableDragStartListener(
                        index: index,
                        enabled: !_saving,
                        child: const Padding(padding: EdgeInsets.all(10), child: Icon(Icons.drag_indicator_rounded)),
                      ),
                onTap: _saving
                    ? null
                    : () {
                        setState(() => _highlight = id);
                        _move(id, title);
                      },
              ),
            ),
          ),
        );
      },
    );
    return LayoutBuilder(
      builder: (context, bounds) {
        if (bounds.maxWidth < 760 || hubs.isEmpty) return list;
        final start = ids.indexOf(active);
        return Row(
          children: [
            Expanded(flex: 5, child: list),
            Expanded(
              flex: 6,
              child: IgnorePointer(
                child: ListView(
                  key: ValueKey(active),
                  padding: const EdgeInsets.all(18),
                  children: [
                    for (final id in ids.skip(start).take(3)) ...[
                      Text(hubs[id]?.title ?? titles[id]!, style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          for (var i = 0; i < 5; i++)
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsetsDirectional.only(end: 8),
                                child: hubs[id] != null && hubs[id]!.items.length > i
                                    ? ShelfRowImage(row: hubs[id]!, index: i)
                                    : AspectRatio(
                                        aspectRatio: 2 / 3,
                                        child: DecoratedBox(
                                          decoration: BoxDecoration(
                                            color: colors.surfaceContainerHigh,
                                            borderRadius: BorderRadius.circular(6),
                                          ),
                                        ),
                                      ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 24),
                    ],
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final rows = _sources.activeSource?.supportedRows ?? const <CatalogRowId>[];
    final titles = {
      for (final row in CatalogRowId.values) row.name: ExploreProvider.rowTitle(row),
      for (final shelf in discoveryShelves) shelf.id: shelf.title,
    };
    final children = <Widget>[
      if (_selected.length > 1)
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Material(
            color: Theme.of(context).colorScheme.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(16),
            clipBehavior: Clip.antiAlias,
            child: FocusableListTile(
              leading: Icon(_ordering ? Icons.checklist_rounded : Icons.view_carousel_outlined),
              title: Text(
                _ordering ? t.awardsCatalog.chooseShelves : 'Reorder Discover rows',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: _saving
                  ? null
                  : () => setState(() {
                      _ordering = !_ordering;
                      _highlight = null;
                    }),
            ),
          ),
        ),
      if (!_ordering) ...[
        Padding(padding: const EdgeInsets.all(24), child: Text(t.awardsCatalog.shelvesDescription)),
        FocusableListTile(
          title: Text(t.awardsCatalog.restoreShelves),
          leading: const Icon(Icons.restore_rounded),
          dense: false,
          onTap: _saving ? null : () => setState(() => _selected = {...defaultDiscoveryShelves}),
        ),
        _heading(t.awardsCatalog.generalShelves),
        for (final row in rows) _toggle(row.name, ExploreProvider.rowTitle(row), autofocus: row == rows.first),
        _heading(t.awardsCatalog.charts),
        for (final shelf in discoveryShelves.where((shelf) => shelf.family == null)) _toggle(shelf.id, shelf.title),
        for (final family in awardFamilies) ...[
          _heading(family.name),
          for (final shelf in discoveryShelves.where((shelf) => shelf.family == family))
            _toggle(shelf.id, shelf.category!.title),
        ],
      ],
      const SizedBox(height: 32),
    ];
    return Scaffold(
      body: TvScreenInsets(
        child: CustomScrollView(
          slivers: [
            DesktopSliverAppBar(
              title: Text(_ordering ? 'Reorder Discover rows' : t.awardsCatalog.chooseShelves),
              pinned: true,
              actions: [
                FocusableActionBar(
                  actions: [
                    FocusableAction(
                      debugLabel: 'SaveDiscoveryShelves',
                      onPressed: _saving ? null : _save,
                      child: TextButton.icon(
                        onPressed: _saving ? null : _save,
                        icon: const Icon(Icons.check_rounded),
                        label: Text(t.common.save),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SliverList.builder(itemCount: children.length, itemBuilder: (_, index) => children[index]),
            if (_ordering) SliverFillRemaining(child: _orderEditor(titles)),
          ],
        ),
      ),
    );
  }
}

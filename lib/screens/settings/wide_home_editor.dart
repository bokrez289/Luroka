part of 'home_layout_screen.dart';

extension _WideHomeEditor on _HomeLayoutScreenState {
  void _closeInspector() {
    final opener = _returnFocus;
    _update(() {
      _inspecting = false;
      _moving = null;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final target = opener?.context?.mounted == true && opener!.canRequestFocus ? opener : _addFocus;
      target.requestFocus();
      scrollContextToCenter(target.context);
    });
  }

  void _expandPreview() {
    showExpandedSettingsPreview(
      context,
      const SizedBox.shrink(),
      viewportPreview: (height) => LiveHomePreview(editor: true, showNavigation: true, viewportHeight: height),
    );
  }

  Widget _wideEditor(
    HomeLayoutProvider provider,
    List<MediaHub> rows,
    List<Widget> settings,
    Widget spotlight,
    List<String> tabs,
    String? profile,
    bool kids,
  ) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final remote = _remote;
    final visible = rows.where((row) => !provider.layout.isHidden(row)).toList();
    final selected = rows.where((row) => homeRowKey(row) == _selected).firstOrNull ?? visible.firstOrNull;
    final editing = _inspecting || _moving != null;
    void back() {
      if (editing) {
        _closeInspector();
      } else {
        Navigator.maybePop(context);
      }
    }

    void undo() {
      final previous = _undo;
      if (previous != null) _save(() => provider.restoreArrangement(previous), undoable: false);
    }

    return PopScope(
      canPop: !editing,
      onPopInvokedWithResult: (popped, _) {
        if (!popped && editing && !BackKeyCoordinator.consumeIfHandled()) _closeInspector();
      },
      child: Focus(
        canRequestFocus: false,
        onKeyEvent: (_, event) {
          if (isTextEditingFocused() && event.logicalKey != LogicalKeyboardKey.escape) return KeyEventResult.ignored;
          if (editing) return handleBackKeyAction(event, back);
          return handleBackKeyNavigation(context, event);
        },
        child: CallbackShortcuts(
          bindings: {
            if (!remote) ...{
              for (final mac in [false, true]) ...{
                SingleActivator(LogicalKeyboardKey.keyF, control: !mac, meta: mac): () {
                  _update(() => _tab = 0);
                  _searchFocus.requestFocus();
                },
                SingleActivator(LogicalKeyboardKey.keyZ, control: !mac, meta: mac): undo,
              },
            },
          },
          child: Focus(
            autofocus: !remote,
            canRequestFocus: !remote,
            skipTraversal: true,
            child: Scaffold(
              body: SafeArea(
                child: LayoutBuilder(
                  builder: (context, bounds) {
                    final width = bounds.maxWidth;
                    final scale = MediaQuery.textScalerOf(context).scale(16) / 16;
                    final pad = (width * .023).clamp(12.0, 46.0);
                    final split = width >= (remote ? 710 : 760) && bounds.maxHeight > 350;
                    final three = !remote && width >= 1150 && scale <= 1.45 && _tab == 0 && selected != null;
                    final preview = split && (remote || three || _tab != 0 || selected == null);
                    final left = remote
                        ? width * (scale > 1.25 ? .46 : .41)
                        : (_panelWidth ?? width * (three ? .26 : .41)).clamp(
                            310.0,
                            (width * (three ? .34 : .54)).clamp(310.0, 600.0),
                          );
                    final inspector = _tab == 0 && selected != null && (remote ? _inspecting : split);
                    final controls = switch (_tab) {
                      0 when remote => _tvRows(provider, rows, visible, settings, kids),
                      0 => _rowList(provider, rows, selected, split, kids),
                      1 => SingleChildScrollView(
                        key: const PageStorageKey('home-spotlight'),
                        child: Column(
                          children: [
                            for (final tile in settings)
                              if (tile.key == const ValueKey('home-spotlight-source')) tile,
                            spotlight,
                          ],
                        ),
                      ),
                      _ => SingleChildScrollView(
                        key: const PageStorageKey('home-sources'),
                        child: Column(
                          children: [
                            for (final tile in settings)
                              if (tile.key == const ValueKey('home-libraries') ||
                                  (!kids && tile.key == const ValueKey('home-studios')))
                                tile,
                            _posterSizes(),
                            if (!kids) ...[_lists(), _pins(provider)],
                          ],
                        ),
                      ),
                    };
                    final details = !inspector
                        ? null
                        : SingleChildScrollView(
                            key: ValueKey(('inspector', homeRowKey(selected))),
                            padding: const EdgeInsets.fromLTRB(16, 12, 16, 36),
                            child: _details(provider, selected, rows, false, inlinePreview: !preview),
                          );
                    final label = theme.textTheme.titleMedium?.copyWith(
                      fontSize: (width / 68).clamp(14, 18),
                      fontWeight: FontWeight.w500,
                    );
                    Widget editorTheme(Widget child) => !remote
                        ? child
                        : Theme(
                            data: theme.copyWith(
                              textTheme: theme.textTheme.copyWith(
                                titleMedium: label,
                                bodyLarge: label,
                                bodyMedium: theme.textTheme.bodyMedium?.copyWith(fontSize: (width / 76).clamp(13, 16)),
                                labelLarge: label,
                              ),
                              listTileTheme: theme.listTileTheme.copyWith(
                                titleTextStyle: label,
                                subtitleTextStyle: theme.textTheme.bodySmall?.copyWith(
                                  fontSize: (width / 80).clamp(12, 15),
                                  color: colors.onSurfaceVariant,
                                ),
                                horizontalTitleGap: 10,
                                minLeadingWidth: 22,
                                minVerticalPadding: 6,
                                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                              ),
                              chipTheme: theme.chipTheme.copyWith(labelStyle: label),
                            ),
                            child: child,
                          );
                    return SettingsSurfaceScope(
                      largeTargets: false,
                      focusOutline: true,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: pad, vertical: remote ? 10 : 4),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                const LurokaMark(size: 30),
                                if (!remote || editing) BackButton(onPressed: back) else const SizedBox(width: 16),
                                Expanded(
                                  child: Text(
                                    t.homeLayout.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: theme.textTheme.headlineSmall?.copyWith(
                                      fontSize: remote ? 20 : null,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                if (!remote && !_saving && _undo != null && width > 1000 && scale < 1.5) ...[
                                  const Icon(Icons.check, size: 18),
                                  const SizedBox(width: 6),
                                  Text(t.rateSheet.saved),
                                  const SizedBox(width: 14),
                                ],
                                if (width > 800 && scale < 1.5)
                                  TextButton.icon(
                                    onPressed: _undo == null || editing || _saving ? null : undo,
                                    icon: const Icon(Icons.undo),
                                    label: Text(t.homeLayout.undo),
                                  )
                                else
                                  IconButton(
                                    onPressed: _undo == null || editing || _saving ? null : undo,
                                    icon: const Icon(Icons.undo),
                                    tooltip: t.homeLayout.undo,
                                  ),
                                if (!preview)
                                  IconButton(
                                    onPressed: _expandPreview,
                                    icon: const Icon(Icons.fullscreen),
                                    tooltip: t.common.fullscreen,
                                  ),
                                if (profile != null && width > 800) ...[
                                  const SizedBox(width: 16),
                                  ProfileAvatar(profile: context.read<ActiveProfileProvider?>()?.active, size: 32),
                                  const SizedBox(width: 8),
                                  ConstrainedBox(
                                    constraints: BoxConstraints(maxWidth: width * .17),
                                    child: Text(profile, maxLines: 1, overflow: TextOverflow.ellipsis),
                                  ),
                                ],
                              ],
                            ),
                            Align(
                              alignment: AlignmentDirectional.centerStart,
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: [
                                    for (final (i, label) in tabs.indexed)
                                      Semantics(
                                        selected: _tab == i,
                                        child: DecoratedBox(
                                          decoration: BoxDecoration(
                                            border: Border(
                                              bottom: BorderSide(
                                                width: 3,
                                                color: _tab == i ? colors.primary : Colors.transparent,
                                              ),
                                            ),
                                          ),
                                          child: TextButton(
                                            style: TextButton.styleFrom(
                                              foregroundColor: _tab == i ? colors.onSurface : colors.onSurfaceVariant,
                                              textStyle: theme.textTheme.titleMedium?.copyWith(
                                                fontSize: remote ? 15 : null,
                                              ),
                                              padding: const EdgeInsets.symmetric(horizontal: 20),
                                            ),
                                            onPressed: editing ? null : () => _update(() => _tab = i),
                                            child: Text(label),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                            const Divider(height: 1),
                            Expanded(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  SizedBox(
                                    width: split ? left : width - 2 * pad,
                                    child: Stack(
                                      fit: StackFit.expand,
                                      children: [
                                        Visibility(
                                          visible: !remote || !inspector,
                                          maintainState: true,
                                          child: editorTheme(controls),
                                        ),
                                        if (remote && details != null) FocusScope(child: editorTheme(details)),
                                      ],
                                    ),
                                  ),
                                  if (split && !remote)
                                    MouseRegion(
                                      cursor: SystemMouseCursors.resizeColumn,
                                      child: GestureDetector(
                                        behavior: HitTestBehavior.opaque,
                                        onHorizontalDragUpdate: (event) =>
                                            _update(() => _panelWidth = left + event.delta.dx),
                                        child: const VerticalDivider(width: 10),
                                      ),
                                    ),
                                  if (!remote && details != null) Expanded(flex: 4, child: details),
                                  if (preview) ...[
                                    const VerticalDivider(width: 1),
                                    Expanded(
                                      flex: 6,
                                      child: _previewPanel(
                                        _tab == 0 && selected != null && !provider.layout.isHidden(selected)
                                            ? homeRowKey(selected)
                                            : null,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _previewPanel(String? key) {
    final theme = Theme.of(context);
    final moving = _moving != null;
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 18, top: 4, bottom: 8),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.circle, size: 12, color: theme.colorScheme.primary),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  t.tvSettingsV2.previewLive,
                  style: theme.textTheme.titleLarge?.copyWith(fontSize: _remote ? 17 : null),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              TextButton.icon(
                onPressed: moving ? null : _expandPreview,
                icon: const Icon(Icons.fullscreen),
                label: Text(t.common.fullscreen),
              ),
            ],
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (_, bounds) {
                final height = _remote ? 540.0 : (960 * bounds.maxHeight / bounds.maxWidth).clamp(540.0, 1260.0);
                return Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: FittedBox(
                      fit: BoxFit.contain,
                      child: PrimaryScrollController.none(
                        child: SizedBox(
                          width: 960,
                          height: height,
                          child: LiveHomePreview(
                            editor: true,
                            focusRowKey: key,
                            showNavigation: true,
                            viewportHeight: height,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          if (_remote && _tab == 0 && !_inspecting && MediaQuery.textScalerOf(context).scale(16) <= 23) ...[
            const Divider(),
            Wrap(
              spacing: 24,
              alignment: WrapAlignment.center,
              children: [
                Text('${t.common.ok}   ${moving ? t.common.confirm : t.awardsCatalog.customize}'),
                Text('${moving ? '↕' : '→'}   ${t.homeLayout.moveRow}'),
                Text('↩   ${moving ? t.common.cancel : t.common.back}'),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _tvRows(
    HomeLayoutProvider provider,
    List<MediaHub> rows,
    List<MediaHub> visible,
    List<Widget> settings,
    bool kids,
  ) {
    final layout = provider.layout;
    final colors = Theme.of(context).colorScheme;
    final hidden = rows
        .where(layout.isHidden)
        .where((row) => layout.hidden.contains(homeRowKey(row)) || isSeasonalHomeRow(row))
        .toList();
    final ordered = [...visible];
    final from = visible.indexWhere((row) => homeRowKey(row) == _selected);
    if (_moving != null && from >= 0) ordered.insert(_moving!.clamp(0, ordered.length - 1), ordered.removeAt(from));

    Widget tile(int index, MediaHub row) {
      final key = homeRowKey(row);
      final active = key == _selected;
      final moving = active && _moving != null;
      final source = _source(row, layout);
      return Focus(
        key: ValueKey(key),
        canRequestFocus: false,
        onFocusChange: (focused) {
          if (focused && mounted && key != _selected && !_inspecting) _update(() => _selected = key);
        },
        onKeyEvent: (node, event) {
          final direction = event.logicalKey;
          if (moving) {
            if (direction.isUpKey || direction.isDownKey) {
              if (event.isActionable) {
                _update(() => _moving = (index + (direction.isUpKey ? -1 : 1)).clamp(0, visible.length - 1));
                scrollContextToCenter(node.context);
              }
              return KeyEventResult.handled;
            }
            if (direction.isLeftKey || direction.isRightKey) return KeyEventResult.handled;
          } else if (direction.isRightKey && visible.length > 1) {
            if (event is KeyDownEvent) {
              _returnFocus = FocusManager.instance.primaryFocus;
              _update(() {
                _selected = key;
                _moving = index;
              });
            }
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: Material(
          color: active ? colors.primary.withValues(alpha: moving ? .32 : .15) : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          child: FocusableListTile(
            autofocus: index == 0,
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            leading: ShelfArtworkStack(row: row),
            title: Text(
              row.title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontSize: (MediaQuery.sizeOf(context).width / 68).clamp(14, 18),
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: source.isEmpty || row.id == homeContinueWatchingId ? null : Text(source),
            trailing: moving ? Text('${index + 1} / ${visible.length} ↕') : const Icon(Icons.chevron_right),
            onTap: () {
              if (moving) {
                _update(() => _moving = null);
                if (index != from) _save(() => provider.moveRow(visible, key, index - from));
              } else {
                _returnFocus = FocusManager.instance.primaryFocus;
                _update(() {
                  _selected = key;
                  _inspecting = true;
                });
              }
            },
          ),
        ),
      );
    }

    return SingleChildScrollView(
      key: const PageStorageKey('tv-home-rows'),
      padding: const EdgeInsetsDirectional.fromSTEB(0, 8, 16, 40),
      child: Column(
        children: [
          for (final id in ['home-progress-layout', 'home-upcoming-episodes', 'home-hidden-upcoming-shows'])
            for (final setting in settings)
              if (setting.key == ValueKey(id))
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Material(
                    color: colors.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(10),
                    child: ListTileTheme.merge(
                      iconColor: colors.primary,
                      minVerticalPadding: 2,
                      minLeadingWidth: 24,
                      horizontalTitleGap: 10,
                      titleTextStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontSize: (MediaQuery.sizeOf(context).width / 68).clamp(14, 18),
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                      child: setting,
                    ),
                  ),
                ),
          Row(
            children: [
              Expanded(
                child: Text('${t.common.home} (${visible.length})', style: Theme.of(context).textTheme.titleMedium),
              ),
              Flexible(
                child: TextButton.icon(
                  focusNode: _addFocus,
                  autofocus: visible.isEmpty,
                  icon: const Icon(Icons.add),
                  label: Text(t.homeLayout.addRow),
                  onPressed: () => _addRow(provider, rows, kids),
                ),
              ),
            ],
          ),
          for (final (index, row) in ordered.indexed) tile(index, row),
          if (hidden.isNotEmpty)
            ExpansionTile(
              key: const PageStorageKey('home-tv-hidden'),
              leading: const Icon(Icons.visibility_off_outlined),
              title: Text('${t.homeLayout.hidden} (${hidden.length})'),
              children: [
                for (final row in hidden)
                  FocusableListTile(
                    title: Text(row.title),
                    trailing: const Icon(Icons.add),
                    onTap: () => _save(() => provider.setHidden(homeRowKey(row), false)),
                  ),
              ],
            ),
          if (!kids) _presets(provider, rows),
          FocusableListTile(leading: const Icon(Icons.restart_alt), title: Text(t.homeLayout.reset), onTap: _reset),
        ],
      ),
    );
  }
}

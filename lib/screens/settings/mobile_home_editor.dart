part of 'home_layout_screen.dart';

extension _MobileHomeEditor on _HomeLayoutScreenState {
  Widget _editor(
    HomeLayoutProvider provider,
    List<MediaHub> rows,
    List<Widget> settings,
    Widget spotlight,
    bool embedded,
  ) {
    final kids = KidsProfileService.instance.isActiveKids;
    final colors = Theme.of(context).colorScheme;
    final layout = provider.layout;
    final active = context.watch<ActiveProfileProvider?>();
    final hiddenLibraries = context.watch<HiddenLibrariesProvider?>()?.hiddenLibraryKeys ?? const <String>{};
    final tabs = [t.homeLayout.rows, t.lurokaWorkspace.spotlight, t.navigation.libraries];
    if (PlatformDetector.isDesktop(context)) {
      if (active?.isBinding == true || (active != null && active.activeId != provider.profileId)) {
        return const Material(child: Center(child: CircularProgressIndicator()));
      }
      return ValueListenableBuilder(
        valueListenable: provider.previewExtras,
        builder: (_, extras, child) =>
            _EditorArt(extras: extras, hiddenLibraries: hiddenLibraries, kids: kids, child: child!),
        child: _wideEditor(provider, rows, settings, spotlight, tabs, active?.active?.displayName, kids),
      );
    }
    final externalPreview = embedded && !PlatformDetector.isTablet(context);
    final actions = [
      if (_undo case final previous?)
        IconButton(
          icon: const Icon(Icons.undo),
          tooltip: t.homeLayout.undo,
          onPressed: _saving ? null : () => _save(() => provider.restoreArrangement(previous), undoable: false),
        ),
      if (!externalPreview)
        IconButton(
          icon: const Icon(Icons.preview_outlined),
          tooltip: t.tvSettingsV2.homePreview,
          onPressed: () => showExpandedSettingsPreview(
            context,
            const SingleChildScrollView(child: LiveHomePreview(editor: true)),
            interactive: true,
          ),
        ),
    ];
    final body = LayoutBuilder(
      builder: (context, bounds) {
        final split =
            bounds.maxWidth >= 740 &&
            MediaQuery.sizeOf(context).shortestSide >= 600 &&
            MediaQuery.textScalerOf(context).scale(16) <= 23;
        final visible = rows.where((row) => !layout.isHidden(row)).toList();
        final selected = rows.where((row) => homeRowKey(row) == _selected).firstOrNull ?? visible.firstOrNull;
        final controls = Column(
          children: [
            if (embedded)
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsetsDirectional.only(start: 16),
                      child: Text(
                        active?.active?.displayName ?? t.homeLayout.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  ...actions,
                ],
              ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for (final (index, label) in tabs.indexed)
                    Semantics(
                      selected: index == _tab,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(width: 3, color: index == _tab ? colors.primary : Colors.transparent),
                          ),
                        ),
                        child: TextButton(
                          onPressed: () => _update(() => _tab = index),
                          style: TextButton.styleFrom(
                            foregroundColor: index == _tab ? colors.primary : colors.onSurfaceVariant,
                          ),
                          child: Text(label),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            if (!externalPreview && !split && _tab != 0 && bounds.maxHeight > 490)
              const MobileSettingsPreviewFrame(categoryId: 'home'),
            Expanded(
              child: switch (_tab) {
                0 => _rowList(provider, rows, selected, split, kids),
                1 => ListView(
                  key: const PageStorageKey('home-spotlight'),
                  children: [
                    for (final tile in settings)
                      if (tile.key == const ValueKey('home-spotlight-source')) tile,
                    spotlight,
                  ],
                ),
                _ => ListView(
                  key: const PageStorageKey('home-sources'),
                  children: [
                    for (final tile in settings)
                      if (tile.key == const ValueKey('home-libraries') ||
                          (!kids && tile.key == const ValueKey('home-studios')))
                        tile,
                    _posterSizes(),
                    if (!kids) ...[_lists(), _pins(provider)],
                  ],
                ),
              },
            ),
          ],
        );
        if (active?.isBinding == true || (active != null && active.activeId != provider.profileId)) {
          return const Center(child: CircularProgressIndicator());
        }
        if (!split) return controls;
        return Row(
          children: [
            SizedBox(width: (bounds.maxWidth * .44).clamp(340.0, 490.0), child: controls),
            const VerticalDivider(width: 1),
            Expanded(
              child: ListView(
                key: ValueKey((_tab, _selected)),
                padding: const EdgeInsets.all(20),
                children: [
                  if (_tab == 0 && selected != null)
                    _details(provider, selected, rows, false)
                  else ...[
                    Text(t.tvSettingsV2.homePreview, style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 12),
                    const LiveHomePreview(editor: true),
                  ],
                ],
              ),
            ),
          ],
        );
      },
    );
    final content = SafeArea(
      top: false,
      child: ValueListenableBuilder(
        valueListenable: provider.previewExtras,
        builder: (context, extras, child) =>
            _EditorArt(extras: extras, hiddenLibraries: hiddenLibraries, kids: kids, child: child!),
        child: body,
      ),
    );
    if (embedded) return content;
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: FittedBox(fit: BoxFit.scaleDown, child: Text(t.homeLayout.title)),
        actions: actions,
      ),
      body: content,
    );
  }

  String _source(MediaHub row, HomeLayout layout) {
    if (row.id == homeContinueWatchingId) {
      return layout.splitContinueWatching ? t.homeLayout.progressSeparate : t.homeLayout.progressCombined;
    }
    if (row.id == homeUpcomingEpisodesId) {
      return _upcomingLabel(layout.upcomingEpisodesSource);
    }
    if (row.id.startsWith('home.catalog:')) return t.discover.title;
    if (row.id.startsWith('home.mdblist:')) return 'MDBList';
    return <String>{?row.items.firstOrNull?.libraryTitle, ?row.serverName}.where((s) => s != row.title).join(' · ');
  }

  String _upcomingLabel(UpcomingEpisodesSource source) => switch (source) {
    UpcomingEpisodesSource.favorites => t.homeLayout.upcomingFavorites,
    UpcomingEpisodesSource.previouslyWatched => t.homeLayout.upcomingWatched,
    UpcomingEpisodesSource.both => t.homeLayout.upcomingBoth,
    UpcomingEpisodesSource.watchedFavorites => t.homeLayout.upcomingWatchedFavorites,
  };

  Widget _progressChoices(HomeLayoutProvider provider, {bool closeNextUp = false}) {
    final style = Theme.of(context).textTheme.bodySmall;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(t.homeLayout.progressHelp),
        for (final separate in [false, true])
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(separate ? Icons.view_agenda_outlined : Icons.view_carousel_outlined),
            title: Text(separate ? t.homeLayout.progressSeparate : t.homeLayout.progressCombined),
            selected: provider.layout.splitContinueWatching == separate,
            trailing: Icon(
              provider.layout.splitContinueWatching == separate
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
            ),
            onTap: () {
              if (provider.layout.splitContinueWatching == separate) return;
              if (!separate && closeNextUp) Navigator.of(context).pop();
              _save(() => provider.setSplitContinueWatching(separate));
            },
          ),
        Text(t.homeLayout.progressDescription, style: style),
      ],
    );
  }

  Widget _rowList(HomeLayoutProvider provider, List<MediaHub> rows, MediaHub? selected, bool split, bool kids) {
    final layout = provider.layout;
    final colors = Theme.of(context).colorScheme;
    bool matches(MediaHub row) => '${row.title} ${_source(row, layout)}'.toLowerCase().contains(_query);
    final visible = rows.where((r) => !layout.isHidden(r)).toList();
    final filtered = visible.where(matches).toList();
    final hidden = rows
        .where(
          (r) =>
              layout.isHidden(r) &&
              matches(r) &&
              (_query.isNotEmpty || layout.hidden.contains(homeRowKey(r)) || isSeasonalHomeRow(r)),
        )
        .toList();
    final expanded = _hiddenExpanded || _query.isNotEmpty;
    Widget tile(MediaHub row, int index, bool off) {
      final key = homeRowKey(row);
      final source = _source(row, layout);
      final highlight = split && selected == row;
      return Material(
        key: ValueKey(key),
        color: highlight ? colors.primary.withValues(alpha: .13) : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        child: Row(
          children: [
            if (!off && _query.isEmpty)
              ReorderableDragStartListener(
                index: index,
                enabled: !_saving,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 8),
                  child: Icon(Icons.drag_indicator, color: colors.onSurfaceVariant),
                ),
              ),
            Expanded(
              child: InkWell(
                borderRadius: BorderRadius.circular(10),
                onFocusChange: (focused) {
                  if (focused && split && PlatformDetector.isDesktop(context) && _selected != key) {
                    _update(() => _selected = key);
                  }
                },
                onTap: () {
                  if (split) {
                    _update(() => _selected = key);
                  } else {
                    _openRow(provider, row, rows);
                  }
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Row(
                    children: [
                      if (MediaQuery.sizeOf(context).width > 355 &&
                          MediaQuery.textScalerOf(context).scale(16) < 22) ...[
                        ShelfArtworkStack(row: row),
                        const SizedBox(width: 10),
                      ],
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(row.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                            if (source.isNotEmpty)
                              Text(
                                source,
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if (off)
              IconButton(
                icon: const Icon(Icons.add_circle_outline),
                tooltip: t.homeLayout.showRow,
                onPressed: () => _save(() => provider.setHidden(key, false)),
              )
            else
              IconButton(
                icon: const Icon(Icons.more_horiz),
                tooltip: t.common.options,
                onPressed: () => _editRow(row, visible),
              ),
          ],
        ),
      );
    }

    return ReorderableListView.builder(
      key: const PageStorageKey('home-rows'),
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 30),
      buildDefaultDragHandles: false,
      header: Column(
        children: [
          TextField(
            controller: _search,
            focusNode: _searchFocus,
            onChanged: (value) => _update(() => _query = value.trim().toLowerCase()),
            decoration: InputDecoration(
              filled: true,
              fillColor: colors.surfaceContainerHigh,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
              prefixIcon: const Icon(Icons.search),
              hintText: t.homeLayout.rowSearch,
              suffixIcon: _search.text.isEmpty
                  ? null
                  : IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        _search.clear();
                        _update(() => _query = '');
                      },
                    ),
            ),
          ),
          if (t.homeLayout.progressLayout.toLowerCase().contains(_query) ||
              t.discover.nextUp.toLowerCase().contains(_query))
            ExpansionTile(
              key: const PageStorageKey('home-progress-layout'),
              leading: Icon(Icons.view_agenda_outlined, color: colors.primary),
              title: Text(t.homeLayout.progressLayout),
              subtitle: Text(
                layout.splitContinueWatching ? t.homeLayout.progressSeparate : t.homeLayout.progressCombined,
              ),
              childrenPadding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
              children: [_progressChoices(provider)],
            ),
          if (!kids &&
              (!layout.upcomingEpisodesEnabled || PlatformDetector.isDesktop(context)) &&
              t.homeLayout.upcomingEpisodes.toLowerCase().contains(_query))
            ListTile(
              key: const ValueKey('home-upcoming-enable'),
              leading: Icon(Icons.event_outlined, color: colors.primary),
              title: Text(t.homeLayout.upcomingEpisodes),
              subtitle: Text(
                layout.upcomingEpisodesEnabled
                    ? _upcomingLabel(layout.upcomingEpisodesSource)
                    : t.homeLayout.upcomingOff,
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: _editUpcoming,
            ),
          Row(
            children: [
              Expanded(
                child: Text('${t.common.home} (${visible.length})', style: Theme.of(context).textTheme.titleMedium),
              ),
              Flexible(
                child: TextButton.icon(
                  icon: const Icon(Icons.add),
                  label: Text(t.homeLayout.addRow),
                  onPressed: () => _addRow(provider, rows, kids),
                ),
              ),
            ],
          ),
        ],
      ),
      itemCount: filtered.length,
      itemBuilder: (_, i) => tile(filtered[i], i, false),
      onReorderItem: (from, to) {
        if (_query.isNotEmpty || from == to) return;
        final key = homeRowKey(visible[from]);
        _update(() => _selected = key);
        _save(() => provider.moveRow(visible, key, to - from));
      },
      footer: Column(
        children: [
          if (hidden.isNotEmpty) ...[
            ListTile(
              leading: const Icon(Icons.visibility_off_outlined),
              title: Text('${t.homeLayout.hidden} (${hidden.length})'),
              trailing: Icon(expanded ? Icons.expand_less : Icons.expand_more),
              onTap: _query.isEmpty ? () => _update(() => _hiddenExpanded = !expanded) : null,
            ),
            if (expanded)
              for (final row in hidden) tile(row, 0, true),
          ],
          if (hidden.isEmpty &&
              filtered.isEmpty &&
              (kids || layout.upcomingEpisodesEnabled || !t.homeLayout.upcomingEpisodes.toLowerCase().contains(_query)))
            Text(_query.isEmpty ? t.homeLayout.emptyHint : t.messages.noResultsFound),
          if (_query.isEmpty && !kids) _presets(provider, rows),
          if (_query.isEmpty)
            ListTile(leading: const Icon(Icons.restart_alt), title: Text(t.homeLayout.reset), onTap: _reset),
        ],
      ),
    );
  }

  Widget _presets(HomeLayoutProvider provider, List<MediaHub> rows) => ExpansionTile(
    key: const PageStorageKey('home-presets'),
    leading: const Icon(Icons.dashboard_customize_outlined),
    title: Text(t.themeEditor.presets),
    children: [
      for (final (preset, name, summary) in [
        (HomePreset.studio, 'Studio', t.homeLayout.spotlightForYou),
        (HomePreset.minimal, t.homeLayout.minimal, '${t.discover.continueWatching} · ${t.discover.recentlyAdded}'),
        (
          HomePreset.discovery,
          t.discover.title,
          '${t.homeLayout.spotlightTrending} · ${t.homeLayout.spotlightInspired}',
        ),
        (HomePreset.library, t.navigation.libraries, t.sourceLibraries.title),
      ])
        ListTile(
          title: Text(name),
          subtitle: Text(summary),
          trailing: const Icon(Icons.arrow_forward),
          onTap: () => _save(() => provider.applyPreset(preset, rows)),
        ),
    ],
  );

  void _openRow(HomeLayoutProvider provider, MediaHub row, List<MediaHub> rows) {
    final providers = settingsPreviewProviders(context);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (sheet) => MultiProvider(
        providers: providers,
        child: FractionallySizedBox(
          heightFactor: .85,
          child: ListenableBuilder(
            listenable: Listenable.merge([provider, provider.previewExtras]),
            builder: (context, _) {
              if (!mounted || provider.isDisposed) return const SizedBox.shrink();
              return SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 36),
                child: _EditorArt(
                  extras: provider.previewExtras.value,
                  kids: KidsProfileService.instance.isActiveKids,
                  hiddenLibraries: context.watch<HiddenLibrariesProvider?>()?.hiddenLibraryKeys ?? const <String>{},
                  child: _details(provider, row, rows, true),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _details(
    HomeLayoutProvider provider,
    MediaHub row,
    List<MediaHub> rows,
    bool sheet, {
    bool inlinePreview = true,
  }) {
    final layout = provider.layout;
    final key = homeRowKey(row);
    final options = layout.optionsFor(row);
    final hidden = layout.isHidden(row);
    final kids = KidsProfileService.instance.isActiveKids;
    final colors = Theme.of(context).colorScheme;
    final visible = rows.where((r) => !layout.isHidden(r)).toList();
    final index = visible.indexOf(row);
    void change(String field, Object? value) => _save(() => provider.changeOption(key, field, value));
    Widget heading(String text) => Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 6),
      child: Text(
        text,
        style: Theme.of(
          context,
        ).textTheme.titleMedium?.copyWith(fontSize: _remote ? 14 : null, fontWeight: FontWeight.w600),
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          row.title,
          style: Theme.of(
            context,
          ).textTheme.headlineSmall?.copyWith(fontSize: _remote ? 18 : 20, fontWeight: FontWeight.w600),
        ),
        if (index >= 0 && visible.length > 1)
          _RowMoves(
            index: index,
            count: visible.length,
            onMove: (to) {
              if (sheet) Navigator.of(context).pop();
              if (_remote) _closeInspector();
              _save(() => provider.moveRow(visible, key, to - index));
            },
          ),
        if (!hidden && inlinePreview) ...[
          heading(t.tvSettingsV2.previewLive),
          LiveHomePreview(editor: true, rowKey: key, key: ValueKey('row-preview-$key')),
        ],
        SwitchListTile(
          autofocus: _remote,
          contentPadding: EdgeInsets.zero,
          title: Text(t.homeLayout.showRow),
          value: !hidden,
          onChanged: (value) {
            _update(() => _selected = key);
            _save(() => provider.setHidden(key, !value));
          },
        ),
        if (PlatformDetector.isMobile(context) && (row.id == homeContinueWatchingId || row.id == homeNextUpId)) ...[
          heading(t.homeLayout.progressLayout),
          _progressChoices(provider, closeNextUp: sheet && row.id == homeNextUpId),
        ],
        if (!kids && row.id == homeUpcomingEpisodesId) ...[
          heading(t.studios.shows),
          Column(
            key: const ValueKey('home-upcoming-episodes'),
            children: [
              for (final source in UpcomingEpisodesSource.values)
                ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  selected: layout.upcomingEpisodesSource == source,
                  selectedTileColor: colors.primary.withValues(alpha: .12),
                  leading: Icon(
                    layout.upcomingEpisodesSource == source ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                  ),
                  title: Text(_upcomingLabel(source)),
                  onTap: () => _save(() => provider.setUpcomingEpisodes(source: source)),
                ),
              ListTile(
                leading: const Icon(Icons.power_settings_new),
                title: Text(t.homeLayout.upcomingOff),
                onTap: () {
                  if (sheet) Navigator.of(context).pop();
                  _save(() => provider.setUpcomingEpisodes(enabled: false));
                },
              ),
            ],
          ),
          ListTile(
            key: const ValueKey('home-hidden-upcoming-shows'),
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.visibility_off_outlined),
            title: Text(t.homeLayout.hiddenUpcoming),
            trailing: const Icon(Icons.chevron_right),
            onTap: _editHiddenUpcoming,
          ),
          heading(
            t.homeLayout.airDate(
              date: options.days == 0 ? t.studios.all : t.homeLayout.windowDays(count: options.days),
            ),
          ),
          Wrap(
            spacing: 8,
            children: [
              for (final days in [0, 7, 14, 30])
                ChoiceChip(
                  label: Text(days == 0 ? t.studios.all : t.homeLayout.windowDays(count: days)),
                  selected: options.days == days,
                  onSelected: (_) => change('days', days),
                ),
            ],
          ),
        ],
        if (!kids && row.id == homeStudiosId)
          ListTile(
            title: Text(t.homeLayout.manageStudios),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const StudioPreferencesScreen())),
          ),
        if (!kids && row.id == homeStudiosId && row.items.any((item) => item.thumbPath != null))
          SwitchListTile(
            title: Text(t.homeLayout.serverArt),
            value: options.style == HomeCardStyle.posters,
            onChanged: (enabled) => change('style', enabled ? 'posters' : null),
          ),
        if (!kids && row.id == homePinnedCollectionsId) _pins(provider),
        if (row.id != homeStudiosId) ...[
          const Divider(),
          heading(t.homeLayout.cardStyle),
          Wrap(
            spacing: 10,
            runSpacing: 8,
            children: [
              for (final style in [HomeCardStyle.landscape, HomeCardStyle.posters])
                InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => change('style', options.style == style ? null : style.name),
                  child: Container(
                    width: _remote ? 124 : 138,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        width: 2,
                        color: options.style == style ? colors.primary : colors.outlineVariant,
                      ),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            for (var i = 0; i < (style == HomeCardStyle.landscape ? 1 : 3); i++)
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.all(2),
                                  child: ShelfRowImage(row: row, index: i, wide: style == HomeCardStyle.landscape),
                                ),
                              ),
                          ],
                        ),
                        Text(
                          style == HomeCardStyle.landscape ? t.homeLayout.landscapeCards : t.homeLayout.posterCards,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ),
              ChoiceChip(
                label: Text(t.detailComposition.automatic),
                selected: options.style == HomeCardStyle.inherit,
                onSelected: (_) => change('style', null),
              ),
            ],
          ),
          if (row.id == homeContinueWatchingId || row.id == homeNextUpId)
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(t.homeLayout.episodeThumbnails),
              subtitle: Text(t.homeLayout.episodeThumbnailsDescription),
              value:
                  !options.safeArt &&
                  options.style != HomeCardStyle.posters &&
                  (options.style == HomeCardStyle.landscape ||
                      ((row.id == homeContinueWatchingId || row.id == homeNextUpId) &&
                          SettingsService.instance.read<bool>(
                            row.id == homeNextUpId && PlatformDetector.isTV()
                                ? SettingsService.tvNextUpLandscape
                                : SettingsService.homeEpisodeThumbnails,
                          ))),
              onChanged: (value) => _save(() => provider.setArtwork(key, value)),
            ),
          if (row.id != homePinnedCollectionsId && row.id != homeUpcomingEpisodesId)
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(t.settings.showWatchedIndicators),
              value: options.indicators,
              onChanged: (v) => change('indicators', v),
            ),
          if (row.isRecentlyAddedHub) ...[
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(t.downloads.unwatchedOnly),
              value: options.unwatched,
              onChanged: (v) => change('unwatched', v),
            ),
            Wrap(
              spacing: 8,
              children: [
                for (final kind in [null, MediaKind.movie, MediaKind.show])
                  ChoiceChip(
                    label: Text(
                      kind == null
                          ? t.studios.all
                          : kind == MediaKind.movie
                          ? t.studios.movies
                          : t.studios.shows,
                    ),
                    selected: options.kind == kind,
                    onSelected: (_) => change('kind', kind?.name),
                  ),
              ],
            ),
            if (!kids)
              ExpansionTile(
                title: Text(t.sourceLibraries.title),
                children: [
                  for (final other in rows.where((r) => r.isRecentlyAddedHub))
                    CheckboxListTile(
                      title: Text(other.title),
                      subtitle: Text(_source(other, layout)),
                      value: other == row || options.sources.contains(homeRowKey(other)),
                      onChanged: other == row
                          ? null
                          : (v) {
                              final keys = options.sources.toSet();
                              v == true ? keys.add(homeRowKey(other)) : keys.remove(homeRowKey(other));
                              change('sources', keys.toList());
                            },
                    ),
                ],
              ),
          ],
          heading(
            t.tvSettingsV2.previewShelfCount(
              count: options.limit == 0
                  ? SettingsService.instance.read(SettingsService.homeShelfItemCount)
                  : options.limit,
            ),
          ),
          Wrap(
            spacing: 6,
            children: [
              for (final limit in <int>{
                0,
                if (PlatformDetector.isMobile(context)) ...[5, 10, 15, 20, 30, 50] else ...[16, 32, 48],
                options.limit,
              })
                ChoiceChip(
                  label: Text(limit == 0 ? t.detailComposition.automatic : '$limit'),
                  selected: options.limit == limit,
                  onSelected: (_) => change('limit', limit),
                ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _lists() => ListTile(
    leading: const Icon(Icons.playlist_add),
    title: Text(t.mdblistShelves.title),
    onTap: () =>
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => const MdblistShelvesScreen(fromHome: true))),
  );

  Future<void> _addRow(HomeLayoutProvider provider, List<MediaHub> rows, bool kids) async {
    final hidden = rows.where(provider.layout.isHidden).toList();
    final choice = _remote
        ? await showAdaptiveAppMenu<String>(
            context,
            title: t.homeLayout.addRow,
            focusFirstItem: true,
            position: MediaQuery.sizeOf(context).center(Offset.zero),
            entries: [
              if (!kids && !provider.layout.upcomingEpisodesEnabled)
                AppMenuItem(value: 'upcoming', label: t.homeLayout.upcomingEpisodes),
              if (!provider.layout.splitContinueWatching) AppMenuItem(value: 'split', label: t.discover.nextUp),
              if (!kids) ...[
                AppMenuItem(value: 'lists', label: t.mdblistShelves.title),
                AppMenuItem(value: 'pins', label: t.homeLayout.pinnedCollections),
                AppMenuItem(value: 'studios', label: t.homeLayout.manageStudios),
              ],
              for (final row in hidden)
                AppMenuItem(value: homeRowKey(row), label: row.title, subtitle: _source(row, provider.layout)),
              if (hidden.isEmpty && kids && provider.layout.splitContinueWatching)
                AppMenuItem(value: '', label: t.common.close),
            ],
          )
        : await showModalBottomSheet<String>(
            context: context,
            showDragHandle: true,
            useSafeArea: true,
            isScrollControlled: true,
            builder: (sheet) {
              String filter = '';
              return FractionallySizedBox(
                heightFactor: .8,
                child: StatefulBuilder(
                  builder: (context, refresh) => Column(
                    children: [
                      Text(t.homeLayout.addRow, style: Theme.of(context).textTheme.titleLarge),
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: TextField(
                          decoration: InputDecoration(
                            prefixIcon: const Icon(Icons.search),
                            hintText: t.homeLayout.rowSearch,
                          ),
                          onChanged: (v) => refresh(() => filter = v.toLowerCase().trim()),
                        ),
                      ),
                      Expanded(
                        child: ListView(
                          children: [
                            for (final (id, title) in [
                              if (!kids && !provider.layout.upcomingEpisodesEnabled)
                                ('upcoming', t.homeLayout.upcomingEpisodes),
                              if (!provider.layout.splitContinueWatching) ('split', t.discover.nextUp),
                              if (!kids) ('lists', t.mdblistShelves.title),
                              if (!kids) ('pins', t.homeLayout.pinnedCollections),
                              if (!kids) ('studios', t.homeLayout.manageStudios),
                            ])
                              if (title.toLowerCase().contains(filter))
                                ListTile(
                                  leading: const Icon(Icons.add),
                                  title: Text(title),
                                  onTap: () => Navigator.pop(sheet, id),
                                ),
                            for (final row in hidden)
                              if ('${row.title} ${_source(row, provider.layout)}'.toLowerCase().contains(filter))
                                ListTile(
                                  leading: const Icon(Icons.add_circle_outline),
                                  title: Text(row.title),
                                  subtitle: Text(_source(row, provider.layout)),
                                  onTap: () => Navigator.pop(sheet, homeRowKey(row)),
                                ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
    if (!mounted || choice == null || choice.isEmpty || provider.isDisposed) return;
    _search.clear();
    _update(() => _query = '');
    switch (choice) {
      case 'upcoming':
        await _editUpcoming();
      case 'split':
        await _save(() => provider.setSplitContinueWatching(true, reveal: true));
      case 'lists':
        await Navigator.of(context).push(MaterialPageRoute(builder: (_) => const MdblistShelvesScreen(fromHome: true)));
      case 'pins':
        await _pickPin(provider);
      case 'studios':
        await Navigator.of(context).push(MaterialPageRoute(builder: (_) => const StudioPreferencesScreen()));
      default:
        await _save(() => provider.setHidden(choice, false));
        if (mounted) _update(() => _selected = choice);
    }
  }

  Widget _pins(HomeLayoutProvider provider) {
    final pins = provider.layout.pins;
    return Column(
      children: [
        ListTile(
          title: Text(t.homeLayout.pinnedCollections),
          trailing: IconButton(
            icon: const Icon(Icons.add),
            tooltip: t.homeLayout.pinCollection,
            onPressed: () => _pickPin(provider),
          ),
        ),
        if (pins.isEmpty) Padding(padding: const EdgeInsets.all(14), child: Text(t.homeLayout.pinInstructions)),
        ReorderableListView.builder(
          shrinkWrap: true,
          primary: false,
          physics: const NeverScrollableScrollPhysics(),
          buildDefaultDragHandles: false,
          itemCount: pins.length,
          onReorderItem: (from, to) => _save(() => provider.reorderPins(from, to)),
          itemBuilder: (_, index) {
            final pin = pins[index];
            if (_remote) {
              return FocusableListTile(
                key: ValueKey('pin:${pin.globalKey}'),
                title: Text(pin.title ?? pin.id),
                subtitle: Text(pin.serverName ?? ''),
                trailing: const Icon(Icons.more_horiz),
                onTap: () async {
                  final action = await showAdaptiveAppMenu<int>(
                    context,
                    title: pin.title ?? pin.id,
                    focusFirstItem: true,
                    position: MediaQuery.sizeOf(context).center(Offset.zero),
                    entries: [
                      if (index > 0) AppMenuItem(value: -1, label: t.homeLayout.moveUp),
                      if (index < pins.length - 1) AppMenuItem(value: 1, label: t.homeLayout.moveDown),
                      AppMenuItem(value: 0, label: t.homeLayout.unpinCollection),
                    ],
                  );
                  if (!mounted || provider.isDisposed || action == null || provider.layout.pins != pins) return;
                  await _save(
                    () => action == 0 ? provider.setPinned(pin, false) : provider.reorderPins(index, index + action),
                  );
                },
              );
            }
            return ListTile(
              key: ValueKey('pin:${pin.globalKey}'),
              leading: ReorderableDragStartListener(index: index, child: const Icon(Icons.drag_indicator)),
              title: Text(pin.title ?? pin.id),
              subtitle: Text(pin.serverName ?? ''),
              trailing: IconButton(
                tooltip: t.homeLayout.unpinCollection,
                icon: const Icon(Icons.close),
                onPressed: () => _save(() => provider.setPinned(pin, false)),
              ),
            );
          },
        ),
      ],
    );
  }

  Future<void> _pickPin(HomeLayoutProvider provider) async {
    final libraries = context.read<LibrariesProvider?>()?.libraries ?? const [];
    final hidden = context.read<HiddenLibrariesProvider?>()?.hiddenLibraryKeys ?? const <String>{};
    final choices = libraries.where((l) => l.serverId != null && !l.hidden && !hidden.contains(l.globalKey)).toList();
    final index = await showModalBottomSheet<int>(
      context: context,
      showDragHandle: true,
      builder: (sheet) => ListView(
        children: [
          if (choices.isEmpty) ListTile(title: Text(t.libraries.noCollections)),
          for (final (i, lib) in choices.indexed)
            ListTile(
              autofocus: _remote && i == 0,
              title: Text(lib.title),
              subtitle: Text(lib.serverName ?? ''),
              onTap: () => Navigator.pop(sheet, i),
            ),
        ],
      ),
    );
    if (!mounted || index == null || provider.isDisposed || KidsProfileService.instance.isActiveKids) return;
    final library = choices[index];
    final client = context.tryGetMediaClientForServer(ServerId(library.serverId!));
    if (client == null) return showErrorDialog(context, t.homeLayout.saveFailed);
    final load = drainPages<MediaItem>(
      (start, size) => client.fetchCollectionsPage(library.id, start: start, size: size),
      pageSize: 64,
    );
    final pin = await showModalBottomSheet<MediaItem>(
      context: context,
      showDragHandle: true,
      builder: (sheet) => FutureBuilder(
        future: load,
        builder: (_, snapshot) {
          if (snapshot.hasError) return ListTile(title: Text(t.homeLayout.saveFailed));
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final items = snapshot.data!
              .where((item) => item.kind == MediaKind.collection && !provider.isPinned(item))
              .toList();
          if (items.isEmpty) return ListTile(title: Text(t.libraries.noCollections));
          return ListView.builder(
            itemCount: items.length,
            itemBuilder: (_, i) => ListTile(
              autofocus: _remote && i == 0,
              title: Text(items[i].displayTitle),
              onTap: () => Navigator.pop(sheet, items[i]),
            ),
          );
        },
      ),
    );
    if (!mounted || pin == null || provider.isDisposed || KidsProfileService.instance.isActiveKids) return;
    await _save(
      () => provider.setPinned(
        pin.copyWith(
          serverId: library.serverId,
          serverName: library.serverName,
          libraryId: pin.libraryId ?? library.id,
        ),
        true,
        reveal: true,
      ),
    );
  }

  Widget _posterSizes() => SettingsBuilder(
    prefs: const [SettingsService.homePosterSize],
    builder: (context) {
      final current = SettingsService.instance.read<int>(SettingsService.homePosterSize);
      final colors = Theme.of(context).colorScheme;
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(t.tvSettingsV2.posterSize),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                for (var size = 1; size <= 5; size++)
                  IconButton.filledTonal(
                    isSelected: size == current,
                    tooltip: '$size / 5',
                    onPressed: () => _save(() => SettingsService.instance.write(SettingsService.homePosterSize, size)),
                    icon: SizedBox(
                      width: 32,
                      height: 48,
                      child: Center(
                        child: Container(
                          width: 10 + size * 4.0,
                          height: 15 + size * 6.0,
                          decoration: BoxDecoration(
                            color: current == size ? colors.primary : colors.outline,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      );
    },
  );
}

class _RowMoves extends StatefulWidget {
  const _RowMoves({required this.index, required this.count, required this.onMove});
  final int index;
  final int count;
  final ValueChanged<int> onMove;

  @override
  State<_RowMoves> createState() => _RowMovesState();
}

class _RowMovesState extends State<_RowMoves> {
  String? _action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final last = widget.count - 1;
    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 4),
      child: Material(
        borderRadius: BorderRadius.circular(12),
        color: theme.colorScheme.surfaceContainerHigh,
        child: Row(
          children: [
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                _action ?? '${widget.index + 1} / ${widget.count}',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelMedium,
              ),
            ),
            for (final (label, icon, to) in [
              (t.homeLayout.moveToTop, Icons.vertical_align_top, 0),
              (t.homeLayout.moveUp, Icons.arrow_upward, widget.index - 1),
              (t.homeLayout.moveDown, Icons.arrow_downward, widget.index + 1),
              (t.homeLayout.moveToBottom, Icons.vertical_align_bottom, last),
            ])
              Focus(
                canRequestFocus: false,
                onFocusChange: (focused) {
                  if (mounted && (focused || _action == label)) setState(() => _action = focused ? label : null);
                },
                child: IconButton(
                  tooltip: label,
                  icon: Icon(icon, size: 20),
                  onPressed: to == widget.index || to < 0 || to > last ? null : () => widget.onMove(to),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _EditorArt extends InheritedWidget {
  const _EditorArt({required super.child, required this.extras, required this.hiddenLibraries, required this.kids});
  final (List<MediaHub>, List<MediaItem>) extras;
  final Set<String> hiddenLibraries;
  final bool kids;
  @override
  bool updateShouldNotify(_EditorArt oldWidget) =>
      extras != oldWidget.extras || hiddenLibraries != oldWidget.hiddenLibraries || kids != oldWidget.kids;
}

class ShelfArtworkStack extends StatelessWidget {
  const ShelfArtworkStack({super.key, required this.row});
  final MediaHub row;
  @override
  Widget build(BuildContext context) => SizedBox(
    width: 54,
    height: 45,
    child: Stack(
      children: [
        for (var i = 2; i >= 0; i--)
          PositionedDirectional(
            start: i * 12.0,
            top: i * 2.0,
            bottom: i * 2.0,
            width: 30,
            child: ShelfRowImage(row: row, index: i),
          ),
      ],
    ),
  );
}

class ShelfRowImage extends StatelessWidget {
  const ShelfRowImage({super.key, required this.row, required this.index, this.wide = false});
  final MediaHub row;
  final int index;
  final bool wide;
  @override
  Widget build(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<_EditorArt>();
    var items = row.items;
    if (scope != null && !scope.kids && items.isEmpty) {
      items = row.id == homeUpcomingEpisodesId
          ? scope.extras.$2
          : scope.extras.$1.where((r) => r.id == row.id).firstOrNull?.items ?? const [];
    }
    final item = items.elementAtOrNull(index);
    final blocked =
        item == null ||
        KidsProfileService.instance.isActiveKids ||
        scope?.hiddenLibraries.contains('${item.serverId}:${item.libraryId}') == true;
    final path = blocked
        ? null
        : item.isEpisode
        ? item.grandparentThumbPath ?? item.parentThumbPath
        : wide
        ? item.artPath ?? item.thumbPath
        : item.thumbPath;
    final colors = Theme.of(context).colorScheme;
    return AspectRatio(
      aspectRatio: wide ? 16 / 9 : 2 / 3,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(5),
        child: ColoredBox(
          color: Color.alphaBlend(colors.primary.withValues(alpha: .07 * (3 - index.clamp(0, 2))), colors.surfaceContainerHigh),
          child: path == null
              ? Icon(index == 0 ? Icons.movie_outlined : null, size: 18, color: colors.primary)
              : OptimizedMediaImage(
                  client: item?.serverId == null ? null : context.tryGetMediaClientForServer(ServerId(item!.serverId!)),
                  imagePath: path,
                  width: wide ? 220 : 90,
                  height: 132,
                  fit: BoxFit.cover,
                ),
        ),
      ),
    );
  }
}

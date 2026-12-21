import '../../i18n/kids_labels.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

import '../../connection/connection.dart';
import '../../connection/connection_registry.dart';
import '../../i18n/strings.g.dart';
import '../../profiles/active_profile_provider.dart';
import '../../profiles/plex_home_service.dart';
import '../../profiles/profile.dart';
import '../../profiles/profile_connection.dart';
import '../../profiles/profile_connection_registry.dart';
import '../../profiles/profile_registry.dart';
import '../../services/kids_profile_service.dart';
import '../../providers/libraries_provider.dart';
import '../../providers/multi_server_provider.dart';
import '../../media/media_library.dart';
import '../../media/media_kind.dart';
import '../../utils/app_logger.dart';
import '../../utils/error_dialog.dart';
import '../../utils/dialogs.dart';
import '../../utils/platform_detector.dart';
import '../../widgets/focusable_list_tile.dart';
import '../../widgets/focused_scroll_scaffold.dart';
import '../../widgets/settings_surface.dart';
import '../../widgets/tv_settings_chrome.dart';
import 'kids_settings_screen.dart';
import 'parent_access.dart';
import 'family_guide.dart';
import 'pin_entry_dialog.dart';
import 'profile_name_field.dart';
import 'profile_detail_screen.dart';
import '../../models/kids_avatar.dart';
import '../../models/kids_atmosphere.dart';
import '../../widgets/kids/kids_atmosphere_picker.dart';
import '../../widgets/kids/kids_avatar_chooser.dart';
import '../../widgets/kids/kids_avatar.dart';
import '../../models/kids_profile_backup.dart';
import 'kids_profile_backup_actions.dart';
import 'profile_teardown.dart';
import '../settings/add_connection_screen.dart';

/// Creates or edits a local kids profile and its viewing restrictions.
class KidsProfileScreen extends StatefulWidget {
  const KidsProfileScreen({super.key, this.profile, this.backup, this.familyAccess})
    : assert(profile == null || backup == null);
  final Profile? profile;
  final KidsProfileBackup? backup;
  final FamilyParentAccess? familyAccess;

  @override
  State<KidsProfileScreen> createState() => _KidsProfileScreenState();
}

class _KidsProfileScreenState extends State<KidsProfileScreen> {
  final _name = TextEditingController();
  final _nameFocus = FocusNode(debugLabel: 'KidsProfile:Name');
  final _ageFocus = FocusNode(debugLabel: 'KidsProfile:Age');
  final _service = KidsProfileService.instance;
  int _age = 7;
  bool _theme = true;
  String _afterglow = KidsProfileService.afterglow.first;
  var _recentRows = KidsProfileService.recentRows.toList();
  KidsAtmosphere _atmosphere = KidsAtmosphere.sunshine;
  KidsAvatarKind _avatar = KidsAvatarKind.explorer;
  bool _saving = false;
  bool _useParentPin = true;
  bool _chooseDifferentConnection = false;
  bool _allLibraries = true;
  Set<String> _libraries = {};
  bool _animationOnly = false;
  bool _allowUnrated = false;
  bool _approvedOnly = false;
  final _avoid = <String>{};
  int? _learningStart, _learningEnd;
  int? _storage;
  int? _weekend;
  bool _autoplay = true;
  bool _fitMovies = false;
  int? _dailyWatchMinutes;
  int? _bedtimeStart;
  int? _bedtimeEnd;
  List<MediaLibrary> _loadedLibraries = [];
  bool _loadingLibraries = false;
  late List<Object?> _initialValues;
  bool _discardConfirmed = false;
  final _draftRevision = ValueNotifier(0);
  late final _profileConnections = context.read<ProfileConnectionRegistry?>()?.watchForProfile(widget.profile!.id);
  late final _connections = context.read<ConnectionRegistry?>()?.watchConnections();

  List<Object?> get _values => [
    _name.text,
    _age,
    _theme,
    _afterglow,
    _recentRows.join(','),
    _atmosphere,
    _avatar,
    _chooseDifferentConnection,
    _useParentPin,
    _allLibraries,
    ...(_libraries.toList()..sort()),
    _animationOnly,
    _allowUnrated,
    _approvedOnly,
    ...(_avoid.toList()..sort()),
    _learningStart,
    _learningEnd,
    _storage,
    _weekend,
    _autoplay,
    _fitMovies,
    _dailyWatchMinutes,
    _bedtimeStart,
    _bedtimeEnd,
  ];

  bool get _dirty => !listEquals(_initialValues, _values);
  String get _librarySummary =>
      _allLibraries ? t.tvEdgeMenu.allLibraries : t.kids.libraryCount(count: _libraries.length);

  @override
  void initState() {
    super.initState();
    final profile = widget.profile;
    if (profile != null) {
      _name.text = profile.displayName;
      _age = _service.ageFor(profile.id);
      _theme = _service.themeFor(profile.id);
      _afterglow = _service.afterglowFor(profile.id);
      _recentRows = _service.recentRowsFor(profile.id).toList();
      _atmosphere = _service.atmosphereFor(profile.id);
      _avatar = _service.avatarFor(profile.id);
      final libraries = _service.librariesFor(profile.id);
      _allLibraries = libraries == null;
      _libraries = libraries ?? {};
      _animationOnly = _service.animationOnlyFor(profile.id);
      _allowUnrated = _service.allowUnratedFor(profile.id);
      _approvedOnly = _service.approvedOnlyFor(profile.id);
      _avoid.addAll(_service.avoidFor(profile.id));
      _learningStart = _service.learningStartFor(profile.id);
      _learningEnd = _service.learningEndFor(profile.id);
      _storage = _service.storageFor(profile.id);
      _weekend = _service.weekendFor(profile.id);
      _autoplay = _service.autoplayFor(profile.id);
      _fitMovies = _service.fitMoviesFor(profile.id);
      _dailyWatchMinutes = _service.dailyWatchMinutesFor(profile.id);
      _bedtimeStart = _service.bedtimeStartFor(profile.id);
      _bedtimeEnd = _service.bedtimeEndFor(profile.id);
    }
    final backup = widget.backup;
    if (backup != null) {
      _name.text = backup.name;
      _age = backup.maxAge;
      _theme = backup.theme;
      _recentRows = (backup.recentRows ?? KidsProfileService.recentRows)
          .where(KidsProfileService.recentRows.contains)
          .toSet()
          .toList();
      if (KidsProfileService.afterglow.contains(backup.scene)) _afterglow = backup.scene!;
      _atmosphere = backup.atmosphere;
      _avatar = backup.avatar;
      _allLibraries = backup.libraries == null;
      _libraries = {...?backup.libraries};
      _animationOnly = backup.animationOnly;
      _allowUnrated = backup.allowUnrated;
      _approvedOnly = backup.approvedOnly;
      _avoid.addAll(backup.avoid);
      _learningStart = backup.learningStart;
      _learningEnd = backup.learningEnd;
      _storage = backup.storageGiB;
      _weekend = backup.weekend;
      _autoplay = backup.autoplay;
      _fitMovies = backup.fitMovies;
      _dailyWatchMinutes = backup.dailyWatchMinutes;
      _bedtimeStart = backup.bedtimeStart;
      _bedtimeEnd = backup.bedtimeEnd;
    }
    _initialValues = _values;
    _loadLibraries();
  }

  Future<void> _loadLibraries() async {
    final servers = context.read<MultiServerProvider?>();
    if (servers == null || _service.isActiveKids) return;
    _loadingLibraries = true;
    try {
      final result = await servers.aggregationService.getMediaLibrariesFromAllServers();
      if (mounted) _updateDraft(() => _loadedLibraries = result.libraries);
    } catch (error, stack) {
      appLogger.w('Could not load library choices for kids profile', error: error, stackTrace: stack);
    } finally {
      if (mounted) _updateDraft(() => _loadingLibraries = false);
    }
  }

  @override
  void dispose() {
    _name.dispose();
    _nameFocus.dispose();
    _ageFocus.dispose();
    _draftRevision.dispose();
    super.dispose();
  }

  void _updateDraft(VoidCallback change) {
    setState(change);
    _draftRevision.value++;
  }

  Future<void> _save() async {
    if (_saving || _name.text.trim().isEmpty || _service.isActiveKids) return;
    final name = _name.text.trim();
    final active = context.read<ActiveProfileProvider>();
    final parent = active.active;
    if (parent == null) return;
    final registry = context.read<ProfileRegistry>();
    final bindings = context.read<ProfileConnectionRegistry>();
    setState(() => _saving = true);
    String? newId;
    try {
      if (_service.hasParentPin) {
        if (!await (widget.familyAccess?.ensure(context) ?? ensureParentAccess(context))) return;
      } else if (!_service.parentPinOptedOut && _useParentPin) {
        final pin = await captureAndConfirmPin(
          context,
          setLabel: t.kids.setParentPin,
          confirmLabel: t.family.confirmParentPin,
          onMismatch: (ctx) => showErrorDialog(ctx, t.profiles.pinsDontMatch),
        );
        if (pin == null || !mounted || active.activeId != parent.id || _service.isActiveKids) return;
        await _service.setParentPin(pin);
      } else if (!_service.parentPinOptedOut) {
        final confirmed = await showConfirmDialog(
          context,
          title: t.kids.pinChoice,
          message: t.kids.pinDisabledWarning,
          confirmText: t.kids.disableParentPin,
        );
        if (!confirmed || !mounted || active.activeId != parent.id || _service.isActiveKids) return;
        await _service.disableParentPin();
      }
      if (!mounted || active.activeId != parent.id || _service.isActiveKids) return;
      final existing = widget.profile;
      if (existing != null) {
        await _service.setChild(
          existing.id,
          parentId: _service.parentFor(existing.id) ?? parent.id,
          maxAge: _age,
          theme: _theme,
          scene: _afterglow,
          recentRows: _recentRows,
          atmosphere: _atmosphere,
          avatar: _avatar,
          restrictLibraries: !_allLibraries,
          allowedLibraries: _allLibraries ? null : _libraries,
          animationOnly: _animationOnly,
          allowUnrated: _allowUnrated,
          approvedOnly:
              _service.parentFor(existing.id) == parent.id && _service.approvedOnlyFor(existing.id) != _approvedOnly
              ? _approvedOnly
              : null,
          updateTimeLimits: true,
          avoid: _avoid.toList(),
          learningStart: _learningStart,
          learningEnd: _learningEnd,
          storageGiB: _storage,
          weekend: _weekend,
          autoplay: _autoplay,
          fitMovies: _fitMovies,
          dailyWatchMinutes: _dailyWatchMinutes,
          bedtimeStart: _bedtimeStart,
          bedtimeEnd: _bedtimeEnd,
        );
        await registry.rename(existing.id, name);
      } else {
        final connections = await bindings.listForProfile(parent.id);
        if (!mounted || active.activeId != parent.id || _service.isActiveKids) return;
        // Active Plex Home principals also have a token-bearing parent row,
        // written by the binder. Never fall back to a different Plex user.
        if (connections.isEmpty && !_chooseDifferentConnection) {
          if (mounted) await showErrorDialog(context, t.kids.noConnections);
          return;
        }
        final id = 'local-${const Uuid().v4()}';
        newId = id;
        await _service.setChild(
          id,
          parentId: parent.id,
          maxAge: _age,
          theme: _theme,
          scene: _afterglow,
          recentRows: _recentRows,
          atmosphere: _atmosphere,
          avatar: _avatar,
          restrictLibraries: !_allLibraries,
          allowedLibraries: _allLibraries ? null : _libraries,
          animationOnly: _animationOnly,
          allowUnrated: _allowUnrated,
          approvedOnly: _approvedOnly ? true : null,
          learning: widget.backup?.learning,
          hiddenTitles: widget.backup?.hiddenTitles,
          restoredGuide: widget.backup?.guide,
          companion: widget.backup?.companion,
          approvedTitles: widget.backup?.approvedTitles.isNotEmpty == true ? widget.backup!.approvedTitles : null,
          updateTimeLimits: true,
          avoid: _avoid.toList(),
          learningStart: _learningStart,
          learningEnd: _learningEnd,
          storageGiB: _storage,
          weekend: _weekend,
          autoplay: _autoplay,
          fitMovies: _fitMovies,
          dailyWatchMinutes: _dailyWatchMinutes,
          bedtimeStart: _bedtimeStart,
          bedtimeEnd: _bedtimeEnd,
        );
        final child = Profile.local(
          id: id,
          displayName: name,
          createdAt: DateTime.now(),
          sortOrder: DateTime.now().millisecondsSinceEpoch,
        );
        await registry.upsert(child);
        if (_chooseDifferentConnection) {
          if (!mounted || active.activeId != parent.id || _service.isActiveKids) {
            throw StateError('Profile changed while creating a child');
          }
          final added = await Navigator.of(
            context,
          ).push<bool>(MaterialPageRoute(builder: (_) => AddConnectionScreen(targetProfile: child, onboarding: true)));
          if (added != true ||
              !mounted ||
              active.activeId != parent.id ||
              _service.isActiveKids ||
              (await bindings.listForProfile(id)).isEmpty) {
            for (final connection in await bindings.listForProfile(id)) {
              await bindings.remove(id, connection.connectionId);
            }
            await registry.remove(id);
            await _service.removeProfile(id);
            newId = null;
            return;
          }
        } else {
          for (final connection in connections) {
            await bindings.upsert(connection.copyWith(profileId: id, lastUsedAt: null));
          }
        }
        if (widget.backup case final backup?) await _service.restoreViewingExclusions(id, backup.viewingExclusions);
        if (!_service.hasHideKidsPreference(parent.id)) await _service.setHideKids(parent.id, true);
      }
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('${widget.profile == null ? t.kids.created : t.kids.updated} · $name')));
      Navigator.of(context).pop(true);
    } catch (error, stack) {
      appLogger.e('Could not save kids profile', error: error, stackTrace: stack);
      if (newId != null) {
        for (final connection in await bindings.listForProfile(newId)) {
          await bindings.remove(newId, connection.connectionId);
        }
        await registry.remove(newId);
        await _service.removeProfile(newId);
      }
      if (mounted) await showErrorDialog(context, t.kids.saveFailed);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _backupProfile() async {
    final profile = widget.profile;
    if (_saving || profile == null || _service.isActiveKids) return;
    _updateDraft(() => _saving = true);
    try {
      await backUpKidsProfile(context, profile);
    } finally {
      if (mounted) _updateDraft(() => _saving = false);
    }
  }

  Future<void> _deleteProfile(BuildContext sectionContext) async {
    final profile = widget.profile;
    if (_saving || profile == null || _service.isActiveKids || !_service.isKids(profile.id)) return;
    final owner = _service.activeId;
    _updateDraft(() => _saving = true);
    try {
      if (!await ensureParentAccess(context) || !mounted || _service.activeId != owner || _service.isActiveKids) return;
      final deleted = await confirmAndDeleteProfile(
        context,
        profile: profile,
        title: t.kids.deleteProfile,
        message: t.kids.deleteExplain(name: profile.displayName),
        confirmText: t.common.delete,
        isActionCurrent: () => _service.activeId == owner && !_service.isActiveKids,
      );
      if (!mounted || !deleted) return;
      if (sectionContext.mounted) Navigator.of(sectionContext).pop(true);
    } finally {
      if (mounted) _updateDraft(() => _saving = false);
    }
  }

  Future<void> _manageConnections(Profile profile) async {
    final active = context.read<ActiveProfileProvider>();
    final owner = active.activeId;
    final generation = active.identityMutationGeneration;
    if (owner == null || _service.isActiveKids || !_service.isKids(profile.id)) return;
    if (!await ensureParentAccess(context) ||
        !mounted ||
        active.activeId != owner ||
        active.identityMutationGeneration != generation ||
        _service.isActiveKids ||
        !_service.isKids(profile.id)) {
      return;
    }
    await TvSettingsNavigation.push(
      context,
      (_) => ProfileDetailScreen.connections(profile: profile),
      t.kids.manageConnections,
    );
  }

  void _selectConnection(bool different) {
    if (_chooseDifferentConnection == different) return;
    setState(() {
      _chooseDifferentConnection = different;
      _allLibraries = true;
      _libraries.clear();
    });
  }

  Widget _serverAccount(BuildContext context, {required bool compact}) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final profile = widget.profile;

    Widget choice(bool different, IconData icon, String title, String subtitle) {
      final selected = _chooseDifferentConnection == different;
      final shape = RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: selected ? colors.primary : colors.outlineVariant),
      );
      return Material(
        color: selected ? Color.alphaBlend(colors.primary.withValues(alpha: .10), colors.surface) : colors.surface,
        shape: shape,
        clipBehavior: Clip.antiAlias,
        child: Semantics(
          checked: selected,
          inMutuallyExclusiveGroup: true,
          child: FocusableListTile(
            key: ValueKey(different ? 'kids-choose-different-connection' : 'kids-use-current-account'),
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
            dense: false,
            visualDensity: VisualDensity.standard,
            leading: Icon(icon, color: colors.primary),
            title: Text(title, style: theme.textTheme.titleSmall),
            subtitle: Text(subtitle, style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant)),
            trailing: Icon(
              selected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
              color: selected ? colors.primary : colors.onSurfaceVariant,
              size: 20,
            ),
            enabled: !_saving,
            onTap: _saving ? null : () => _selectConnection(different),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(t.kids.serverAccount, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        if (profile == null) ...[
          if (!compact) ...[
            Text(t.kids.serverAccountHint, style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant)),
            const SizedBox(height: 6),
          ],
          choice(false, Icons.dns_outlined, t.kids.useCurrentAccount, t.kids.currentAccountHint),
          const SizedBox(height: 6),
          choice(
            true,
            Icons.person_add_alt_1_outlined,
            t.profileStartup.chooseKidsConnection,
            t.kids.differentAccountHint,
          ),
        ] else
          StreamBuilder<List<ProfileConnection>>(
            stream: _profileConnections,
            builder: (context, links) => StreamBuilder<List<Connection>>(
              stream: _connections,
              builder: (context, connections) {
                final byId = {
                  for (final connection in connections.data ?? const <Connection>[]) connection.id: connection,
                };
                final homeUsers = context.read<PlexHomeService?>()?.current;
                final labels = [
                  for (final link in links.data ?? const <ProfileConnection>[])
                    if (byId[link.connectionId] case final connection?)
                      if (homeUsers?[connection.id]?.where((user) => user.uuid == link.userIdentifier).firstOrNull
                          case final user?)
                        t.profiles.plexAccountUserChip(user: user.displayName, account: connection.displayLabel)
                      else
                        connection.displayName,
                ];
                final loading =
                    links.connectionState == ConnectionState.waiting ||
                    connections.connectionState == ConnectionState.waiting;
                return Card(
                  margin: EdgeInsets.zero,
                  child: FocusableListTile(
                    key: const ValueKey('kids-manage-connections'),
                    dense: false,
                    leading: const Icon(Icons.dns_outlined),
                    title: Text(t.kids.manageConnections),
                    subtitle: loading
                        ? null
                        : Text(
                            labels.isEmpty ? t.profiles.noConnections : labels.join(' · '),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: _saving ? null : () => _manageConnections(profile),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }

  List<MediaLibrary> _availableLibraries(BuildContext context) {
    final libraryProvider = context.watch<LibrariesProvider?>();
    final available = {
      ...{for (final library in _loadedLibraries) library.globalKey: library},
      ...{for (final library in libraryProvider?.libraries ?? <MediaLibrary>[]) library.globalKey: library},
    };
    return available.values
        .where((library) => library.kind == MediaKind.movie || library.kind == MediaKind.show)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    if (_service.isActiveKids) return const KidsSettingsScreen();
    final tv = PlatformDetector.isTV();
    final editing = widget.profile != null;
    return PopScope(
      canPop: !_dirty || _saving || _discardConfirmed,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop || _saving) return;
        final discard = await showConfirmDialog(
          context,
          title: t.kids.discardTitle,
          message: t.kids.discardMessage,
          confirmText: t.kids.discardAction,
        );
        if (!discard || !context.mounted) return;
        setState(() => _discardConfirmed = true);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) Navigator.of(context).pop();
        });
      },
      child: FocusedScrollScaffold(
        studio: !editing && widget.backup == null,
        title: Text(
          widget.backup != null
              ? t.kids.restoreProfile
              : widget.profile == null
              ? t.kids.addProfile
              : t.kids.editorTitle,
        ),
        onBackPressed: () => Navigator.of(context).maybePop(),
        bottomBar: SafeArea(
          top: false,
          minimum: const EdgeInsets.fromLTRB(24, 8, 24, 8),
          child: Center(
            heightFactor: 1,
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: tv ? 1080 : 680),
              child: _draftFooter(
                context,
                tv: tv,
                action: FilledButton.icon(
                  style: FilledButton.styleFrom(minimumSize: Size(tv ? 168 : double.infinity, 48)),
                  onPressed: _saving || _name.text.trim().isEmpty ? null : _save,
                  icon: Icon(_chooseDifferentConnection ? Icons.arrow_forward_rounded : Icons.check),
                  label: Text(
                    _chooseDifferentConnection
                        ? t.kids.continueToConnection
                        : editing || widget.backup != null
                        ? t.common.save
                        : t.kids.createProfile,
                  ),
                ),
              ),
            ),
          ),
        ),
        slivers: [
          SliverPadding(
            padding: tv ? tvSettingsInsets(MediaQuery.sizeOf(context).width) : const EdgeInsets.all(20),
            sliver: SliverToBoxAdapter(
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: tv ? 1080 : 680),
                  child: LayoutBuilder(
                    builder: (context, bounds) {
                      final split = tv && bounds.maxWidth >= 620;
                      return SettingsSurfaceScope(
                        largeTargets: false,
                        focusOutline: tv,
                        child: _buildForm(context, Theme.of(context), split: split),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String get _draftScene => _service.olderLayoutFor(widget.profile?.id ?? '', age: _age) ? _afterglow : 'Carousel';

  Widget _homePreview() => KidsHomePreview(
    value: _atmosphere,
    scene: _draftScene,
    tv: PlatformDetector.isTV(),
    name: _name.text.trim(),
    themed: _theme,
  );

  Widget _buildForm(BuildContext context, ThemeData theme, {required bool split}) {
    final selectedNames = _allLibraries
        ? const <String>[]
        : [
            for (final library in _availableLibraries(context))
              if (_libraries.contains(library.globalKey)) library.title,
          ];
    final older = _draftScene != 'Carousel';
    final showPinChoice = !_service.hasKids && !_service.hasParentPin && !_service.parentPinOptedOut;
    final compactTv = split && MediaQuery.sizeOf(context).height < 600;
    final pin = _section(
      'pin',
      t.kids.parentPin,
      _service.hasParentPin
          ? t.profiles.pinSet
          : showPinChoice && _useParentPin
          ? t.kids.setParentPin
          : t.family.parentPinOff,
      const Icon(Icons.lock_outline_rounded),
      (_) => [
        if (showPinChoice)
          SwitchListTile(
            key: const ValueKey('kids-use-parent-pin'),
            title: Text(t.kids.pinChoice),
            subtitle: Text(t.kids.pinChoiceHint),
            value: _useParentPin,
            onChanged: _saving ? null : (value) => _updateDraft(() => _useParentPin = value),
          )
        else
          Text(t.kids.pinExplain),
      ],
    );
    final avatar = KidsAvatar(avatar: _avatar, size: 36, older: _age >= 12);
    final appearance = <Widget>[
      if (split) ...[
        if (_theme) Text(older ? t.kidsUi.labelAfterglow : kidsLabel(_draftScene), style: theme.textTheme.titleSmall),
        const SizedBox(height: 8),
        _homePreview(),
        const SizedBox(height: 8),
      ],
      _section(
        'character',
        t.kids.avatar,
        kidsAvatarLabel(_avatar),
        avatar,
        (_) => [
          KidsAvatarChooser(
            value: _avatar,
            older: _age >= 12,
            onChanged: _saving ? null : (value) => _updateDraft(() => _avatar = value),
          ),
        ],
      ),
      _section(
        'appearance',
        t.kids.appearanceSection,
        !_theme ? t.common.off : kidsLabel(_draftScene),
        const Icon(Icons.palette_outlined),
        (_) => [
          SwitchListTile(
            title: Text(t.kids.theme),
            subtitle: Text(t.kids.themeExplain),
            value: _theme,
            onChanged: _saving ? null : (value) => _updateDraft(() => _theme = value),
          ),
          if (_theme) ...[
            if (older)
              AfterglowPicker(
                scene: _draftScene,
                onChanged: _saving ? null : (v) => _updateDraft(() => _afterglow = v),
              ),
            if (!PlatformDetector.isTV() || MediaQuery.sizeOf(context).width < 700) _homePreview(),
            const SizedBox(height: 12),
            KidsAtmospherePicker(
              value: _atmosphere,
              scene: _draftScene,
              onChanged: _saving ? null : (value) => _updateDraft(() => _atmosphere = value),
            ),
            ListTile(
              title: Text(t.homeLayout.rows),
              trailing: _recentRows.length == 2
                  ? IconButton(
                      tooltip: '${t.homeLayout.moveUp}: ${kidsLabel(_recentRows.last)}',
                      icon: const Icon(Icons.swap_vert_rounded),
                      onPressed: _saving ? null : () => _updateDraft(() => _recentRows = _recentRows.reversed.toList()),
                    )
                  : null,
            ),
            for (final row in {..._recentRows, ...KidsProfileService.recentRows})
              SwitchListTile(
                title: Text(kidsLabel(row)),
                value: _recentRows.contains(row),
                onChanged: _saving
                    ? null
                    : (enabled) => _updateDraft(() {
                        if (enabled) {
                          _recentRows.add(row);
                        } else {
                          _recentRows.remove(row);
                        }
                      }),
              ),
          ],
        ],
      ),
      if (compactTv) pin,
    ];
    final setup = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (widget.backup != null) ...[Text(t.kids.restoreReview), const SizedBox(height: 16)],
        Text(t.profiles.profileNameLabel, style: theme.textTheme.titleSmall),
        const SizedBox(height: 6),
        Row(
          children: [
            Expanded(
              child: ProfileNameField(
                controller: _name,
                focusNode: _nameFocus,
                hintText: t.kids.name,
                onChanged: () => setState(() {}),
              ),
            ),
            if (!split) ...[const SizedBox(width: 12), avatar],
          ],
        ),
        const SizedBox(height: 16),
        _serverAccount(context, compact: compactTv),
        const SizedBox(height: 8),
        _section(
          'watch',
          t.kids.watchSection,
          [
            _age == 0 ? t.family.allAges : t.family.upToAge(age: _age),
            if (_animationOnly) t.kids.animationOnly,
            if (_allowUnrated) t.kids.allowUnrated,
            if (_approvedOnly) t.kids.approvedOnly,
          ].join(' · '),
          const Icon(Icons.movie_outlined),
          (context) {
            return [
              Text(t.kids.ageGroup, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              DropdownButtonFormField<int>(
                isExpanded: true,
                focusNode: _ageFocus,
                initialValue: _age,
                items: [
                  DropdownMenuItem(value: 0, child: Text(t.kids.allAges)),
                  DropdownMenuItem(value: 7, child: Text(t.kids.age7)),
                  DropdownMenuItem(value: 12, child: Text(t.kids.age12)),
                  DropdownMenuItem(value: 16, child: Text(t.kids.age16)),
                ],
                onChanged: _saving ? null : (value) => _updateDraft(() => _age = value ?? 7),
              ),
              const SizedBox(height: 8),
              _watchHint(context, t.kids.ratingExplain),
              const SizedBox(height: 16),
              SwitchListTile(
                key: const ValueKey('kids-allow-unrated'),
                title: Text(t.kids.allowUnrated),
                subtitle: Text(t.kids.unratedExplain),
                value: _allowUnrated,
                onChanged: _saving ? null : (value) => _updateDraft(() => _allowUnrated = value),
              ),
              SwitchListTile(
                key: const ValueKey('kids-animation-only'),
                title: Text(t.kids.animationOnly),
                subtitle: Text(t.kids.animationExplain),
                value: _animationOnly,
                onChanged: _saving ? null : (value) => _updateDraft(() => _animationOnly = value),
              ),
              if (widget.profile == null || _service.parentFor(widget.profile!.id) == _service.activeId)
                SwitchListTile(
                  key: const ValueKey('kids-approved-only'),
                  title: Text(t.kids.approvedOnly),
                  subtitle: Text(t.kids.approvedOnlyHint),
                  value: _approvedOnly,
                  onChanged: _saving ? null : (value) => _updateDraft(() => _approvedOnly = value),
                ),
              const SizedBox(height: 24),
              if (widget.profile case final profile?)
                if (_service.activeId != null && _service.parentFor(profile.id) == _service.activeId)
                  ListTile(
                    leading: const Icon(Icons.shield_outlined),
                    title: Text(t.kidsUi.labelFamilyIntelligence),
                    subtitle: Text(t.kidsUi.labelCheckAgeRatingsReviewTitlesAndSetContent),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: _saving
                        ? null
                        : () async {
                            final parent = _service.activeId;
                            if (parent == null ||
                                !await ensureParentAccess(context) ||
                                !context.mounted ||
                                _service.activeId != parent) {
                              return;
                            }
                            await Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => FamilyGuide(child: profile.id, parent: parent),
                              ),
                            );
                          },
                  ),
              if (!_chooseDifferentConnection)
                ExpansionTile(
                  title: Text(t.kidsUi.labelSensitiveContent),
                  subtitle: Text(t.kidsUi.labelHidesMatchesInEnglishDescriptionsGenresAndAdvisories),
                  children: [
                    for (final label in KidsProfileService.sensitivities.keys)
                      CheckboxListTile(
                        title: Text(kidsLabel(label)),
                        value: _avoid.contains(label),
                        onChanged: _saving
                            ? null
                            : (v) => _updateDraft(() {
                                if (v == true) {
                                  _avoid.add(label);
                                } else {
                                  _avoid.remove(label);
                                }
                              }),
                      ),
                  ],
                ),
              DropdownButtonFormField<int>(
                isExpanded: true,
                initialValue: _storage ?? 0,
                decoration: InputDecoration(
                  labelText: t.kidsUi.labelTravelDownloadAllowance,
                  helperText: t.kidsUi.labelUsesReportedMediaSizesExistingDownloadsAreKept,
                  helperMaxLines: 3,
                ),
                items: [
                  for (final size in {0, 1, 2, 5, 10, 20, 50, 100, ?_storage})
                    DropdownMenuItem(value: size, child: Text(size == 0 ? t.kidsUi.labelNoLimit : '$size GiB')),
                ],
                onChanged: _saving ? null : (v) => _updateDraft(() => _storage = v == 0 ? null : v),
              ),
            ];
          },
        ),
        _section(
          'time',
          t.kids.timeLimits,
          [
            _dailyWatchMinutes == null
                ? t.kids.noTimeLimit
                : '${t.kids.dailyWatchLimit}: ${t.kids.minutesLimit(minutes: _dailyWatchMinutes!)}',
            '${t.kids.bedtime}: ${_bedtimeStart == null ? t.common.off : '${_clock(_bedtimeStart!)}–${_clock(_bedtimeEnd!)}'}',
          ].join(' · '),
          const Icon(Icons.schedule_rounded),
          (_) => [
            SwitchListTile(
              title: Text(t.kidsUi.labelPlayTheNextEpisodeAutomatically),
              subtitle: Text(t.kidsUi.labelAlwaysOffInTheLast30MinutesBefore),
              value: _autoplay,
              onChanged: _saving ? null : (v) => _updateDraft(() => _autoplay = v),
            ),
            SwitchListTile(
              title: Text(t.kidsUi.labelOnlyStartMoviesThatFitBeforeBedtime),
              subtitle: Text(t.kidsUi.labelUsesTheFullRuntimeMoviesWithoutARuntime),
              value: _fitMovies,
              onChanged: _saving ? null : (v) => _updateDraft(() => _fitMovies = v),
            ),
            DropdownButtonFormField<int>(
              isExpanded: true,
              initialValue: _weekend ?? 0,
              decoration: InputDecoration(labelText: t.kidsUi.labelSaturdayAndSunday),
              items: [
                DropdownMenuItem(value: 0, child: Text(t.kidsUi.labelUseDailyLimit)),
                for (final n in {for (int m = 30; m <= 720; m += 30) m, ?_weekend})
                  DropdownMenuItem(
                    value: n,
                    child: Text(t.kids.minutesLimit(minutes: n)),
                  ),
              ],
              onChanged: _saving ? null : (v) => _updateDraft(() => _weekend = v == 0 ? null : v),
            ),
            const SizedBox(height: 16),
            Text(t.kids.dailyWatchLimitHint),
            const SizedBox(height: 20),
            DropdownButtonFormField<int>(
              key: const ValueKey('kids-daily-watch-limit'),
              decoration: InputDecoration(labelText: t.kids.dailyWatchLimit),
              initialValue: _dailyWatchMinutes ?? 0,
              items: [
                DropdownMenuItem(value: 0, child: Text(t.kids.noTimeLimit)),
                for (var minutes = 30; minutes <= 720; minutes += 30)
                  DropdownMenuItem(
                    value: minutes,
                    child: Text(t.kids.minutesLimit(minutes: minutes)),
                  ),
                if (_dailyWatchMinutes != null && (_dailyWatchMinutes! > 720 || _dailyWatchMinutes! % 30 != 0))
                  DropdownMenuItem(
                    value: _dailyWatchMinutes,
                    child: Text(t.kids.minutesLimit(minutes: _dailyWatchMinutes!)),
                  ),
              ],
              onChanged: _saving ? null : (value) => _updateDraft(() => _dailyWatchMinutes = value == 0 ? null : value),
            ),
            const SizedBox(height: 12),
            SwitchListTile(
              key: const ValueKey('kids-bedtime-enabled'),
              title: Text(t.kids.bedtime),
              subtitle: Text(
                _service.parentPinOptedOut || (!_service.hasParentPin && !_useParentPin)
                    ? t.kids.timeLimitNoPinHint
                    : t.kids.bedtimeHint,
              ),
              value: _bedtimeStart != null,
              onChanged: _saving
                  ? null
                  : (enabled) => _updateDraft(() {
                      _bedtimeStart = enabled ? 20 * 60 : null;
                      _bedtimeEnd = enabled ? 7 * 60 : null;
                    }),
            ),
            SwitchListTile(
              title: Text(t.kidsUi.labelLearningHours),
              subtitle: Text(t.kidsUi.labelOnlyTitlesMarkedByAParentInKids),
              value: _learningStart != null,
              onChanged: _saving
                  ? null
                  : (v) => _updateDraft(() {
                      _learningStart = v ? 540 : null;
                      _learningEnd = v ? 660 : null;
                    }),
            ),
            if (_learningStart != null) ...[
              _bedtimePicker('Learning starts', _learningStart!, (v) => _learningStart = v),
              _bedtimePicker('Learning ends', _learningEnd!, (v) => _learningEnd = v),
            ],
            if (_bedtimeStart != null) ...[
              const SizedBox(height: 16),
              _bedtimePicker(t.kids.bedtimeStart, _bedtimeStart!, (value) => _bedtimeStart = value),
              const SizedBox(height: 20),
              _bedtimePicker(t.kids.bedtimeEnd, _bedtimeEnd!, (value) => _bedtimeEnd = value),
            ],
            const SizedBox(height: 24),
          ],
        ),
        if (!compactTv) pin,
        if (!_chooseDifferentConnection)
          _section(
            'libraries',
            t.kids.allowedLibraries,
            [_librarySummary, ...selectedNames].join(' · '),
            const Icon(Icons.video_library_outlined),
            _libraryChoices,
          )
        else
          _watchHint(context, t.profileStartup.chooseKidsConnectionHint),
        if (!split) ...appearance,
        if (widget.profile != null)
          _section(
            'more',
            t.kids.moreSection,
            '${t.kids.backupProfile} · ${t.kids.deleteProfile}',
            const Icon(Icons.more_horiz),
            (sectionContext) => [
              OutlinedButton.icon(
                key: const ValueKey('kids-backup-profile'),
                onPressed: _saving ? null : _backupProfile,
                icon: const Icon(Icons.download_rounded),
                label: Text(t.kids.backupProfile),
              ),
              const SizedBox(height: 12),
              TextButton.icon(
                key: const ValueKey('kids-delete-profile'),
                onPressed: _saving ? null : () => _deleteProfile(sectionContext),
                style: TextButton.styleFrom(foregroundColor: Theme.of(context).colorScheme.error),
                icon: const Icon(Icons.delete_outline_rounded),
                label: Text(t.kids.deleteProfile),
              ),
            ],
          ),
      ],
    );
    if (!split) return setup;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 3, child: setup),
        const SizedBox(width: 28),
        Expanded(
          flex: 2,
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: appearance),
        ),
      ],
    );
  }

  String _clock(int minutes) => TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60).format(context);

  Widget _draftFooter(BuildContext context, {required bool tv, required Widget action}) {
    final theme = Theme.of(context);
    final status = !_dirty
        ? const SizedBox.shrink()
        : Padding(
            padding: EdgeInsets.only(bottom: tv ? 0 : 6),
            child: Text(
              [if (!_chooseDifferentConnection) _librarySummary, t.kids.discardMessage].join(tv ? ' · ' : '\n'),
              style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              textAlign: tv ? TextAlign.start : TextAlign.center,
            ),
          );
    if (tv) {
      return Row(
        children: [
          Expanded(child: status),
          const SizedBox(width: 12),
          Flexible(
            child: Align(alignment: AlignmentDirectional.centerEnd, heightFactor: 1, child: action),
          ),
        ],
      );
    }
    return Column(mainAxisSize: MainAxisSize.min, children: [status, action]);
  }

  List<Widget> _libraryChoices(BuildContext context) {
    final libraries = _availableLibraries(context);
    final colors = Theme.of(context).colorScheme;
    return [
      SwitchListTile(
        key: const ValueKey('kids-all-libraries'),
        title: Text(t.kids.allLibraries),
        subtitle: Text(t.kids.allLibrariesHint),
        value: _allLibraries,
        onChanged: _saving ? null : (value) => _updateDraft(() => _allLibraries = value),
      ),
      if (!_allLibraries) ...[
        if (_loadingLibraries)
          const LinearProgressIndicator()
        else if (libraries.isEmpty)
          Text(t.kids.librariesUnavailable),
        if (_libraries.isEmpty) Text(t.kids.noLibrariesSelected, style: TextStyle(color: colors.error)),
        for (final library in libraries)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: CheckboxListTile(
              key: ValueKey('kids-library-${library.globalKey}'),
              selected: _libraries.contains(library.globalKey),
              selectedTileColor: colors.primaryContainer,
              activeColor: colors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: BorderSide(
                  color: _libraries.contains(library.globalKey) ? colors.primary : colors.outlineVariant,
                ),
              ),
              title: Text(library.title),
              subtitle: Text(
                [
                  if (library.serverName != null) library.serverName!,
                  library.kind == MediaKind.movie ? t.studios.movies : t.studios.shows,
                ].join(' · '),
              ),
              value: _libraries.contains(library.globalKey),
              onChanged: _saving
                  ? null
                  : (value) => _updateDraft(() {
                      if (value == true) {
                        _libraries.add(library.globalKey);
                      } else {
                        _libraries.remove(library.globalKey);
                      }
                    }),
            ),
          ),
        for (final key in _libraries.difference(libraries.map((library) => library.globalKey).toSet()))
          CheckboxListTile(
            title: Text(t.kids.unavailableLibrary),
            subtitle: Text(key),
            value: true,
            onChanged: _saving ? null : (_) => _updateDraft(() => _libraries.remove(key)),
          ),
      ],
      const SizedBox(height: 8),
      _watchHint(context, t.kids.librariesExplain),
    ];
  }

  Widget _watchHint(BuildContext context, String label) {
    final theme = Theme.of(context);
    return Text(label, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant));
  }

  Widget _section(String id, String title, String summary, Widget icon, List<Widget> Function(BuildContext) children) {
    final line = Border(bottom: BorderSide(color: Theme.of(context).colorScheme.outlineVariant));
    if (PlatformDetector.isTV()) {
      return DecoratedBox(
        key: PageStorageKey('kids-section-$id'),
        decoration: BoxDecoration(border: line),
        child: FocusableListTile(
          visualDensity: const VisualDensity(vertical: -2),
          contentPadding: const EdgeInsets.symmetric(horizontal: 10),
          leading: icon,
          title: Text(title),
          subtitle: Text(summary, maxLines: 1, overflow: TextOverflow.ellipsis),
          trailing: const Icon(Icons.chevron_right_rounded),
          onTap: _saving ? null : () => _openSection(id, title, children),
        ),
      );
    }
    return ExpansionTile(
      key: PageStorageKey('kids-section-$id'),
      dense: true,
      minTileHeight: 52,
      visualDensity: const VisualDensity(vertical: -2),
      tilePadding: const EdgeInsets.symmetric(horizontal: 10),
      shape: line,
      collapsedShape: line,
      leading: icon,
      title: Text(title),
      subtitle: Text(summary, maxLines: 1, overflow: TextOverflow.ellipsis),
      expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
      childrenPadding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      children: [
        Builder(
          builder: (context) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children(context)),
        ),
      ],
    );
  }

  Future<void> _openSection(String id, String title, List<Widget> Function(BuildContext) children) async {
    final preview = (id == 'watch' || id == 'appearance') && MediaQuery.sizeOf(context).width >= 700;
    final deleted = await TvSettingsNavigation.push<bool>(
      context,
      (context) => ListenableBuilder(
        listenable: _draftRevision,
        builder: (context, _) => _service.isActiveKids
            ? const KidsSettingsScreen()
            : PopScope(
                canPop: !_saving,
                child: FocusedScrollScaffold(
                  studio: widget.profile == null && widget.backup == null,
                  title: Text(title),
                  bottomBar: id != 'libraries'
                      ? null
                      : SafeArea(
                          minimum: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                          child: _draftFooter(
                            context,
                            tv: true,
                            action: FilledButton.icon(
                              icon: const Icon(Icons.arrow_back_rounded),
                              label: Text(t.family.finished),
                              onPressed: () => Navigator.of(context).maybePop(),
                            ),
                          ),
                        ),
                  slivers: [
                    SliverPadding(
                      padding: tvSettingsInsets(MediaQuery.sizeOf(context).width).copyWith(bottom: 24),
                      sliver: SliverToBoxAdapter(
                        child: Center(
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              maxWidth: preview
                                  ? 1080
                                  : id == 'character'
                                  ? 1000
                                  : 680,
                            ),
                            child: SettingsSurfaceScope(
                              largeTargets: false,
                              focusOutline: true,
                              child: Builder(
                                builder: (context) {
                                  final controls = Column(
                                    crossAxisAlignment: CrossAxisAlignment.stretch,
                                    children: children(context),
                                  );
                                  if (!preview) return controls;
                                  return Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Expanded(flex: 3, child: controls),
                                      const SizedBox(width: 28),
                                      Expanded(
                                        flex: 2,
                                        child: Padding(
                                          padding: EdgeInsets.only(top: id == 'appearance' && _theme ? 84 : 0),
                                          child: _homePreview(),
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
      title,
    );
    if (deleted == true && mounted) Navigator.of(context).pop(true);
  }

  Widget _bedtimePicker(String label, int selected, ValueChanged<int> update) => DropdownButtonFormField<int>(
    key: ValueKey(
      label.startsWith('Learning ')
          ? '$label:$selected'
          : label == t.kids.bedtimeStart
          ? 'kids-bedtime-start'
          : 'kids-bedtime-end',
    ),
    decoration: InputDecoration(labelText: kidsLabel(label)),
    initialValue: selected,
    items: [
      for (var minute = 0; minute < 1440; minute += 30)
        DropdownMenuItem(
          value: minute,
          child: Text(TimeOfDay(hour: minute ~/ 60, minute: minute % 60).format(context)),
        ),
      if (selected % 30 != 0)
        DropdownMenuItem(
          value: selected,
          child: Text(TimeOfDay(hour: selected ~/ 60, minute: selected % 60).format(context)),
        ),
    ],
    onChanged: _saving
        ? null
        : (value) {
            if (value == null) return;
            _updateDraft(() {
              update(value);
              if (label.startsWith('Learning ')) {
                if (_learningStart == _learningEnd) {
                  if (label == 'Learning starts') {
                    _learningEnd = (value + 30) % 1440;
                  } else {
                    _learningStart = (value + 1410) % 1440;
                  }
                }
                return;
              }
              if (_bedtimeStart == _bedtimeEnd) {
                if (label == t.kids.bedtimeStart) {
                  _bedtimeEnd = (value + 30) % 1440;
                } else {
                  _bedtimeStart = (value + 1410) % 1440;
                }
              }
            });
          },
  );
}

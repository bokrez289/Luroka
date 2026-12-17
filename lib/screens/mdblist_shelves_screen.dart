import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../i18n/strings.g.dart';
import '../media/mdblist_shelf.dart';
import '../profiles/active_profile_provider.dart';
import '../providers/catalog_sources_provider.dart';
import '../providers/companion_remote_provider.dart';
import '../providers/home_layout_provider.dart';
import '../providers/trackers_provider.dart';
import '../services/catalog/mdblist_catalog_source.dart';
import '../services/companion_remote/companion_remote_host_controller.dart';
import '../services/companion_remote/remote_qr_address.dart';
import '../services/kids_profile_service.dart';
import '../services/settings_service.dart';
import '../utils/dialogs.dart';
import '../utils/error_dialog.dart';
import '../utils/platform_detector.dart';
import '../widgets/dialog_action_button.dart';
import '../widgets/focusable_list_tile.dart';
import '../widgets/focused_scroll_scaffold.dart';
import '../widgets/secure_transfer_qr.dart';
import 'settings/tracker_settings_screen.dart';

class MdblistShelvesScreen extends StatefulWidget {
  const MdblistShelvesScreen({super.key, this.fromHome = false, this.childId});

  final bool fromHome;
  final String? childId;

  @override
  State<MdblistShelvesScreen> createState() => _MdblistShelvesScreenState();
}

class _MdblistShelvesScreenState extends State<MdblistShelvesScreen> {
  MdblistCatalogSource? _source;
  final _choices = <MdblistShelf>[];
  bool _loading = false;
  bool _loadFailed = false;
  bool _editing = false;
  int _loadGeneration = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final source = context.watch<CatalogSourcesProvider?>()?.mdblistSource;
    if (identical(source, _source)) return;
    _source = source;
    _choices.clear();
    _load();
  }

  Future<void> _load() async {
    final source = _source;
    final generation = ++_loadGeneration;
    // Both endpoints are independent; one can still populate the picker.
    Future<void> read(bool external) async {
      try {
        final choices = await source!.listChoices(external: external);
        if (!mounted || generation != _loadGeneration) return;
        _choices
          ..removeWhere((shelf) => shelf.id.startsWith('external:') == external)
          ..addAll(choices);
      } catch (_) {
        if (mounted && generation == _loadGeneration) _loadFailed = true;
      }
    }

    _loading = source != null;
    _loadFailed = false;
    if (source == null) return;
    await Future.wait([read(false), read(true)]);
    if (mounted && generation == _loadGeneration) setState(() => _loading = false);
  }

  bool _isCurrent(HomeLayoutProvider layout) {
    if (!mounted || KidsProfileService.instance.isActiveKids) return false;
    final profile = context.read<ActiveProfileProvider?>();
    return layout.profileId != null &&
        profile?.isBinding != true &&
        (widget.childId == null || KidsProfileService.instance.parentFor(widget.childId!) == layout.profileId) &&
        (profile == null || profile.activeId == layout.profileId);
  }

  Future<void> _removeChildShelf() async {
    final layout = context.read<HomeLayoutProvider>();
    if (_editing || !_isCurrent(layout)) return;
    setState(() => _editing = true);
    try {
      await KidsProfileService.instance.setMdblistShelf(widget.childId!, layout.profileId!, null, const []);
    } catch (_) {
      if (mounted && _isCurrent(layout)) await showErrorDialog(context, t.homeLayout.saveFailed);
    } finally {
      if (mounted) setState(() => _editing = false);
    }
  }

  Future<String?> _receivePhoneLink(CompanionRemoteProvider remote, bool Function() current) async {
    final temporaryHost = !remote.isHostServerRunning;
    VoidCallback? endPaste;
    try {
      final started = await startCompanionRemoteHost(
        context,
        checkCurrent: () {
          if (!current()) throw StateError('The MDBList shelf owner changed');
        },
      );
      if (!started || !current()) {
        if (mounted && current()) await showErrorDialog(context, t.settings.companionRemoteServerStartFailed);
        return null;
      }
      final invitation = remote.hostServerAddresses
          .map((address) => Uri(scheme: 'luroka', host: 'remote', pathSegments: [address]).toString())
          .where((link) => remoteQrAddress(link) != null)
          .firstOrNull;
      if (!mounted) return null;
      return await showScopedDialog<String>(
        context: context,
        builder: (dialogContext) {
          endPaste ??= remote.requestMdblistPaste((link) {
            if (!current() || !dialogContext.mounted || ModalRoute.isCurrentOf(dialogContext) != true) return;
            if (MdblistCatalogSource.listLink(link) == null) return;
            endPaste?.call();
            Navigator.pop(dialogContext, link);
          });
          final paired = dialogContext.select<CompanionRemoteProvider, bool>(
            (remote) => remote.connectedDevice != null,
          );
          return AlertDialog(
            title: Text(t.mdblistShelves.pasteFromPhone),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (!paired && invitation != null) ...[
                  SecureTransferQr(data: invitation, size: 160),
                  const SizedBox(height: 16),
                ],
                Text(
                  paired
                      ? t.mdblistShelves.pasteOnPhone
                      : invitation == null
                      ? t.mdblistShelves.connectFromPhone
                      : t.mdblistShelves.scanFromPhone,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
            actions: [
              DialogActionButton(
                autofocus: true,
                label: t.common.cancel,
                onPressed: () => Navigator.pop(dialogContext),
              ),
            ],
          );
        },
      );
    } finally {
      endPaste?.call();
      if (temporaryHost &&
          !remote.isDisposed &&
          remote.isHostServerRunning &&
          !(SettingsService.instanceOrNull?.read(SettingsService.enableCompanionRemoteServer) ?? false)) {
        await remote.stopHostServer();
      }
    }
  }

  Future<void> _edit(MdblistShelf? shelf, {CompanionRemoteProvider? phone}) async {
    if (_editing) return;
    final source = _source;
    final layout = context.read<HomeLayoutProvider>();
    if (!_isCurrent(layout)) return;
    final owner = layout.profileId;
    bool current() => _isCurrent(layout) && layout.profileId == owner && identical(source, _source);
    setState(() => _editing = true);
    try {
      if (shelf == null) {
        if (source == null) return;
        final initial = phone == null ? null : await _receivePhoneLink(phone, current);
        if (!mounted || !current() || (phone != null && initial == null)) return;
        final link = await showTextInputDialog(
          context,
          title: t.mdblistShelves.addLink,
          labelText: t.mdblistShelves.addLink,
          hintText: 'https://mdblist.com/lists/name/list',
          initialValue: initial,
          keyboardType: TextInputType.url,
          validator: (value) => MdblistCatalogSource.listLink(value) == null ? t.mdblistShelves.invalidLink : null,
        );
        if (link == null || !current()) return;
        try {
          shelf = await source.resolveListLink(link);
        } catch (_) {
          if (mounted && current()) {
            await showErrorDialog(context, t.mdblistShelves.loadFailed);
          }
          return;
        }
      }
      if (!mounted || !current()) return;
      final selected = shelf;
      final child = widget.childId;
      if (child != null) {
        if (source == null) return;
        final items = await source.fetchKidsShelf(selected, current: current);
        if (current()) {
          await KidsProfileService.instance.setMdblistShelf(child, owner!, selected, items);
        }
        return;
      }
      final saved = layout.layout.mdblistShelves.where((row) => row.id == selected.id).firstOrNull;
      final isWatchlist = selected.id == MdblistShelf.watchlist.id;
      var home = saved?.home ?? (widget.fromHome || isWatchlist);
      var discover = !isWatchlist && (saved?.discover ?? !widget.fromHome);
      final updated = await showScopedDialog<MdblistShelf>(
        context: context,
        builder: (context) => StatefulBuilder(
          builder: (context, update) => AlertDialog(
            title: Text(MdblistCatalogSource.shelfTitle(selected)),
            scrollable: true,
            content: SizedBox(
              width: 340,
              child: Column(
                children: [
                  FocusableCheckboxListTile(
                    autofocus: true,
                    title: Text(t.common.home),
                    value: home,
                    onChanged: (value) => update(() => home = value == true),
                  ),
                  if (!isWatchlist)
                    FocusableCheckboxListTile(
                      title: Text(t.discover.title),
                      subtitle: const Text('MDBList'),
                      value: discover,
                      onChanged: (value) => update(() => discover = value == true),
                    ),
                ],
              ),
            ),
            actions: [
              DialogActionButton(label: t.common.cancel, onPressed: () => Navigator.pop(context)),
              DialogActionButton(
                label: t.common.save,
                isPrimary: true,
                onPressed: () =>
                    Navigator.pop(context, MdblistShelf(selected.id, selected.name, home: home, discover: discover)),
              ),
            ],
          ),
        ),
      );
      if (updated != null && current()) {
        await layout.setMdblistShelf(updated);
      }
    } catch (_) {
      if (mounted && current()) await showErrorDialog(context, t.homeLayout.saveFailed);
    } finally {
      if (mounted) setState(() => _editing = false);
    }
  }

  Future<void> _imdbHelp() async {
    final link = await showScopedDialog<Uri>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(t.mdblistShelves.imdb),
        scrollable: true,
        content: SizedBox(width: 440, child: Text(t.mdblistShelves.imdbHelp)),
        actions: [
          DialogActionButton(label: t.common.cancel, onPressed: () => Navigator.pop(context)),
          DialogActionButton(
            label: t.mdblistShelves.importCsv,
            onPressed: () => Navigator.pop(context, Uri.parse('https://docs.mdblist.com/docs/import_export')),
          ),
          DialogActionButton(
            label: t.mdblistShelves.external,
            onPressed: () => Navigator.pop(context, Uri.parse('https://mdblist.com/mylists/')),
          ),
        ],
      ),
    );
    if (link == null || !mounted) return;
    try {
      if (await launchUrl(link, mode: LaunchMode.externalApplication)) return;
    } catch (_) {}
    if (mounted) await showErrorDialog(context, link.toString());
  }

  @override
  Widget build(BuildContext context) {
    final layout = context.watch<HomeLayoutProvider>();
    if (!_isCurrent(layout)) {
      return FocusedScrollScaffold(title: Text(t.mdblistShelves.title), slivers: const []);
    }
    final trackers = context.watch<TrackersProvider?>();
    final phone = PlatformDetector.isTV() ? context.read<CompanionRemoteProvider?>() : null;
    final forChild = widget.childId != null;
    final saved = forChild ? KidsProfileService.instance.mdblistFor(widget.childId!)?.shelf : null;
    final pins = forChild ? {?saved?.id: ?saved} : {for (final shelf in layout.layout.mdblistShelves) shelf.id: shelf};
    final choices = {
      if (!forChild && _source != null) MdblistShelf.watchlist.id: MdblistShelf.watchlist,
      ...pins,
      for (final shelf in _choices) shelf.id: shelf,
    };
    final sorted = choices.values.toList()..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    return FocusedScrollScaffold(
      title: Text(forChild ? t.kids.parentList : t.mdblistShelves.title),
      slivers: [
        SliverToBoxAdapter(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: Column(
                children: [
                  if (forChild) ...[
                    ListTile(title: Text(t.kids.parentListHint)),
                    if (saved != null)
                      FocusableListTile(
                        leading: const Icon(Icons.remove_circle_outline),
                        title: Text(t.common.clear),
                        subtitle: Text(saved.name),
                        onTap: _editing ? null : _removeChildShelf,
                      ),
                  ],
                  if (_loading || (forChild && _editing)) const LinearProgressIndicator(),
                  if (_source == null && trackers != null && !trackers.isMdblistConnected)
                    FocusableListTile(
                      leading: const Icon(Icons.link),
                      title: Text(t.services.mdblistDescription),
                      onTap: () => startMdblistConnection(context),
                    ),
                  if (_source != null)
                    FocusableListTile(
                      leading: const Icon(Icons.add_link),
                      title: Text(t.mdblistShelves.addLink),
                      onTap: _editing ? null : () => _edit(null),
                    ),
                  if (_source != null && phone != null)
                    FocusableListTile(
                      leading: const Icon(Icons.phone_android),
                      title: Text(t.mdblistShelves.pasteFromPhone),
                      onTap: _editing ? null : () => _edit(null, phone: phone),
                    ),
                  FocusableListTile(
                    leading: const Icon(Icons.playlist_add),
                    title: Text(t.mdblistShelves.imdb),
                    onTap: _imdbHelp,
                  ),
                  if (_source != null)
                    FocusableListTile(
                      leading: const Icon(Icons.refresh),
                      title: Text(_loadFailed ? t.mdblistShelves.loadFailed : t.common.refresh),
                      trailing: _loadFailed ? Text(t.common.retry) : null,
                      onTap: _loading ? null : () => setState(() => _load()),
                    ),
                  if (sorted.isNotEmpty) const Divider(height: 24),
                ],
              ),
            ),
          ),
        ),
        SliverList.builder(
          itemCount: sorted.length,
          itemBuilder: (context, index) {
            final shelf = sorted[index];
            final pin = pins[shelf.id];
            final subtitle = [
              if (shelf.id.startsWith('external:')) t.mdblistShelves.external,
              if (pin?.home == true) t.common.home,
              if (pin?.discover == true || (!forChild && shelf.id == MdblistShelf.watchlist.id)) t.discover.title,
            ].join(' · ');
            return Center(
              key: ValueKey(shelf.id),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: FocusableListTile(
                  leading: Icon(pin == null ? Icons.list_alt : Icons.push_pin_outlined),
                  title: Text(MdblistCatalogSource.shelfTitle(shelf)),
                  subtitle: subtitle.isEmpty ? null : Text(subtitle),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: _editing ? null : () => _edit(shelf),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

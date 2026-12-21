import 'dart:io';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../i18n/strings.g.dart';
import '../../media/media_backend.dart';
import '../../services/android_update_service.dart';
import '../../services/settings_service.dart' hide ThemeMode;
import '../../services/update_service.dart';
import '../../utils/app_identity.dart';
import '../../utils/error_dialog.dart';
import '../../utils/platform_detector.dart';
import '../../utils/update_dialog.dart';
import '../../widgets/backend_badge.dart';
import '../../widgets/dialog_action_button.dart';
import '../../widgets/luroka_mark.dart';
import '../../widgets/setting_tile.dart';
import '../../widgets/settings_page.dart';
import '../../widgets/settings_section.dart';
import 'licenses_screen.dart';
import 'privacy_policy_screen.dart';

/// About is immediately usable even if a platform metadata plugin is absent.
/// Device discovery must never gate product information or update controls.
class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key, this.firstFocus, this.extraChildren = const []});
  final FocusNode? firstFocus;
  final List<Widget> extraChildren;
  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  PackageInfo? _packageInfo;
  String get _version => _packageInfo?.version ?? '—';
  bool _storeManaged = Platform.isAndroid;
  bool _checking = false;
  String? _status;
  Map<String, dynamic>? _update = UpdateService.lastKnownUpdate;
  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final info = await PackageInfo.fromPlatform().timeout(const Duration(seconds: 5));
      if (mounted) setState(() => _packageInfo = info);
    } catch (_) {
      /* Product information remains available. */
    }
    final storeManaged = Platform.isAndroid && await AndroidUpdateService.isStoreManagedInstall();
    if (mounted) setState(() => _storeManaged = storeManaged);
  }

  Future<void> _check() async {
    if (_checking) return;
    setState(() => _checking = true);
    try {
      if (_storeManaged) return;
      if (UpdateService.useNativeUpdater) {
        await UpdateService.checkForUpdatesNative(inBackground: false);
        return;
      }
      final update = await UpdateService.checkForUpdates();
      if (!mounted) return;
      setState(() => _update = update);
      if (update != null) {
        await _showUpdate(update);
      } else {
        setState(() => _status = t.update.latestVersion);
      }
    } catch (_) {
      if (mounted) await showErrorDialog(context, t.update.checkFailed);
    } finally {
      if (mounted) setState(() => _checking = false);
    }
  }

  Future<void> _showUpdate(Map<String, dynamic> update) =>
      showUpdateAvailableDialog(context, update, title: t.update.available, dismissLabel: t.common.later);

  Future<void> _openLink(String url) async {
    var opened = false;
    try {
      opened = await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } catch (_) {
      // Some TV devices do not have a browser installed.
    }
    if (!opened && mounted) {
      await showErrorDialog(context, '${t.about.linkOpenFailed}\n$url');
    }
  }

  Future<void> _showVersionDetails() {
    final info = _packageInfo;
    return showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(t.about.versionDetails),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              info == null
                  ? t.about.versionUnavailable
                  : info.buildNumber.isEmpty
                  ? t.about.versionLabel(version: info.version)
                  : t.about.versionDetailsTitle(version: info.version, build: info.buildNumber),
            ),
            if (info != null && info.packageName.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(t.about.packageLine(package: info.packageName)),
            ],
          ],
        ),
        actions: [DialogActionButton(autofocus: true, onPressed: () => Navigator.pop(context), label: t.common.close)],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final tv = PlatformDetector.isTV();
    if (tv) {
      final info = _packageInfo;
      final version = info == null || info.buildNumber.isEmpty
          ? t.about.versionLabel(version: _version)
          : t.about.versionLabel(version: '${info.version} (${info.buildNumber})');
      final identity = Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const LurokaMark(size: 48),
            const SizedBox(height: 14),
            Text(AppIdentity.name, style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            Text(
              version,
              key: const ValueKey('luroka-version'),
              style: TextStyle(color: colors.primary),
            ),
            const SizedBox(height: 14),
            Text(t.settingsRedesign.aboutDescription, style: theme.textTheme.bodyMedium?.copyWith(height: 1.45)),
          ],
        ),
      );
      final sections = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SettingsGroup(
            title: t.about.appSection,
            children: [
              SettingNavigationTile(
                focusNode: widget.firstFocus,
                icon: Icons.info_outline_rounded,
                title: t.about.versionDetails,
                onTap: _showVersionDetails,
              ),
              ..._updateTiles(),
              ...widget.extraChildren,
            ],
          ),
          SettingsGroup(title: t.about.legalSection, children: _legalTiles()),
        ],
      );
      return SettingsPage(
        title: Text(t.about.title),
        children: [
          LayoutBuilder(
            builder: (_, bounds) {
              final panel = SettingsGroup(children: [identity]);
              return bounds.maxWidth >= MediaQuery.textScalerOf(context).scale(680)
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 2, child: panel),
                        const SizedBox(width: 24),
                        Expanded(flex: 3, child: sections),
                      ],
                    )
                  : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [panel, sections]);
            },
          ),
        ],
      );
    }
    return SettingsPage(
      title: Text(t.about.title),
      children: [
        Focus(
          focusNode: widget.firstFocus,
          canRequestFocus: widget.firstFocus != null,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const LurokaMark(size: 48),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppIdentity.name,
                            style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            t.settingsRedesign.aboutTagline,
                            style: theme.textTheme.titleMedium?.copyWith(color: colors.primary),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  '${t.about.versionDetails}: $_version',
                  key: const ValueKey('luroka-version'),
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 12),
                Text(t.settingsRedesign.aboutDescription, style: theme.textTheme.bodyLarge?.copyWith(height: 1.5)),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 12,
                  runSpacing: 10,
                  children: [
                    for (final backend in [MediaBackend.plex, MediaBackend.jellyfin, MediaBackend.emby])
                      Chip(
                        avatar: BackendBadge(backend: backend, size: 20),
                        label: Text(
                          backend.name == 'plex'
                              ? 'Plex'
                              : backend.name == 'jellyfin'
                              ? 'Jellyfin'
                              : 'Emby',
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  t.settingsRedesign.aboutFeatures,
                  style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant, height: 1.5),
                ),
              ],
            ),
          ),
        ),
        if (!_storeManaged && (UpdateService.isUpdateCheckAvailable || _update != null))
          SettingsGroup(title: t.about.appSection, children: _updateTiles()),
        SettingsGroup(children: [..._legalTiles(), ...widget.extraChildren]),
        const SizedBox(height: 28),
      ],
    );
  }

  List<Widget> _updateTiles() => [
    if (UpdateService.isUpdateCheckAvailable && !_storeManaged)
      SettingNavigationTile(
        icon: Icons.system_update_rounded,
        title: _checking ? t.common.loading : t.settings.checkForUpdates,
        subtitle: _update == null
            ? _status ?? _version
            : t.update.versionAvailable(version: _update!['latestVersion'].toString()),
        onTap: _check,
      ),
    if (_update != null && !_storeManaged)
      SettingNavigationTile(
        icon: Icons.download_rounded,
        title: t.update.viewRelease,
        onTap: () => _showUpdate(_update!),
      ),
    if (UpdateService.isUpdateCheckAvailable && !_storeManaged)
      SettingSwitchTile(
        pref: SettingsService.autoCheckUpdatesOnStartup,
        icon: Icons.notifications_active_outlined,
        title: t.settings.autoCheckUpdatesOnStartup,
        subtitle: t.settings.autoCheckUpdatesOnStartupDescription,
      ),
  ];

  Widget _sourcePage(BuildContext context) {
    final info = _packageInfo;
    final build = info == null ? 'this build' : '${info.version} (${info.buildNumber})';
    // Supply only a published, verified corresponding-source revision at release time.
    const revision = String.fromEnvironment('LUROKA_SOURCE_COMMIT');
    final pinned = RegExp(r'^[0-9a-f]{40}$').hasMatch(revision);
    Widget link(String title, String url, {String? subtitle}) => SettingNavigationTile(
      icon: Icons.open_in_new,
      title: title,
      subtitle: subtitle ?? url,
      onTap: () {
        if (!PlatformDetector.isTV()) {
          _openLink(url);
          return;
        }
        showDialog<void>(
          context: context,
          builder: (dialog) => AlertDialog(
            title: Text(title),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox.square(
                    dimension: 180,
                    child: QrImageView(data: url, backgroundColor: Colors.white),
                  ),
                  const SizedBox(height: 12),
                  Text(url),
                ],
              ),
            ),
            actions: [DialogActionButton(autofocus: true, onPressed: () => Navigator.pop(dialog), label: t.common.back)],
          ),
        );
      },
    );

    return SettingsPage(
      title: const Text('Source Code & Licensing'),
      children: [
        const Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            'Luroka is based on Plezy, originally developed by Edvard Wikhall (edde746) and contributors. '
            'Luroka contributors have made modifications and added features.\n\n'
            'Licensed under the GNU General Public License v3.',
          ),
        ),
        SettingsGroup(
          children: [
            SettingNavigationTile(
              icon: Icons.info_outline,
              title: 'Upstream attribution',
              subtitle: pinned ? 'Luroka $build · $revision' : 'Luroka $build · Development build',
              destinationBuilder: (_) => SettingsPage(
                title: const Text('Upstream attribution'),
                children: [
                  const Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      'Plezy © 2024–2026 edde746 and contributors.\\n'
                      'Original developer: Edvard Wikhall.\\n\\n'
                      'Luroka © 2026 Luroka contributors. Modifications include Home layouts, '
                      'Kids experiences and title presentation. Both projects use GNU GPL v3.',
                    ),
                  ),
                  link('View original Plezy project', AppIdentity.upstreamUrl),
                ],
              ),
            ),
            link('View source code', AppIdentity.sourceUrl),
            link('View original Plezy project', AppIdentity.upstreamUrl),
            SettingNavigationTile(
              icon: Icons.description_outlined,
              title: 'View GPLv3 licence',
              subtitle: 'Available offline',
              destinationBuilder: (_) => const PrivacyPolicyScreen.license(),
            ),
            SettingNavigationTile(
              icon: Icons.description_outlined,
              title: 'View third-party licences',
              destinationBuilder: (_) => const LicensesScreen(),
            ),
            link(
              pinned ? 'View release-specific source code' : 'Browse release sources',
              pinned ? '${AppIdentity.sourceUrl}/tree/$revision' : '${AppIdentity.sourceUrl}/releases',
              subtitle: pinned ? 'Luroka $build' : 'No verified source link for $build. Opens the releases list.',
            ),
          ],
        ),
      ],
    );
  }

  List<Widget> _legalTiles() => [
    SettingNavigationTile(
      icon: Icons.code,
      title: 'Source Code & Licensing',
      subtitle: 'Luroka, Plezy and GPLv3',
      destinationBuilder: _sourcePage,
    ),
    SettingNavigationTile(
      key: const ValueKey('about-privacy-policy'),
      icon: Icons.privacy_tip_outlined,
      title: t.about.privacyPolicy,
      subtitle: t.about.privacyPolicyDescription,
      onTap: PlatformDetector.isTV() ? null : () => _openLink(AppIdentity.privacyUrl),
      destinationBuilder: PlatformDetector.isTV() ? (_) => const PrivacyPolicyScreen() : null,
    ),
    SettingNavigationTile(
      icon: Icons.description_outlined,
      title: t.about.openSourceLicenses,
      subtitle: t.about.attributionDescription,
      destinationBuilder: (_) => const LicensesScreen(),
    ),
  ];
}

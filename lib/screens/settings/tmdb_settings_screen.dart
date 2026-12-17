import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../focus/focusable_button.dart';
import '../../focus/focusable_text_field.dart';
import '../../i18n/strings.g.dart';
import '../../providers/catalog_sources_provider.dart';
import '../../models/catalog/catalog_item.dart';
import '../../profiles/active_profile_provider.dart';
import '../../services/kids_profile_service.dart';
import '../../services/secure_server_pairing_client.dart';
import '../../utils/platform_detector.dart';
import '../../widgets/dialog_action_button.dart';
import '../../widgets/focused_scroll_scaffold.dart';
import 'integration_presentation.dart';
import 'tv_server_pairing_dialog.dart';

class TmdbSettingsScreen extends StatefulWidget {
  const TmdbSettingsScreen({super.key});
  @override
  State<TmdbSettingsScreen> createState() => _TmdbSettingsScreenState();
}

class _TmdbSettingsScreenState extends State<TmdbSettingsScreen> {
  final _controller = TextEditingController();
  final _fieldFocus = FocusNode(debugLabel: 'TmdbCredential');
  final _connectFocus = FocusNode(debugLabel: 'TmdbConnect');
  final _textInput = TvTextInputController();
  bool _busy = false;
  bool _manualEntry = false;
  String? _error;
  bool Function()? _pairedInputIsCurrent;

  Future<void> _usePhone() async {
    if (_busy) return;
    _textInput.closeTextInput();
    final profiles = context.read<ActiveProfileProvider?>();
    if (profiles?.activeId == null || profiles!.isBinding) return;
    final identity = profiles.identityMutationGeneration;
    bool current() =>
        mounted &&
        profiles.identityMutationGeneration == identity &&
        !profiles.isBinding &&
        !KidsProfileService.instance.isActiveKids;
    final input = await showTvIntegrationPairing(context, IntegrationPairingKind.tmdb);
    if (input == null || !current()) return;
    _pairedInputIsCurrent = current;
    _controller.text = input.secret;
    setState(() {
      _manualEntry = true;
      _error = null;
    });
    _focusAfterBuild(_connectFocus);
  }

  void _focusAfterBuild(FocusNode focus) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && ModalRoute.isCurrentOf(context) != false && focus.context != null) focus.requestFocus();
    });
  }

  Future<void> _connect() async {
    final credential = _controller.text.trim();
    if (_busy || credential.isEmpty || KidsProfileService.instance.isActiveKids) return;
    if (_pairedInputIsCurrent?.call() == false) {
      _controller.clear();
      _pairedInputIsCurrent = null;
      setState(() => _error = t.auth.pairingProfileChanged);
      return;
    }
    _textInput.closeTextInput();
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await context.read<CatalogSourcesProvider>().connectTmdb(credential);
      if (mounted) {
        _controller.clear();
        _pairedInputIsCurrent = null;
        setState(() {
          _busy = false;
          _manualEntry = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = t.lurokaDiscovery.invalidKey;
        });
      }
    }
  }

  @override
  void dispose() {
    _fieldFocus.dispose();
    _connectFocus.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CatalogSourcesProvider>();
    final connected = provider.tmdbSource != null;
    final custom = provider.tmdbHasCustomCredential;
    final tv = PlatformDetector.isTV();
    final tablet = PlatformDetector.isMobile(context) && PlatformDetector.isTablet(context);
    final inset = tv ? 40.0 : tablet ? 32.0 : 24.0;
    final profiles = tv ? context.watch<ActiveProfileProvider?>() : null;
    final phoneSetup =
        tv &&
        serverPairingEnabled &&
        profiles?.activeId != null &&
        profiles?.isBinding == false &&
        !KidsProfileService.instance.isActiveKids;
    final theme = Theme.of(context);
    return FocusedScrollScaffold(
      title: Text(t.lurokaDiscovery.tmdbSettings),
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(inset, tablet ? 28 : 20, inset, 24),
            child: Align(
              alignment: tablet ? Alignment.topCenter : AlignmentDirectional.centerStart,
              child: ConstrainedBox(
                constraints: tablet ? const BoxConstraints.tightFor(width: 680) : const BoxConstraints(maxWidth: 620),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    IntegrationHeader(
                      source: CatalogSourceId.tmdb,
                      title: t.lurokaDiscovery.tmdbSettings,
                      description: t.lurokaDiscovery.setupIntro,
                      status: connected && custom ? t.lurokaDiscovery.connected : null,
                    ),
                    const SizedBox(height: 20),
                    if (connected && custom)
                      FocusableButton(
                        onPressed: provider.disconnectTmdb,
                        child: OutlinedButton(
                          onPressed: provider.disconnectTmdb,
                          child: Text(t.lurokaDiscovery.disconnect),
                        ),
                      )
                    else ...[
                      if (connected) ...[
                        Text(t.lurokaDiscovery.builtInKeyNote, style: theme.textTheme.bodyMedium),
                        const SizedBox(height: 16),
                      ],
                      if (phoneSetup) ...[
                        DialogActionButton(
                          isPrimary: true,
                          useBackgroundFocus: false,
                          icon: const Icon(Icons.qr_code),
                          label: t.auth.setUpWithPhone,
                          onPressed: _busy ? null : _usePhone,
                        ),
                        const SizedBox(height: 8),
                        Semantics(
                          expanded: _manualEntry,
                          child: DialogActionButton(
                            icon: Icon(_manualEntry ? Icons.expand_less : Icons.expand_more),
                            label: t.lurokaDiscovery.enterKeyManually,
                            onPressed: _busy
                                ? null
                                : () {
                                    if (_manualEntry) _textInput.closeTextInput();
                                    setState(() => _manualEntry = !_manualEntry);
                                    if (_manualEntry) _focusAfterBuild(_fieldFocus);
                                  },
                          ),
                        ),
                      ],
                      if (!phoneSetup || _manualEntry) ...[
                        if (phoneSetup) const SizedBox(height: 12),
                        Text(t.lurokaDiscovery.keyHelp, style: theme.textTheme.bodyMedium),
                        const SizedBox(height: 12),
                        ValueListenableBuilder<TextEditingValue>(
                          valueListenable: _controller,
                          builder: (context, value, _) {
                            final canConnect = !_busy && value.text.trim().isNotEmpty;
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ConstrainedBox(
                                  constraints: const BoxConstraints(maxWidth: 480),
                                  child: FocusableTextField(
                                    focusNode: _fieldFocus,
                                    tvTextInputController: _textInput,
                                    tvTextInputAutoOpenBehavior: TvTextInputAutoOpenBehavior.never,
                                    onNavigateDown: canConnect ? _connectFocus.requestFocus : null,
                                    controller: _controller,
                                    obscureText: true,
                                    autocorrect: false,
                                    enableSuggestions: false,
                                    decoration: InputDecoration(
                                      labelText: t.lurokaDiscovery.apiKey,
                                      border: const OutlineInputBorder(),
                                    ),
                                    onSubmitted: (value) {
                                      if (!_busy && value.trim().isNotEmpty) _connectFocus.requestFocus();
                                    },
                                  ),
                                ),
                                const SizedBox(height: 12),
                                if (_error case final error?)
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 8),
                                    child: Semantics(
                                      liveRegion: true,
                                      child: Text(error, style: TextStyle(color: theme.colorScheme.error)),
                                    ),
                                  ),
                                FocusableButton(
                                  focusNode: _connectFocus,
                                  onNavigateUp: _fieldFocus.requestFocus,
                                  onPressed: canConnect ? _connect : null,
                                  child: FilledButton(
                                    onPressed: canConnect ? _connect : null,
                                    child: Text(_busy ? t.lurokaDiscovery.connecting : t.lurokaDiscovery.connect),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ],
                    ],
                    const SizedBox(height: 24),
                    const Divider(),
                    const SizedBox(height: 12),
                    Text(t.lurokaDiscovery.attribution, style: theme.textTheme.bodySmall),
                    const SizedBox(height: 12),
                    Text(t.lurokaDiscovery.awardsNote, style: theme.textTheme.bodySmall),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

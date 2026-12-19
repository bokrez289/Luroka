import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart' show PointerScrollEvent;
import '../i18n/strings.g.dart';
import 'package:provider/provider.dart';
import '../providers/discover_provider.dart';
import '../providers/catalog_sources_provider.dart';
import '../providers/home_layout_provider.dart';
import '../providers/hidden_libraries_provider.dart';
import '../profiles/active_profile_provider.dart';
import '../providers/libraries_provider.dart';
import '../providers/home_favorites_snapshot.dart';
import '../providers/home_taste_provider.dart';
import '../providers/studios_provider.dart';
import '../providers/trending_spotlight_provider.dart';
import '../providers/multi_server_provider.dart';
import '../focus/focusable_button.dart';
import '../focus/dpad_navigator.dart';
import '../focus/key_event_utils.dart';

Future<void> showExpandedSettingsPreview(
  BuildContext context,
  Widget preview, {
  Widget Function(double height)? viewportPreview,
  bool interactive = false,
}) async {
  final opener = FocusManager.instance.primaryFocus;
  // Dialog routes are siblings of the page. Retain its profile-owned providers
  // instead of silently falling back to empty/sample content in the larger view.
  final providers = settingsPreviewProviders(context);
  await showDialog<void>(
    context: context,
    useRootNavigator: false,
    builder: (dialog) => _ExpandedPreview(
      fillViewport: viewportPreview != null,
      interactive: interactive,
      content: (height) => MultiProvider(providers: providers, child: viewportPreview?.call(height) ?? preview),
    ),
  );
  if (opener?.context != null && opener!.canRequestFocus) opener.requestFocus();
}

List<ChangeNotifierProvider> settingsPreviewProviders(BuildContext context) => [
  ChangeNotifierProvider<ActiveProfileProvider?>.value(value: context.read<ActiveProfileProvider?>()),
  ChangeNotifierProvider<HomeFavoritesSnapshot?>.value(value: context.read<HomeFavoritesSnapshot?>()),
  ChangeNotifierProvider<HomeTasteProvider?>.value(value: context.read<HomeTasteProvider?>()),
  ChangeNotifierProvider<DiscoverProvider?>.value(value: context.read<DiscoverProvider?>()),
  ChangeNotifierProvider<CatalogSourcesProvider?>.value(value: context.read<CatalogSourcesProvider?>()),
  ChangeNotifierProvider<HomeLayoutProvider?>.value(value: context.read<HomeLayoutProvider?>()),
  ChangeNotifierProvider<HiddenLibrariesProvider?>.value(value: context.read<HiddenLibrariesProvider?>()),
  ChangeNotifierProvider<LibrariesProvider?>.value(value: context.read<LibrariesProvider?>()),
  ChangeNotifierProvider<StudiosProvider?>.value(value: context.read<StudiosProvider?>()),
  ChangeNotifierProvider<TrendingSpotlightProvider?>.value(value: context.read<TrendingSpotlightProvider?>()),
  ChangeNotifierProvider<MultiServerProvider?>.value(value: context.read<MultiServerProvider?>()),
];

class _ExpandedPreview extends StatefulWidget {
  const _ExpandedPreview({required this.content, required this.fillViewport, required this.interactive});
  final Widget Function(double height) content;
  final bool fillViewport;
  final bool interactive;
  @override
  State<_ExpandedPreview> createState() => _ExpandedPreviewState();
}

class _ExpandedPreviewState extends State<_ExpandedPreview> {
  final _scroll = ScrollController();
  final _homeScroll = ScrollController();
  @override
  void dispose() {
    _homeScroll.dispose();
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Focus(
    canRequestFocus: false,
    onKeyEvent: (_, event) {
      final back = handleBackKeyAction(event, () => Navigator.pop(context));
      if (back != KeyEventResult.ignored) return back;
      if (widget.interactive || !event.isActionable) return KeyEventResult.ignored;
      final controller = _homeScroll.hasClients ? _homeScroll : _scroll;
      if ((event.logicalKey.isDownKey || event.logicalKey.isUpKey) && controller.hasClients) {
        final position = controller.position;
        controller.jumpTo(
          (controller.offset + (event.logicalKey.isDownKey ? 200 : -200)).clamp(
            position.minScrollExtent,
            position.maxScrollExtent,
          ),
        );
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    },
    child: Dialog.fullscreen(
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Text(t.tvSettingsV2.previewLive),
          actions: [
            FocusableButton(
              autofocus: !widget.interactive,
              onPressed: () => Navigator.pop(context),
              child: TextButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close),
                label: Text(t.common.close),
              ),
            ),
          ],
        ),
        body: SafeArea(
          child: PrimaryScrollController(
            controller: _homeScroll,
            child: LayoutBuilder(
              builder: (context, bounds) {
                if (widget.interactive) return widget.content(bounds.maxHeight);
                final content = ExcludeFocus(child: IgnorePointer(child: widget.content(bounds.maxHeight)));
                return Listener(
                  onPointerSignal: (event) {
                    if (event is PointerScrollEvent && _homeScroll.hasClients) {
                      _homeScroll.position.pointerScroll(event.scrollDelta.dy);
                    }
                  },
                  child: SingleChildScrollView(
                    controller: _scroll,
                    primary: false,
                    padding: widget.fillViewport ? EdgeInsets.zero : const EdgeInsets.all(16),
                    child: widget.fillViewport
                        ? SizedBox(width: bounds.maxWidth, child: content)
                        : Center(
                            child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 1100), child: content),
                          ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    ),
  );
}

import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../focus/dpad_navigator.dart';
import '../focus/focusable_button.dart';
import '../focus/focusable_wrapper.dart';
import '../focus/key_event_utils.dart';
import '../i18n/strings.g.dart';
import '../media/home_layout.dart';
import '../media/ids.dart';
import '../media/media_kind.dart';
import '../media/media_library.dart';
import '../utils/content_utils.dart';
import '../utils/provider_extensions.dart';
import 'library_cover_artwork.dart';
import 'tv_library_poster_gallery.dart';

const tvLibraryLayoutSettingId = 'tvLibraryLayout';

String tvLibraryLayoutLabel(TvLibraryLayout layout) => switch (layout) {
  TvLibraryLayout.quickMenu => t.libraries.tvQuickMenu,
  TvLibraryLayout.cinemaShelf => t.libraries.tvCinemaShelf,
  TvLibraryLayout.posterGallery => t.libraries.tvPosterGallery,
};

class TvLibraryDropdown extends StatelessWidget {
  const TvLibraryDropdown({
    super.key,
    required this.anchor,
    required this.libraries,
    required this.selectedKey,
    required this.loading,
    required this.emptyMessage,
    required this.onSelected,
    required this.onClose,
    this.layout = TvLibraryLayout.quickMenu,
    this.autofocus = true,
  });

  final Rect anchor;
  final List<MediaLibrary> libraries;
  final String? selectedKey;
  final bool loading;
  final String emptyMessage;
  final ValueChanged<String> onSelected;
  final VoidCallback onClose;
  final TvLibraryLayout layout;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    if (layout == TvLibraryLayout.posterGallery) {
      return TvLibraryPosterGallery(
        anchor: anchor,
        libraries: libraries,
        selectedKey: selectedKey,
        loading: loading,
        emptyMessage: emptyMessage,
        onSelected: onSelected,
        onClose: onClose,
        autofocus: autofocus,
      );
    }
    return SafeArea(
      child: LayoutBuilder(
        builder: (context, bounds) {
          final safe = MediaQuery.viewPaddingOf(context);
          final cinema = layout == TvLibraryLayout.cinemaShelf;
          final width = cinema ? bounds.maxWidth : math.min(540.0, math.max(0.0, bounds.maxWidth - 32));
          final top = (anchor.bottom - safe.top + 10).clamp(0.0, math.max(0.0, bounds.maxHeight - 160)).toDouble();
          final left = cinema
              ? 0.0
              : (anchor.center.dx - safe.left - width * .16).clamp(16.0, bounds.maxWidth - width - 16);
          final maxHeight = bounds.maxHeight - top - (cinema ? 0 : 16);
          return Stack(
            children: [
              if (!cinema && top >= 8)
                Positioned(
                  left: (anchor.center.dx - safe.left - 7).clamp(left + 12, left + width - 26),
                  top: top - 7,
                  child: Transform.rotate(
                    angle: math.pi / 4,
                    child: ColoredBox(
                      color: Theme.of(context).colorScheme.surfaceContainerLow,
                      child: const SizedBox.square(dimension: 14),
                    ),
                  ),
                ),
              Positioned(
                left: left,
                top: top,
                width: width,
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxHeight: maxHeight),
                  child: TvLibraryPicker(
                    key: const ValueKey('tv_library_dropdown'),
                    libraries: libraries,
                    selectedKey: selectedKey,
                    loading: loading,
                    emptyMessage: emptyMessage,
                    layout: layout,
                    autofocus: autofocus,
                    onSelected: onSelected,
                    onClose: onClose,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Shared by the real picker and the interactive settings preview.
class TvLibraryPicker extends StatefulWidget {
  const TvLibraryPicker({
    super.key,
    required this.libraries,
    required this.selectedKey,
    required this.layout,
    required this.onSelected,
    required this.onClose,
    required this.emptyMessage,
    this.loading = false,
    this.autofocus = false,
  });

  final List<MediaLibrary> libraries;
  final String? selectedKey;
  final TvLibraryLayout layout;
  final ValueChanged<String> onSelected;
  final VoidCallback onClose;
  final String emptyMessage;
  final bool loading;
  final bool autofocus;

  @override
  State<TvLibraryPicker> createState() => _TvLibraryPickerState();
}

class _TvLibraryPickerState extends State<TvLibraryPicker> {
  final _nodes = <String, FocusNode>{};
  final _serverNodes = <String?, FocusNode>{};
  final _rail = ScrollController();
  final _close = FocusNode(debugLabel: 'tv_library_close');
  String? _server;
  String? _highlighted;
  bool _requestedFocus = false;

  FocusNode _node(String key) => _nodes.putIfAbsent(key, () => FocusNode(debugLabel: 'tv_library_$key'));
  FocusNode _serverNode(String? key) =>
      _serverNodes.putIfAbsent(key, () => FocusNode(debugLabel: 'tv_library_server_$key'));

  void _focus(MediaLibrary library, {int? index, double? extent}) {
    final node = _node(library.globalKey);
    if (node.context == null && index != null && extent != null && _rail.hasClients) {
      _rail.jumpTo((index * extent).clamp(0, _rail.position.maxScrollExtent).toDouble());
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && node.context != null) _focus(library);
      });
      return;
    }
    node.requestFocus();
    if (node.context case final context?) {
      Scrollable.ensureVisible(context, alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd);
      Scrollable.ensureVisible(context, alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtStart);
    }
  }

  @override
  void dispose() {
    _rail.dispose();
    for (final node in [..._nodes.values, ..._serverNodes.values, _close]) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final cinema = widget.layout == TvLibraryLayout.cinemaShelf;
    final servers = <String, String>{
      for (final library in widget.libraries)
        if (library.serverId != null) library.serverId!: library.serverName ?? library.serverId!,
    };
    final server = servers.containsKey(_server) ? _server : null;
    final visible = widget.libraries.where((library) => server == null || server == library.serverId).toList();
    final selected = visible.where((library) => library.globalKey == widget.selectedKey).firstOrNull;
    final highlighted =
        visible.where((library) => library.globalKey == _highlighted).firstOrNull ?? selected ?? visible.firstOrNull;
    if (widget.autofocus &&
        !_requestedFocus &&
        (!cinema || highlighted == null) &&
        (visible.isNotEmpty || !widget.loading)) {
      _requestedFocus = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        highlighted == null ? _close.requestFocus() : _focus(highlighted);
      });
    }
    final filters = servers.length < 2
        ? null
        : SizedBox(
            height: 40,
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              child: Row(
                spacing: 8,
                children: [
                  for (final key in <String?>[null, ...servers.keys])
                    FocusableButton(
                      focusNode: _serverNode(key),
                      onNavigateDown: highlighted == null || cinema ? null : () => _focus(highlighted),
                      onPressed: () => setState(() {
                        _server = key;
                        _highlighted = null;
                      }),
                      child: ChoiceChip(
                        label: Text(key == null ? t.studios.all : servers[key]!),
                        selected: server == key,
                        onSelected: (_) => setState(() {
                          _server = key;
                          _highlighted = null;
                        }),
                      ),
                    ),
                ],
              ),
            ),
          );
    final header = Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(20, 6, 8, 4),
      child: Row(
        children: [
          Expanded(
            child: Text(
              cinema ? t.navigation.libraries : t.libraries.selectLibrary,
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          IconButton(
            focusNode: _close,
            onPressed: widget.onClose,
            tooltip: t.common.close,
            icon: const Icon(Icons.close_rounded),
          ),
        ],
      ),
    );
    final footer = Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(20, 6, 20, 10),
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 14,
        runSpacing: 4,
        children: [if (visible.isNotEmpty) _hint('OK', t.libraries.tvOpenLibrary), _hint('↶', t.common.close)],
      ),
    );
    return Focus(
      canRequestFocus: false,
      onKeyEvent: (_, event) =>
          event.logicalKey.isBackKey ? handleBackKeyAction(event, widget.onClose) : KeyEventResult.ignored,
      child: Material(
        color: colors.surfaceContainerLow,
        elevation: cinema ? 0 : 12,
        shape: cinema
            ? null
            : RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(13),
                side: BorderSide(color: colors.outlineVariant),
              ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          mainAxisSize: cinema ? MainAxisSize.max : MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            header,
            ?filters,
            const Divider(height: 1),
            if (highlighted == null)
              Flexible(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: widget.loading ? const Center(child: CircularProgressIndicator()) : Text(widget.emptyMessage),
                ),
              )
            else if (cinema)
              Expanded(child: _cinema(visible, highlighted, servers, server))
            else
              Flexible(child: _quickMenu(visible, servers, server)),
            const Divider(height: 1),
            footer,
          ],
        ),
      ),
    );
  }

  Widget _hint(String key, String label) => Text.rich(
    TextSpan(
      children: [
        TextSpan(
          text: key,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        TextSpan(text: '  $label'),
      ],
    ),
    style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
  );

  Widget _quickMenu(List<MediaLibrary> libraries, Map<String, String> servers, String? server) {
    final groups = [
      (t.studios.movies, libraries.where((item) => item.kind == MediaKind.movie).toList()),
      (t.studios.shows, libraries.where((item) => item.kind == MediaKind.show).toList()),
      (
        t.explore.sourceMaterial.otherMedia,
        libraries.where((item) => item.kind != MediaKind.movie && item.kind != MediaKind.show).toList(),
      ),
    ].where((group) => group.$2.isNotEmpty).toList();
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final columns = constraints.maxWidth >= 326 && groups.length > 1;
          Widget group(int index) {
            final (title, items) = groups[index];
            final opposite = columns && index < 2 ? groups[1 - index].$2 : const <MediaLibrary>[];
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(9, 3, 9, 5),
                  child: Text(title, style: Theme.of(context).textTheme.labelMedium),
                ),
                for (final (row, library) in items.indexed)
                  _libraryAction(
                    library,
                    servers: servers,
                    onUp: row > 0
                        ? () => _focus(items[row - 1])
                        : index > 0 && (!columns || index >= 2)
                        ? () => _focus(groups[index - 1].$2.last)
                        : () => _focusTop(servers, server),
                    onDown: row < items.length - 1
                        ? () => _focus(items[row + 1])
                        : index < groups.length - 1 && (!columns || groups.length > 2)
                        ? () => _focus(groups[columns ? 2 : index + 1].$2.first)
                        : () {},
                    onLeft: index == 1 && opposite.isNotEmpty
                        ? () => _focus(opposite[math.min(row, opposite.length - 1)])
                        : () {},
                    onRight: index == 0 && opposite.isNotEmpty
                        ? () => _focus(opposite[math.min(row, opposite.length - 1)])
                        : () {},
                  ),
              ],
            );
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 8,
            children: [
              if (columns)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: group(0)),
                    const SizedBox(width: 14),
                    Expanded(child: group(1)),
                  ],
                ),
              for (var index = columns ? 2 : 0; index < groups.length; index++) group(index),
            ],
          );
        },
      ),
    );
  }

  void _focusTop(Map<String, String> servers, String? server) {
    if (servers.length > 1) {
      _serverNode(server).requestFocus();
    } else {
      _close.requestFocus();
    }
  }

  Widget _cinema(List<MediaLibrary> libraries, MediaLibrary highlighted, Map<String, String> servers, String? server) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final accent = libraryCoverColor(highlighted.globalKey);
    return LayoutBuilder(
      builder: (context, bounds) {
        final railHeight = (bounds.maxHeight * .42).clamp(72.0, 136.0);
        final tileWidth = (bounds.maxWidth / 6.25).clamp(112.0, 210.0).toDouble();
        final extent = tileWidth + 12;
        void focusAt(int index) {
          if (index >= 0 && index < libraries.length) {
            _focus(libraries[index], index: index, extent: extent);
          }
        }

        if (widget.autofocus && !_requestedFocus) {
          _requestedFocus = true;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) focusAt(libraries.indexOf(highlighted));
          });
        }
        final client = context.tryGetMediaClientForServer(serverIdOrNull(highlighted.serverId));
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: AnimatedContainer(
                duration: reduceMotion ? Duration.zero : const Duration(milliseconds: 180),
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(.55, -.08),
                    radius: .8,
                    colors: [
                      Color.alphaBlend(accent.withValues(alpha: .28), colors.surfaceContainerLow),
                      colors.surfaceContainerLow,
                    ],
                  ),
                ),
                padding: const EdgeInsetsDirectional.fromSTEB(28, 8, 24, 8),
                child: Row(
                  children: [
                    Expanded(
                      flex: 4,
                      child: Text(
                        highlighted.title,
                        key: const ValueKey('tv_library_cinema_title'),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w800, height: 1.08),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 6,
                      child: LibraryCoverArtwork(
                        key: ValueKey(highlighted.globalKey),
                        library: highlighted,
                        client: client,
                        cinematic: true,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 24),
              child: Text(
                t.libraries.tvLibraryPosition(index: libraries.indexOf(highlighted) + 1, total: libraries.length),
                textAlign: TextAlign.end,
                style: theme.textTheme.labelSmall?.copyWith(color: colors.onSurfaceVariant),
              ),
            ),
            SizedBox(
              height: railHeight,
              child: ListView.builder(
                controller: _rail,
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.fromLTRB(22, 8, 22, 8),
                itemExtent: extent,
                itemCount: libraries.length,
                itemBuilder: (context, index) => Padding(
                  padding: const EdgeInsetsDirectional.only(end: 12),
                  child: _libraryAction(
                    libraries[index],
                    servers: servers,
                    cinema: true,
                    onUp: () => _focusTop(servers, server),
                    onDown: () {},
                    onLeft: () => focusAt(index - (Directionality.of(context) == TextDirection.ltr ? 1 : -1)),
                    onRight: () => focusAt(index + (Directionality.of(context) == TextDirection.ltr ? 1 : -1)),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _libraryAction(
    MediaLibrary library, {
    required Map<String, String> servers,
    required VoidCallback onUp,
    required VoidCallback onDown,
    required VoidCallback onLeft,
    required VoidCallback onRight,
    bool cinema = false,
  }) {
    final colors = Theme.of(context).colorScheme;
    final key = library.globalKey;
    final selected = key == widget.selectedKey;
    final server = servers.length > 1 ? servers[library.serverId] : null;
    final previewFocus = !widget.autofocus && key == (widget.selectedKey ?? widget.libraries.firstOrNull?.globalKey);
    final focused = _node(key).hasFocus || previewFocus;
    final foreground = cinema
        ? Colors.white
        : focused
        ? colors.onPrimary
        : colors.onSurface;
    final icon = ContentTypeHelper.getLibraryIcon(library.kind.id);
    final caption = Row(
      spacing: 7,
      children: [
        if (!cinema) Icon(icon, size: 15, color: foreground),
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                library.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: foreground, fontWeight: FontWeight.w600),
              ),
              if (server != null)
                Text(
                  server,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: foreground.withValues(alpha: .78), fontSize: 10),
                ),
            ],
          ),
        ),
        if (selected) Icon(Icons.check_rounded, size: 15, color: foreground),
      ],
    );
    return FocusableWrapper(
      key: ValueKey('tv_library_card_$key'),
      focusNode: _node(key),
      checked: selected,
      semanticLabel: [library.title, ?server].join(', '),
      borderRadius: 7,
      disableScale: true,
      delegateFocusBorder: !cinema,
      onSelect: () => widget.onSelected(key),
      onNavigateUp: onUp,
      onNavigateDown: onDown,
      onNavigateLeft: onLeft,
      onNavigateRight: onRight,
      onFocusChange: (value) {
        if (mounted) {
          setState(() {
            if (value) {
              _highlighted = key;
            }
          });
        }
      },
      child: InkWell(
        canRequestFocus: false,
        onTap: () => widget.onSelected(key),
        borderRadius: BorderRadius.circular(7),
        child: cinema
            ? DecoratedBox(
                position: DecorationPosition.foreground,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  border: previewFocus ? Border.all(color: colors.primary, width: 3) : null,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(7),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      LibraryCoverArtwork(
                        library: library,
                        client: context.tryGetMediaClientForServer(serverIdOrNull(library.serverId)),
                      ),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: Container(
                          padding: const EdgeInsets.fromLTRB(8, 14, 8, 5),
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [Colors.transparent, Color(0xe908101d)],
                            ),
                          ),
                          child: caption,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            : Container(
                constraints: const BoxConstraints(minHeight: 34),
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: focused ? colors.primary : null,
                ),
                child: caption,
              ),
      ),
    );
  }
}

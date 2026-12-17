import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../i18n/strings.g.dart';
import '../media/home_layout.dart';
import '../media/media_backend.dart';
import '../media/media_kind.dart';
import '../media/media_library.dart';
import '../providers/hidden_libraries_provider.dart';
import '../providers/home_layout_provider.dart';
import '../providers/libraries_provider.dart';
import 'live_home_preview.dart';
import 'tv_library_dropdown.dart';

/// Shows the production picker in a TV viewport, with actual library art when available.
class TvLibraryLayoutPreview extends StatefulWidget {
  const TvLibraryLayoutPreview({super.key, this.layout, this.viewportHeight, this.interactive = false});

  final TvLibraryLayout? layout;
  final double? viewportHeight;
  final bool interactive;

  @override
  State<TvLibraryLayoutPreview> createState() => _TvLibraryLayoutPreviewState();
}

class _TvLibraryLayoutPreviewState extends State<TvLibraryLayoutPreview> {
  final _viewport = GlobalKey();
  final _tab = GlobalKey();
  Rect? _anchor;
  String? _selected;

  void _measureAnchor() {
    final tab = _tab.currentContext?.findRenderObject();
    final viewport = _viewport.currentContext?.findRenderObject();
    if (tab is! RenderBox || viewport is! RenderBox || !tab.hasSize || !viewport.hasSize) return;
    final offset = tab.localToGlobal(Offset.zero, ancestor: viewport);
    final anchor = Rect.fromLTWH(offset.dx, 0, tab.size.width, 54);
    if (anchor != _anchor) setState(() => _anchor = anchor);
  }

  @override
  Widget build(BuildContext context) {
    final layout =
        widget.layout ?? context.watch<HomeLayoutProvider?>()?.layout.tvLibraryLayout ?? TvLibraryLayout.quickMenu;
    final libraries = context.watch<LibrariesProvider?>();
    final hidden = context.watch<HiddenLibrariesProvider?>();
    final actual = libraries?.libraries ?? const <MediaLibrary>[];
    final visible = hidden?.isInitialized == false
        ? const <MediaLibrary>[]
        : [
            for (final library in actual)
              if (hidden?.hiddenLibraryKeys.contains(library.globalKey) != true) library,
          ];
    final previewLibraries = actual.isNotEmpty
        ? visible
        : [
            MediaLibrary(
              id: 'preview-movies',
              backend: MediaBackend.plex,
              kind: MediaKind.movie,
              title: t.studios.movies,
            ),
            MediaLibrary(id: 'preview-shows', backend: MediaBackend.plex, kind: MediaKind.show, title: t.studios.shows),
            MediaLibrary(
              id: 'preview-music',
              backend: MediaBackend.plex,
              kind: MediaKind.artist,
              title: t.downloads.music,
            ),
          ];
    final height = widget.viewportHeight ?? MediaQuery.sizeOf(context).height;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _measureAnchor();
    });
    return SizedBox(
      height: height,
      width: double.infinity,
      child: Stack(
        key: _viewport,
        fit: StackFit.expand,
        children: [
          LiveHomePreview(showNavigation: true, viewportHeight: height, libraryNavigationKey: _tab),
          ColoredBox(color: Colors.black.withValues(alpha: .32)),
          TvLibraryDropdown(
            key: ValueKey(layout),
            anchor: _anchor ?? Rect.fromLTWH(MediaQuery.sizeOf(context).width / 3, 0, 100, 54),
            libraries: previewLibraries,
            selectedKey: _selected,
            loading: actual.isNotEmpty && hidden?.isInitialized == false,
            emptyMessage: actual.isEmpty ? t.libraries.noLibrariesFound : t.libraries.allLibrariesHidden,
            layout: layout,
            autofocus: widget.interactive,
            onSelected: (key) => setState(() => _selected = key),
            onClose: () {
              if (widget.interactive) Navigator.of(context).pop();
            },
          ),
        ],
      ),
    );
  }
}

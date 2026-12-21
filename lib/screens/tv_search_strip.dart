part of 'search_screen.dart';

class _SearchStrip extends StatefulWidget {
  const _SearchStrip({
    super.key,
    required this.resultsFor,
    required this.hits,
    required this.episode,
    required this.firstFocus,
    required this.builder,
  });

  final (String, _SearchFilter) resultsFor;
  final List<MediaSearchHit> hits;
  final bool episode;
  final FocusNode? firstFocus;
  final Widget Function(int, FocusNode, double?, VoidCallback, VoidCallback?, VoidCallback) builder;

  @override
  State<_SearchStrip> createState() => _SearchStripState();
}

class _SearchStripState extends State<_SearchStrip> {
  final _scroll = ScrollController(keepScrollOffset: false);
  final _nodes = <String, FocusNode>{};
  int _selected = 0;
  bool get hasFocus => _node(_selected).hasFocus;

  FocusNode _node(int index) {
    if (index == 0 && widget.firstFocus != null) return widget.firstFocus!;
    return _nodes.putIfAbsent(widget.hits[index].globalKey, () => FocusNode(debugLabel: 'SearchResult_$index'));
  }

  void focusSelected() {
    final selected = _node(_selected);
    if (selected.parent != null) {
      selected.requestFocus();
      return;
    }
    // The lazy list may have recycled the selection while focus was on a filter.
    setState(() => _selected = 0);
    if (_scroll.hasClients) _scroll.jumpTo(0);
    FocusUtils.requestFocusAfterBuild(this, _node(0));
  }

  @override
  void didUpdateWidget(_SearchStrip oldWidget) {
    super.didUpdateWidget(oldWidget);
    final previous = oldWidget.hits[_selected].globalKey;
    final next = widget.hits.indexWhere((hit) => hit.globalKey == previous);
    if (oldWidget.resultsFor != widget.resultsFor ||
        next < 0 ||
        !_hadFocus(oldWidget) && oldWidget.hits.first.globalKey != widget.hits.first.globalKey) {
      _selected = 0;
      if (_scroll.hasClients && _scroll.offset != 0) _scroll.jumpTo(0);
    } else {
      _selected = next;
    }
    final keys = widget.hits.map((hit) => hit.globalKey).toSet();
    _nodes.removeWhere((key, node) {
      if (keys.contains(key)) return false;
      node.dispose();
      return true;
    });
  }

  bool _hadFocus(_SearchStrip old) =>
      _selected == 0 && old.firstFocus?.hasFocus == true || _nodes[old.hits[_selected].globalKey]?.hasFocus == true;

  @override
  void dispose() {
    _scroll.dispose();
    for (final node in _nodes.values) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, bounds) {
      const gap = 10.0;
      final width = bounds.maxWidth - 40;
      final largeText = MediaQuery.textScalerOf(context).scale(14) > 18;
      final compact = width < 790 || largeText;
      // Single-row results use the remaining viewport instead of reserving space for episodes.
      final singleRow = bounds.hasBoundedHeight;
      final tall = singleRow && widget.hits.length <= 3 && bounds.maxHeight > width * .30;
      final (columns, fraction) = tall
          ? (2, .53)
          : singleRow
          ? (3, .44)
          : compact
          ? (3, .47)
          : (4, .41);
      final card = widget.episode ? (width - gap * (columns - 1)) / columns : width * (1 - fraction) / columns - gap;
      final wide = singleRow && widget.hits.length <= columns
          ? width - (widget.hits.length - 1) * (card + gap)
          : width * fraction;
      final height = widget.episode ? card * 9 / 16 : wide * .59;
      final duration = MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 200);
      void select(int index) {
        if (_selected != index) setState(() => _selected = index);
        // Only the focused card expands. Every preceding card has the same narrow width.
        final start = index * (card + gap);
        final end = start + (widget.episode ? card : wide);
        final target = _scroll.offset.clamp(end - width, start).clamp(0.0, _scroll.position.maxScrollExtent);
        if (duration == Duration.zero) {
          _scroll.jumpTo(target);
        } else {
          unawaited(_scroll.animateTo(target, duration: duration, curve: Curves.easeOutCubic));
        }
      }

      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: SizedBox(
          height: singleRow ? null : height + 12,
          child: ListView.builder(
            controller: _scroll,
            scrollCacheExtent: ScrollCacheExtent.pixels(singleRow ? card * 4 : 250),
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.all(6),
            itemCount: widget.hits.length,
            itemBuilder: (context, index) {
              final expanded = !widget.episode && _selected == index;
              return Padding(
                key: ValueKey(widget.hits[index].globalKey),
                padding: EdgeInsetsDirectional.only(end: index == widget.hits.length - 1 ? 0 : gap),
                child: AnimatedContainer(
                  width: expanded ? wide : card,
                  duration: duration,
                  curve: Curves.easeOutCubic,
                  child: widget.builder(
                    index,
                    _node(index),
                    expanded ? wide : null,
                    () => select(index),
                    index == 0 ? null : () => _node(index - 1).requestFocus(),
                    () {
                      if (index + 1 < widget.hits.length) _node(index + 1).requestFocus();
                    },
                  ),
                ),
              );
            },
          ),
        ),
      );
    },
  );
}

class _SearchPreview extends StatelessWidget {
  const _SearchPreview({required this.item, required this.width, required this.preview, required this.hideSpoilers});
  final MediaItem item;
  final double width;
  final HomePreviewController preview;
  final bool hideSpoilers;

  @override
  Widget build(BuildContext context) => OverflowBox(
    alignment: AlignmentDirectional.centerStart,
    minWidth: width,
    maxWidth: width,
    child: ValueListenableBuilder<HomePreview?>(
      valueListenable: preview,
      builder: (context, value, _) {
        final current = value?.item.globalKey == item.globalKey ? value : null;
        final art = current?.artwork.globalKey == item.globalKey ? current!.artwork : item;
        return LibraryOverviewPreview(
          search: true,
          item: current?.item ?? item,
          artwork: art,
          client: context.tryGetMediaClientForServer(serverIdOrNull(art.serverId)),
          hideSpoilers: hideSpoilers,
        );
      },
    ),
  );
}

class _SearchLabel extends StatelessWidget {
  const _SearchLabel({required this.item, required this.hideSpoilers});
  final MediaItem item;
  final bool hideSpoilers;

  @override
  Widget build(BuildContext context) {
    final label = [
      if (item.isEpisode) ?formatSeasonEpisodeLabel(item.parentIndex, item.index),
      hideSpoilers && item.shouldHideSpoiler ? t.dashboard.spoilerHidden : item.title ?? item.displayTitle,
    ].join('   ');
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(10, 22, 10, 9),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.transparent, Colors.black87],
        ),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white),
      ),
    );
  }
}

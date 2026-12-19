import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../i18n/strings.g.dart';
import '../providers/studios_provider.dart';
import '../providers/home_layout_provider.dart';
import '../widgets/desktop_app_bar.dart';
import '../widgets/poster_loading_placeholder.dart';
import '../widgets/studio_card.dart';
import '../widgets/tv_edge_menu.dart';
import '../widgets/tv_header.dart';
import '../theme/luroka_motion.dart';
import '../utils/platform_detector.dart';
import '../focus/focusable_button.dart';
import 'studio_browser_screen.dart';

Route<void> studioRoute(BuildContext context, {String? studioKey}) {
  final page = studioKey == null ? const StudiosScreen() : StudioBrowserScreen(studioKey: studioKey);
  if (!PlatformDetector.isTV()) return MaterialPageRoute<void>(builder: (_) => page);
  return PageRouteBuilder<void>(
    settings: RouteSettings(name: 'studios', arguments: studioKey ?? 'studio-directory'),
    transitionDuration: LurokaMotion.of(context),
    reverseTransitionDuration: LurokaMotion.of(context, LurokaMotion.fast),
    pageBuilder: (_, _, _) => TvEdgeMenuRegion(current: 'studios', child: page),
    transitionsBuilder: (_, animation, _, child) => FadeTransition(opacity: animation, child: child),
  );
}

/// A touch-friendly directory over the same library-scoped studio facets as TV.
class StudiosScreen extends StatefulWidget {
  const StudiosScreen({super.key});
  @override
  State<StudiosScreen> createState() => _StudiosScreenState();
}

class _StudiosScreenState extends State<StudiosScreen> {
  String _query = '';
  @override
  void initState() {
    super.initState();
    context.read<StudiosProvider>().ensureLoaded();
  }

  @override
  Widget build(BuildContext context) {
    final studios = context.watch<StudiosProvider>();
    final layout = context.watch<HomeLayoutProvider?>()?.layout;
    final visible = layout?.arrangeStudios(studios.groups, (group) => group.key) ?? studios.groups;
    final groups = visible.where((group) => group.name.toLowerCase().contains(_query.toLowerCase())).toList();
    return Scaffold(
      body: SafeArea(
        child: NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            if (notification.metrics.extentAfter < notification.metrics.viewportDimension && !studios.failed) {
              studios.loadMore();
            }
            return false;
          },
          child: CustomScrollView(
            slivers: [
              DesktopSliverAppBar(
                title: Text(t.studios.title),
                toolbarHeight: PlatformDetector.isTV() ? TvHeader.height : null,
                pinned: true,
                actions: [
                  IconButton(
                    onPressed: studios.refresh,
                    tooltip: t.common.refresh,
                    icon: const Icon(Icons.refresh_rounded),
                  ),
                ],
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: TextField(
                    onChanged: (query) => setState(() => _query = query.trim()),
                    decoration: InputDecoration(
                      labelText: t.studios.title,
                      prefixIcon: const Icon(Icons.search_rounded),
                    ),
                  ),
                ),
              ),
              if (studios.loading && studios.groups.isEmpty)
                const PosterLoadingSliver()
              else if (groups.isEmpty && !studios.hasMore && !studios.failed)
                SliverFillRemaining(hasScrollBody: false, child: Center(child: Text(t.studios.empty)))
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                  sliver: SliverLayoutBuilder(
                    builder: (context, bounds) => SliverGrid.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: (bounds.crossAxisExtent / 170).floor().clamp(2, 5),
                        childAspectRatio: 16 / 10,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                      ),
                      itemCount: groups.length,
                      itemBuilder: (context, index) => LayoutBuilder(
                        builder: (context, tile) {
                          final group = groups[index];
                          final source = group.sources.first;
                          void open() => Navigator.of(context).push(studioRoute(context, studioKey: group.key));
                          final card = StudioCard(
                            item: group.homeItem,
                            width: tile.maxWidth,
                            height: tile.maxHeight - 6,
                            client: source.client,
                            imagePath: group.homeItem.thumbPath,
                            onTap: open,
                          );
                          if (!PlatformDetector.isTV()) return card;
                          return FocusableButton(
                            onPressed: open,
                            onNavigateLeft: index % (bounds.crossAxisExtent / 170).floor().clamp(2, 5) == 0
                                ? () {
                                    if (TvEdgeMenuHost.open(context, current: 'studios')) return;
                                    if (PlatformDetector.isDesktopOS()) Navigator.of(context).maybePop();
                                  }
                                : null,
                            child: card,
                          );
                        },
                      ),
                    ),
                  ),
                ),
              if (studios.hasMore)
                SliverToBoxAdapter(
                  child: Center(
                    child: FocusableButton(
                      onPressed: studios.loading ? null : studios.loadMore,
                      child: TextButton.icon(
                        onPressed: studios.loading ? null : studios.loadMore,
                        label: Text(t.activityStats.showMore),
                        icon: const Icon(Icons.expand_more),
                      ),
                    ),
                  ),
                ),
              if (studios.failed)
                SliverToBoxAdapter(
                  child: Center(
                    child: TextButton(onPressed: studios.refresh, child: Text(t.studios.retry)),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

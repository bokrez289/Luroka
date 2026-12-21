import '../../i18n/kids_labels.dart';
import '../../i18n/strings.g.dart';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../media/media_item.dart';
import '../../media/media_item_types.dart';
import '../../media/media_server_client.dart';
import '../../models/download_models.dart';
import '../../providers/download_provider.dart';
import '../../services/kids_profile_service.dart';
import '../../services/settings_service.dart';
import '../../utils/download_version_utils.dart';
import '../../utils/media_image_helper.dart';
import '../../utils/platform_detector.dart';
import '../../focus/focusable_text_field.dart';
import '../../focus/key_event_utils.dart';
import '../optimized_media_image.dart';
import 'kids_worlds.dart';

/// Pick a real server version. A smaller version is never promised when
/// the server only has the original.
({int index, int bytes, bool estimate}) travelVersion(MediaItem item, String quality) {
  final versions = item.mediaVersions;
  final choices = versions?.indexed.where((e) => e.$2.isPlayable).toList() ?? [];
  int bytes(int index) {
    final version = versions?[index];
    final parts = version?.parts;
    if (parts != null && parts.isNotEmpty && parts.every((p) => (p.sizeBytes ?? 0) > 0)) {
      return parts.fold<int>(0, (n, p) => n + p.sizeBytes!);
    }
    return 0;
  }

  if (quality != 'Original') {
    final known = choices.every((e) => bytes(e.$1) > 0);
    choices.sort((a, b) {
      final x = quality == 'Best' ? a.$2.resolutionHeight ?? 0 : bytes(a.$1);
      final y = quality == 'Best' ? b.$2.resolutionHeight ?? 0 : bytes(b.$1);
      if (quality == 'Best') return y.compareTo(x);
      if (!known) return (a.$2.resolutionHeight ?? 9999).compareTo(b.$2.resolutionHeight ?? 9999);
      return x.compareTo(y);
    });
  }
  final index = choices.firstOrNull?.$1 ?? 0;
  final exact = choices.isEmpty ? 0 : bytes(index);
  final bitrate = choices.firstOrNull?.$2.bitrate ?? 5000;
  return (index: index, bytes: exact > 0 ? exact : (item.durationMs ?? 5400000) * bitrate ~/ 8, estimate: exact == 0);
}

class KidsTravel extends StatefulWidget {
  const KidsTravel({
    super.key,
    required this.items,
    required this.changes,
    required this.active,
    required this.resolve,
    required this.owner,
  });
  final List<MediaItem> items;
  final Listenable changes;
  final bool Function() active;
  final MediaServerClient? Function(MediaItem) resolve;
  final String owner;
  @override
  State<KidsTravel> createState() => _KidsTravelState();
}

class _KidsTravelState extends State<KidsTravel> {
  final selected = <String, MediaItem>{};
  final kids = KidsProfileService.instance;
  final search = TextEditingController();
  final scroll = ScrollController();
  String tab = 'Movies', quality = 'Original', prefix = '';
  int hours = 3;
  int? free;
  bool busy = false;
  bool get active => mounted && widget.active() && kids.isActiveKids && kids.activeId == widget.owner;
  late final DownloadProvider downloads;
  @override
  void initState() {
    super.initState();
    downloads = context.read<DownloadProvider>();
    refreshStorage();
  }

  Future<void> refreshStorage() async {
    if (SettingsService.instanceOrNull?.read(SettingsService.customDownloadPath) != null) return;
    try {
      final value = await const MethodChannel('com.luroka/travel').invokeMethod<int>('freeBytes');
      if (active) setState(() => free = value);
    } on MissingPluginException {
      return;
    } on PlatformException {
      return;
    }
  }

  int? get available {
    final limit = kids.storageFor(widget.owner);
    final all = downloads.downloads.values;
    final quota = limit == null ? null : limit * 1073741824 - all.fold<int>(0, (n, p) => n + p.totalBytes);
    final disk = free == null
        ? null
        : free! - all.fold<int>(0, (n, p) => n + math.max(0, p.totalBytes - p.downloadedBytes));
    if (disk == null && quota == null) return null;
    return math.max(0, math.min(disk ?? quota!, quota ?? disk!));
  }

  String gb(int bytes) => '${(bytes / 1073741824).toStringAsFixed(2)} GiB';
  @override
  void dispose() {
    search.dispose();
    scroll.dispose();
    super.dispose();
  }

  void message(String text) {
    if (active)
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(text)));
  }

  void resetScroll() {
    if (scroll.hasClients) scroll.jumpTo(0);
  }

  bool pending(DownloadProgress? p) =>
      p != null && const [DownloadStatus.queued, DownloadStatus.downloading, DownloadStatus.paused].contains(p.status);
  bool selectable(MediaItem item) {
    final p = downloads.getProgress(item.globalKey);
    return kids.allows(item) &&
        (p == null || p.status == DownloadStatus.cancelled || p.status == DownloadStatus.failed);
  }

  void toggle(MediaItem item) {
    if (!active || busy || !selectable(item)) return;
    setState(() {
      if (selected.remove(item.globalKey) == null) selected[item.globalKey] = item;
    });
  }

  Future<void> episodes(MediaItem show) async {
    final client = widget.resolve(show);
    if (client == null) {
      message(t.kidsUi.labelLibraryUnavailable);
      return;
    }
    Future<List<MediaItem>> children(MediaItem parent) async {
      final list = await client.fetchChildren(parent.id);
      if (!active || !kids.allows(show)) return [];
      return kids.filter(
        list.map((i) => kids.withContext(i.copyWith(serverId: show.serverId), libraryId: show.libraryId)),
      );
    }

    setState(() => busy = true);
    try {
      var rows = await children(show);
      if (!mounted || !active) return;
      final seasons = rows.where((i) => i.isSeason).toList();
      if (seasons.isNotEmpty) {
        final season = await showModalBottomSheet<MediaItem>(
          context: context,
          builder: (ctx) => SafeArea(
            child: ListView(
              shrinkWrap: true,
              children: [
                for (final s in seasons)
                  ListTile(
                    title: Text(s.displayTitle),
                    onTap: () => Navigator.pop(ctx, s),
                    trailing: const Icon(Icons.chevron_right),
                  ),
              ],
            ),
          ),
        );
        if (!active || season == null || !kids.allows(season)) return;
        rows = await children(season);
      }
      if (!mounted || !active) return;
      final episodes = rows.where((i) => i.isEpisode && selectable(i)).toList();
      if (episodes.isEmpty) {
        message(t.kidsUi.labelNoMorePermittedEpisodesAvailable);
        return;
      }
      final keys = selected.keys.toSet();
      final save = await showModalBottomSheet<bool>(
        context: context,
        isScrollControlled: true,
        builder: (ctx) => SafeArea(
          child: FractionallySizedBox(
            heightFactor: .82,
            child: StatefulBuilder(
              builder: (ctx, refresh) => Column(
                children: [
                  CheckboxListTile(
                    title: Text(t.kidsUi.labelWholeSeason),
                    value: episodes.every((e) => keys.contains(e.globalKey)),
                    onChanged: (v) => refresh(() {
                      for (final e in episodes) {
                        if (v == true) {
                          keys.add(e.globalKey);
                        } else {
                          keys.remove(e.globalKey);
                        }
                      }
                    }),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: episodes.length,
                      itemBuilder: (_, i) {
                        final e = episodes[i];
                        return CheckboxListTile(
                          value: keys.contains(e.globalKey),
                          title: Text(
                            '${t.kidsUi.episodeNumber(episode: e.index ?? i + 1)} · ${e.shouldHideSpoiler ? show.displayTitle : e.displayTitle}',
                          ),
                          onChanged: (v) => refresh(() {
                            if (v == true) {
                              keys.add(e.globalKey);
                            } else {
                              keys.remove(e.globalKey);
                            }
                          }),
                        );
                      },
                    ),
                  ),
                  FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(t.kidsUi.labelSaveSelection)),
                ],
              ),
            ),
          ),
        ),
      );
      if (save == true && active) {
        for (final e in episodes) {
          if (keys.contains(e.globalKey) && selectable(e)) {
            selected[e.globalKey] = e;
          } else {
            selected.remove(e.globalKey);
          }
        }
      }
    } catch (_) {
      message(t.kidsUi.labelCouldNotLoadEpisodesTryAgain);
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  void pack() {
    var ms = hours * 3600000;
    var space = available;
    final options = widget.items.where((i) => i.isMovie && (i.durationMs ?? 0) > 0 && selectable(i)).toList()
      ..shuffle();
    final picks = <MediaItem>[];
    for (final item in options) {
      final bytes = travelVersion(item, quality).bytes;
      if (item.durationMs! > ms || space != null && bytes > space) continue;
      picks.add(item);
      ms -= item.durationMs!;
      if (space != null) space -= bytes;
      if (ms < 60000) break;
    }
    if (picks.isEmpty) {
      message(t.kidsUi.labelNoMoviesFitThisTripTryMoreTime);
      return;
    }
    setState(() {
      selected
        ..clear()
        ..addEntries(picks.map((m) => MapEntry(m.globalKey, m)));
      tab = 'Selected';
      prefix = '';
      search.clear();
      resetScroll();
    });
  }

  Future<void> queue() async {
    setState(() => busy = true);
    var queued = 0;
    var budget = available;
    final generation = downloads.profileGeneration;
    try {
      for (final item in selected.values.toList()) {
        if (!active || generation != downloads.profileGeneration) break;
        if (!selectable(item)) continue;
        try {
          final client = widget.resolve(item);
          if (client == null) continue;
          final detail = await client.fetchItem(item.id);
          if (!active || generation != downloads.profileGeneration) break;
          if (detail == null || detail.id != item.id || detail.kind != item.kind || !kids.allows(item)) continue;
          final safe = kids.withContext(detail.copyWith(serverId: item.serverId), libraryId: item.libraryId);
          if (!selectable(safe)) continue;
          final version = travelVersion(safe, quality);
          if (budget != null && version.bytes > budget) continue;
          final count = await downloads.queueDownload(
            safe,
            client,
            versionConfig: DownloadVersionConfig(mediaIndex: version.index),
          );
          if (count > 0) {
            if (budget != null) budget -= version.bytes;
            queued += count;
            selected.remove(item.globalKey);
          }
        } catch (_) {
          continue;
        }
      }
      message(
        [
          t.kidsUi.travelQueue(count: queued),
          if (selected.isNotEmpty) t.kidsUi.travelMissing(count: selected.length),
        ].join(' · '),
      );
    } finally {
      if (active) {
        setState(() => busy = false);
        await refreshStorage();
      }
    }
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([downloads, widget.changes, kids]),
    builder: (context, _) {
      if (!active) return const SizedBox.shrink();
      final wide = MediaQuery.sizeOf(context).width >= 850;
      final query = search.text.trim().toLowerCase();
      final source = switch (tab) {
        'Selected' => selected.values,
        'Downloaded' => downloads.metadata.values.where(
          (m) =>
              (m.isEpisode || m.isMovie) &&
              downloads.getProgress(m.globalKey) != null &&
              downloads.getProgress(m.globalKey)?.status != DownloadStatus.cancelled,
        ),
        _ => widget.items.where((m) => tab == 'Movies' ? m.isMovie : m.isShow),
      };
      final visible =
          source
              .where(
                (m) =>
                    kids.allows(m) &&
                    m.displayTitle.toUpperCase().startsWith(prefix) &&
                    '${m.grandparentTitle ?? ''} ${m.displayTitle}'.toLowerCase().contains(query),
              )
              .toList()
            ..sort((a, b) => a.displayTitle.toLowerCase().compareTo(b.displayTitle.toLowerCase()));
      final size = selected.values.fold<int>(0, (n, m) => n + travelVersion(m, quality).bytes);
      final space = available;
      final controls = Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              [
                space == null ? t.kidsUi.labelSpaceUnknown : t.kidsUi.spaceFree(size: gb(space)),
                '~${t.kidsUi.spaceSelected(size: gb(size))}',
              ].join('  ·  '),
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            Wrap(
              spacing: 14,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                DropdownButton<String>(
                  value: quality,
                  items: [
                    for (final s in ['Original', 'Smallest', 'Best'])
                      DropdownMenuItem(value: s, child: Text(kidsLabel(s))),
                  ],
                  onChanged: busy ? null : (v) => setState(() => quality = v!),
                ),
                DropdownButton<int>(
                  value: hours,
                  items: [
                    for (final h in [1, 2, 3, 4, 5, 6, 8, 10, 12, 16])
                      DropdownMenuItem(
                        value: h,
                        child: Text(t.kidsUi.hoursShort(count: h)),
                      ),
                  ],
                  onChanged: busy ? null : (v) => setState(() => hours = v!),
                ),
                TextButton(onPressed: busy ? null : pack, child: Text(t.kidsUi.labelPackForMyTrip)),
              ],
            ),
            if (wide)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Text(t.kidsUi.labelPickYourTripLengthAndFilePreferencePack),
              ),
            if (busy) const LinearProgressIndicator(),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: busy || selected.isEmpty ? null : queue,
                icon: const Icon(Icons.download),
                label: Text(t.kidsUi.travelTitle(count: selected.length)),
              ),
            ),
          ],
        ),
      );
      final browser = Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: FocusableTextField(
              controller: search,
              onChanged: (_) => setState(resetScroll),
              tvTextInputPresentation: TvTextInputPresentation.flutterOverlay,
              tvTextInputAutoOpenBehavior: TvTextInputAutoOpenBehavior.never,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: t.kidsUi.labelSearchTitles,
                suffixIcon: PopupMenuButton<String>(
                  tooltip: t.kidsUi.labelJumpToLetter,
                  icon: prefix.isEmpty ? const Icon(Icons.sort_by_alpha) : Text(prefix),
                  onSelected: (s) => setState(() {
                    prefix = s;
                    resetScroll();
                  }),
                  itemBuilder: (_) => [
                    for (final s in ['', ...'ABCDEFGHIJKLMNOPQRSTUVWXYZ'.split('')])
                      PopupMenuItem(value: s, child: Text(s.isEmpty ? t.kidsUi.labelAll : s)),
                  ],
                ),
              ),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final label in ['Movies', 'Shows', 'Downloaded', 'Selected'])
                  TextButton(
                    onPressed: () => setState(() {
                      tab = label;
                      prefix = '';
                      search.clear();
                      resetScroll();
                    }),
                    child: Text(
                      kidsLabel(label),
                      style: TextStyle(color: label == tab ? Theme.of(context).colorScheme.primary : Colors.white70),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: visible.isEmpty
                ? Center(child: Text(t.kidsUi.labelNoTitlesHereYet))
                : GridView.builder(
                    controller: scroll,
                    padding: const EdgeInsets.all(12),
                    gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: wide ? 220 : 190,
                      childAspectRatio: .72,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                    ),
                    itemCount: visible.length,
                    itemBuilder: (context, index) {
                      final item = visible[index];
                      final p = downloads.getProgress(item.globalKey);
                      final checked = selected.containsKey(item.globalKey);
                      final path = item.shouldHideSpoiler ? item.grandparentThumbPath : item.thumbPath ?? item.artPath;
                      final image = path == null
                          ? const Icon(Icons.movie)
                          : OptimizedMediaImage(
                              client: widget.resolve(item),
                              imagePath: path,
                              imageType: ImageType.poster,
                              fit: BoxFit.cover,
                            );
                      return Material(
                        key: ValueKey(item.globalKey),
                        borderRadius: BorderRadius.circular(14),
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          autofocus: index == 0 && PlatformDetector.isTV(),
                          onTap: busy ? null : () => item.isShow ? episodes(item) : toggle(item),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              KidsChoicePoster(
                                item: item.shouldHideSpoiler
                                    ? item.copyWith(
                                        title:
                                            '${item.grandparentTitle ?? t.kidsUi.labelShow} · ${t.kidsUi.episodeNumber(episode: item.index ?? '')}',
                                      )
                                    : item,
                                image: image,
                              ),
                              Positioned(
                                top: 6,
                                right: 6,
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    color: Colors.black87,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: pending(p)
                                      ? TextButton.icon(
                                          onPressed: busy
                                              ? null
                                              : () async {
                                                  if (!active || !pending(downloads.getProgress(item.globalKey)))
                                                    return;
                                                  try {
                                                    await downloads.cancelDownload(item.globalKey);
                                                  } catch (_) {
                                                    message(t.kidsUi.labelCouldNotCancelDownload);
                                                  }
                                                },
                                          icon: const Icon(Icons.close),
                                          label: Text('${p!.progress}%'),
                                        )
                                      : Padding(
                                          padding: const EdgeInsets.all(6),
                                          child: Icon(
                                            item.isShow
                                                ? Icons.layers
                                                : p?.status == DownloadStatus.completed
                                                ? Icons.offline_pin
                                                : checked
                                                ? Icons.check_circle
                                                : Icons.circle_outlined,
                                            color: checked ? Theme.of(context).colorScheme.primary : Colors.white,
                                          ),
                                        ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      );
      return FocusScope(
        autofocus: PlatformDetector.isTV(),
        onKeyEvent: (_, event) => handleBackKeyNavigation(context, event),
        child: Scaffold(
          appBar: AppBar(title: Text(t.kidsUi.labelTravel)),
          body: SafeArea(
            child: wide
                ? Row(
                    children: [
                      Expanded(child: browser),
                      SizedBox(width: 300, child: SingleChildScrollView(child: controls)),
                    ],
                  )
                : Column(
                    children: [
                      Expanded(child: browser),
                      if (MediaQuery.viewInsetsOf(context).bottom == 0)
                        ConstrainedBox(
                          constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * .36),
                          child: SingleChildScrollView(child: controls),
                        ),
                    ],
                  ),
          ),
        ),
      );
    },
  );
}

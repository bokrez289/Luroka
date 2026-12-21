import '../../i18n/strings.g.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../media/media_item.dart';
import '../../media/media_kind.dart';
import '../../providers/hidden_libraries_provider.dart';
import '../../providers/multi_server_provider.dart';
import '../../services/kids_profile_service.dart';
import '../../services/music/music_playback_service.dart';
import '../../utils/global_key_utils.dart';
import '../../focus/key_event_utils.dart';
import '../../utils/platform_detector.dart';

class KidsRadio extends StatefulWidget {
  const KidsRadio({super.key, required this.child});
  final String child;

  @override
  State<KidsRadio> createState() => _KidsRadioState();
}

class _KidsRadioState extends State<KidsRadio> {
  final kids = KidsProfileService.instance;
  late final music = context.read<MusicPlaybackService>();
  late final tracks = _load();
  Timer? sleep;
  int? minutes;
  bool started = false;
  bool get current => mounted && kids.isActiveKids && kids.activeId == widget.child;

  Future<List<MediaItem>> _load() async {
    final servers = context.read<MultiServerProvider>();
    final hidden = context.read<HiddenLibrariesProvider?>();
    await hidden?.ensureInitialized();
    final result = <MediaItem>[];
    for (final key in kids.radioKeys(widget.child)) {
      if (!current) return [];
      final ids = parseGlobalKey(key);
      if (ids == null) continue;
      final client = servers.getClientForServer(ids.serverId);
      if (client == null) continue;
      try {
        final item = await client.fetchItem(ids.ratingKey);
        if (!current || item == null || item.globalKey != key || item.kind != MediaKind.track) continue;
        if (hidden?.allowsItem(item) != false && kids.allows(item)) result.add(item);
      } catch (_) {
        // An offline library should not prevent listening to other servers.
      }
    }
    return result;
  }

  Future<void> _play(List<MediaItem> items, MediaItem track) async {
    if (!current || !kids.allows(track)) return;
    started = true;
    try {
      await music.playFromList(
        tracks: items.where(kids.allows).toList(),
        startTrack: track,
        playContext: MusicPlayContext(title: t.kidsUi.labelKidsRadio, kind: MusicPlayContextKind.tracks),
      );
    } catch (_) {
      if (mounted && current) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t.kidsUi.labelCouldNotPlayThisTrack)));
      }
    }
  }

  @override
  void dispose() {
    sleep?.cancel();
    if (started && kids.activeId == widget.child) unawaited(music.stop());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FocusScope(
    autofocus: PlatformDetector.isTV(),
    onKeyEvent: (_, event) => handleBackKeyNavigation(context, event),
    child: Scaffold(
      appBar: AppBar(title: Text(t.kidsUi.labelKidsRadio)),
      body: FutureBuilder<List<MediaItem>>(
        future: tracks,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) return const Center(child: CircularProgressIndicator());
          final items = snapshot.data ?? [];
          if (items.isEmpty) return Center(child: Text(t.kidsUi.labelNoApprovedTracksAvailableRightNow));
          return ListenableBuilder(
            listenable: music,
            builder: (context, _) => Center(
              child: ListView(
                shrinkWrap: PlatformDetector.isMobile(context) && MediaQuery.sizeOf(context).shortestSide >= 600,
                padding: const EdgeInsets.all(20),
                children: [
                  if (started)
                    ListTile(
                      leading: Icon(music.isPlaying ? Icons.pause_circle : Icons.play_circle),
                      title: Text(music.currentTrack?.displayTitle ?? t.kidsUi.labelKidsRadio),
                      onTap: () async {
                        if (current && music.currentTrack != null && kids.allows(music.currentTrack!)) {
                          await music.togglePlayPause();
                        }
                      },
                    ),
                  Text(t.kidsUi.labelSleepTimer),
                  Wrap(
                    spacing: 8,
                    children: [
                      for (final n in [0, 10, 20, 30, 60])
                        ChoiceChip(
                          label: Text(n == 0 ? t.kidsUi.labelOff : t.kidsUi.minutesShort(count: n)),
                          selected: (minutes ?? 0) == n,
                          onSelected: (_) {
                            sleep?.cancel();
                            setState(() => minutes = n);
                            if (n > 0) {
                              sleep = Timer(Duration(minutes: n), () {
                                if (!current) return;
                                if (started) unawaited(music.pause());
                                setState(() => minutes = null);
                              });
                            }
                          },
                        ),
                    ],
                  ),
                  for (final item in items)
                    ListTile(
                      autofocus: PlatformDetector.isTV() && item == items.first,
                      leading: const Icon(Icons.music_note_rounded),
                      title: Text(item.displayTitle),
                      selected: music.currentTrack?.globalKey == item.globalKey,
                      onTap: () => _play(items, item),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    ),
  );
}

import 'kids/kids_avatar.dart';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../database/app_database.dart';
import '../i18n/strings.g.dart';
import '../screens/profile/parent_access.dart';
import '../screens/profile/profile_switch_screen.dart';
import '../services/kids_profile_service.dart';
import '../services/music/music_playback_service.dart';
import '../services/playback_coordinator.dart';
import '../services/screen_time_service.dart';
import '../utils/app_logger.dart';

/// Covers a Kids session at bedtime or once its daily video budget is spent.
/// The override lives only as long as this profile-scoped widget is mounted.
class KidsTimeLimitGate extends StatefulWidget {
  const KidsTimeLimitGate({super.key, required this.profileId, required this.child});
  final String? profileId;
  final Widget child;

  @override
  State<KidsTimeLimitGate> createState() => _KidsTimeLimitGateState();
}

class _KidsTimeLimitGateState extends State<KidsTimeLimitGate> with WidgetsBindingObserver {
  Timer? _timer;
  bool _checking = false;
  bool _loading = true;
  bool _blocked = false;
  bool _bedtime = false;
  bool _override = false;
  DateTime? _bonusUntil;
  Object? _finishEpisode;
  int? _warning;
  bool _pinOpen = false;
  final _unlockFocus = FocusNode(debugLabel: 'KidsTimeLimitUnlock');

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    KidsProfileService.instance.addListener(_policyChanged);
    _timer = Timer.periodic(const Duration(seconds: 5), (_) => unawaited(_check()));
    WidgetsBinding.instance.addPostFrameCallback((_) => unawaited(_check()));
  }

  void _policyChanged() => unawaited(_check());

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) unawaited(_check());
  }

  Future<void> _check() async {
    if (!mounted || _checking) return;
    final id = widget.profileId;
    final kids = KidsProfileService.instance;
    if (id != null && kids.isKids(id) && kids.activeId == id && kids.learningNow(id, DateTime.now())) {
      final music = context.read<MusicPlaybackService?>();
      if (music != null && music.isPlaying)
        unawaited(
          music.pause().catchError((Object error, StackTrace stack) {
            appLogger.w('Could not pause radio', error: error, stackTrace: stack);
          }),
        );
      final playback = PlaybackCoordinator.instance;
      final item = playback.currentItem;
      if (item != null && !kids.learningAllows(id, item, DateTime.now())) {
        _checking = true;
        try {
          await playback.pauseVideoForRestriction();
          if (mounted && identical(item, playback.currentItem)) await playback.stopVideoAndExit();
        } catch (error, stack) {
          appLogger.w('Could not end video during learning hours', error: error, stackTrace: stack);
        } finally {
          _checking = false;
        }
        if (!mounted) return;
      }
    }
    if (_bonusUntil?.isAfter(DateTime.now()) == true) {
      if (_finishEpisode == null ||
          (_finishEpisode == PlaybackCoordinator.instance.currentEpisode &&
              PlaybackCoordinator.instance.videoPlayerState?.completed == false))
        return;
      _bonusUntil = null;
    }
    if (id == null || !kids.isKids(id) || _override) {
      if (_loading || _blocked) {
        setState(() {
          _loading = false;
          _blocked = false;
        });
      }
      return;
    }
    _checking = true;
    try {
      final bedtime = kids.isBedtime(id, DateTime.now());
      final limit = kids.budgetFor(id, DateTime.now());
      var left = kids.minutesToBed(id, DateTime.now());
      int? remainingMs = left == null ? null : left * 60000 - DateTime.now().second * 1000;
      var exceeded = false;
      if (limit != null) {
        final service = context.read<ScreenTimeService>();
        final database = context.read<AppDatabase>();
        await service.flush();
        final date = localDateKey(DateTime.now());
        final rows = await database.getScreenTimeRange(profileId: id, startLocalDate: date, endLocalDate: date);
        final used = rows.fold<int>(service.pendingDurationMsForDate(date), (total, row) => total + row.durationMs);
        exceeded = used >= limit * 60000;
        final budget = limit * 60000 - used;
        if (remainingMs == null || budget < remainingMs) remainingMs = budget;
        final remaining = ((limit * 60000 - used) / 60000).ceil();
        if (left == null || remaining < left) left = remaining;
      }
      if (!mounted || _override) return;
      if (kids.activeId == id) kids.remainingMs = remainingMs;
      final blocked = bedtime || exceeded;
      final warning = left != null && left > 0 && left <= 5 ? left : null;
      if (_warning != warning) setState(() => _warning = warning);
      final newlyBlocked = blocked && !_blocked;
      if (_loading || _blocked != blocked || _bedtime != bedtime) {
        setState(() {
          _loading = false;
          _blocked = blocked;
          _bedtime = bedtime;
        });
      }
      if (blocked) {
        _pausePlayback();
        if (newlyBlocked) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted && _blocked) _unlockFocus.requestFocus();
          });
        }
      }
    } catch (error, stack) {
      appLogger.w('Could not check Kids time limit', error: error, stackTrace: stack);
      if (mounted && !_override) {
        _pausePlayback();
        setState(() {
          _loading = false;
          _blocked = true;
        });
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted && _blocked) _unlockFocus.requestFocus();
        });
      }
    } finally {
      _checking = false;
    }
  }

  void _pausePlayback() {
    unawaited(
      PlaybackCoordinator.instance.pauseVideoForRestriction().catchError((Object error, StackTrace stack) {
        appLogger.w('Could not pause video for Kids time limit', error: error, stackTrace: stack);
      }),
    );
    final music = context.read<MusicPlaybackService?>();
    if (music != null) {
      unawaited(
        music.pause().catchError((Object error, StackTrace stack) {
          appLogger.w('Could not pause music for Kids time limit', error: error, stackTrace: stack);
        }),
      );
    }
  }

  Future<void> _unlock([int? minutes]) async {
    if (_pinOpen) return;
    _pinOpen = true;
    try {
      final episode = minutes == 0 ? PlaybackCoordinator.instance.currentEpisode : null;
      final pin = await requestParentPin(context);
      if (!mounted || pin == null || !KidsProfileService.instance.verifyParentPin(pin)) return;
      if (minutes == 0 && (episode == null || episode != PlaybackCoordinator.instance.currentEpisode)) return;
      final state = PlaybackCoordinator.instance.videoPlayerState;
      if (minutes == 0 && (state == null || state.duration <= state.position)) return;
      setState(() {
        _finishEpisode = episode;
        _override = minutes == null;
        _bonusUntil = minutes == null
            ? null
            : DateTime.now().add(minutes == 0 ? state!.duration - state.position : Duration(minutes: minutes));
        KidsProfileService.instance.remainingMs = minutes == null ? null : minutes * 60000;
        _warning = null;
        _blocked = false;
        _loading = false;
      });
    } finally {
      _pinOpen = false;
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    KidsProfileService.instance.removeListener(_policyChanged);
    WidgetsBinding.instance.removeObserver(this);
    _unlockFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final limited = widget.profileId != null && KidsProfileService.instance.isKids(widget.profileId);
    final covered = limited && (_loading || _blocked);
    return Stack(
      children: [
        ExcludeSemantics(
          excluding: covered,
          child: ExcludeFocus(excluding: covered, child: widget.child),
        ),
        if (limited && !covered && _warning != null)
          Positioned(
            top: 12,
            right: 12,
            child: IgnorePointer(
              child: SafeArea(
                child: Material(
                  color: const Color(0xff10233b),
                  borderRadius: BorderRadius.circular(20),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Semantics(
                      liveRegion: true,
                      child: Text(
                        '☾  ${t.kidsUi.minutesLeft(count: _warning!)}',
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        if (covered)
          Positioned.fill(
            child: PopScope(
              canPop: false,
              child: Material(
                color: Theme.of(context).colorScheme.surface,
                child: SafeArea(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 520),
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: _loading
                            ? const CircularProgressIndicator()
                            : SingleChildScrollView(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    TweenAnimationBuilder<double>(
                                      duration: MediaQuery.disableAnimationsOf(context)
                                          ? Duration.zero
                                          : const Duration(milliseconds: 700),
                                      tween: Tween(begin: 0.0, end: 1.0),
                                      builder: (context, value, child) => Transform.translate(
                                        offset: Offset(0, 12 * (1 - value)),
                                        child: Opacity(opacity: value, child: child),
                                      ),
                                      child: KidsAvatar(
                                        avatar: KidsProfileService.instance.avatarFor(widget.profileId!),
                                        size: 86,
                                        outfit: _bedtime
                                            ? 'Pyjamas'
                                            : KidsProfileService.instance.outfitFor(widget.profileId!),
                                        dye: KidsProfileService.instance.dyeFor(widget.profileId!),
                                      ),
                                    ),
                                    if (_bedtime)
                                      Text(
                                        '${t.kidsUi.labelGoodnight} ☾',
                                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
                                      ),
                                    const SizedBox(height: 20),
                                    Text(
                                      _bedtime ? t.kids.bedtimeReached : t.kids.timeLimitReached,
                                      textAlign: TextAlign.center,
                                      style: Theme.of(context).textTheme.headlineSmall,
                                    ),
                                    const SizedBox(height: 12),
                                    Text(
                                      KidsProfileService.instance.parentPinOptedOut
                                          ? t.kids.timeLimitNoPinHint
                                          : t.kids.timeLimitParentHint,
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(height: 24),
                                    if (!KidsProfileService.instance.parentPinOptedOut) ...[
                                      FilledButton(
                                        focusNode: _unlockFocus,
                                        onPressed: _unlock,
                                        child: Text(t.kids.parentUnlock),
                                      ),
                                      if (PlaybackCoordinator.instance.currentEpisode != null)
                                        TextButton(
                                          onPressed: () => _unlock(0),
                                          child: Text(t.kidsUi.labelFinishThisEpisode),
                                        ),
                                      Wrap(
                                        children: [
                                          for (final minutes in [10, 15, 30])
                                            TextButton(
                                              onPressed: () => _unlock(minutes),
                                              child: Text('+ ${t.kidsUi.minutesShort(count: minutes)}'),
                                            ),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                    ],
                                    TextButton(
                                      focusNode: KidsProfileService.instance.parentPinOptedOut ? _unlockFocus : null,
                                      onPressed: () => Navigator.of(
                                        context,
                                        rootNavigator: true,
                                      ).push(MaterialPageRoute<void>(builder: (_) => const ProfileSwitchScreen())),
                                      child: Text(t.kids.switchProfile),
                                    ),
                                  ],
                                ),
                              ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

part of '../../video_player_screen.dart';

extension _VideoPlayerPlaybackPromptMethods on VideoPlayerScreenState {
  void _updateEarlyNextPrompt(Duration position, Duration duration, SettingsService settings) {
    if (!mounted ||
        _shuttingDown ||
        widget.isLive ||
        !_currentMetadata.isEpisode ||
        duration.inMilliseconds <= 0 ||
        !_firstFrame.uiReady.value)
      return;
    final end = duration.inMilliseconds;
    final credits = _episode.creditsStartMs;
    final threshold = credits != null && credits > 0 && credits < end ? credits : (end - 30000).clamp(0, end);
    final pos = position.inMilliseconds;
    if (pos < threshold - 5000) {
      if (_episode.earlyPrompt) {
        _episode.autoPlayTimer?.cancel();
        _unfocusPlayNextPrompt();
        _setPlayerState(() {
          _episode.earlyPrompt = false;
          _episode.showPlayNextDialog = false;
        });
      }
      _episode.earlyPromptDismissed = false;
      return;
    }
    if (pos < threshold ||
        pos >= end ||
        !settings.read(SettingsService.showEarlyNextEpisode) ||
        _episode.earlyPromptDismissed ||
        _episode.showPlayNextDialog ||
        _episode.isLoadingNext ||
        _episode.completionLatch.triggered ||
        _episode.next == null ||
        !_episode.next!.isEpisode ||
        !_canNavigateMediaItems() ||
        _showStillWatchingPrompt ||
        widget.singleStory ||
        SleepTimerService().isEndOfVideoMode ||
        _watchTogetherRoom() != null ||
        PipService().isPipActive.value ||
        (_progressTracker?.stoppedByServer ?? false) ||
        !(player?.state.playing ?? false))
      return;
    final autoplay =
        (KidsProfileService.instance.permitsAutoplay && settings.read(SettingsService.autoPlayNextEpisode));
    final seconds = settings.read(SettingsService.playNextCountdown);
    _setPlayerState(() {
      _episode.earlyPrompt = true;
      _episode.showPlayNextDialog = true;
      // A zero preference still shows the early card and advances at EOF.
      _episode.autoPlayCountdown.value = autoplay ? (seconds == 0 ? -1 : seconds) : -1;
    });
    if (PlatformDetector.isTV() &&
        !_chromeController.controlsVisible &&
        InputModeTracker.isKeyboardMode(context, listen: false)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _episode.earlyPrompt && _episode.showPlayNextDialog) {
          _playNextConfirmFocusNode.requestFocus();
        }
      });
    }
    if (autoplay && seconds > 0) _startAutoPlayTimer();
  }

  void _onVideoCompleted(bool completed, {bool skipAutoPlayCountdown = false}) async {
    if (!completed) return;
    // Live TV streams are continuous — ignore transient EOF events while an
    // HLS playlist refreshes or crosses a discontinuity.
    if (widget.isLive) {
      _logVideoCompleted('live');
      return;
    }
    // Ignore spurious EOF from the old file during an in-place media-source
    // transition (episode swap, transcode restart, channel switch).
    if (_transitionGate.transition != PlaybackTransition.idle) {
      _logVideoCompleted('transition=${_transitionGate.transition.name}');
      return;
    }
    if (_episode.isResolvingCompletionAdjacency) {
      _logVideoCompleted('resolvingAdjacency');
      return;
    }

    // mpv does not flip the `pause` property on EOF, so _onPlayingStateChanged
    // never fires false. Normalize all playback-dependent state.
    unawaited(_wakelockController.setEnabled(false));
    // A known, positive duration stands in for the EOF position everywhere
    // below — the position stream can stop a beat short of it on EOF.
    final duration = switch (player?.state.duration) {
      final value? when value.inMilliseconds > 0 => value,
      _ => null,
    };
    unawaited(_sendStoppedProgressOnce(positionOverride: duration));
    // The launch receipt is not ended here: the session may go on to the next
    // episode in place, and a receipt marked `completed` now would report the
    // finished item while the next one plays. It reads the live EOF state
    // meanwhile and ends `completed` from _retireLaunchObserver when the
    // screen leaves on this item.
    _mediaControls.pushPlaybackState();
    // The item finished, so real-time trackers get a terminal report now rather
    // than whenever the screen happens to tear down: a completion prompt or
    // end-of-video sleep timer can leave it open for minutes, and until then
    // the service would still show the item as playing. Seed the known duration
    // first. A later dispose or in-place reload finds no context and does
    // nothing.
    if (duration != null) {
      TrackerCoordinator.instance.updatePosition(duration);
    }
    unawaited(TrackerCoordinator.instance.stopPlayback());
    if (_autoPipEnabled) {
      unawaited(_updateAutoPipState(isPlaying: false));
    }

    // End-of-video sleep timer takes precedence over autoplay / next-episode
    // dialogs: the user explicitly asked to stop after this item.
    final sleepTimerService = SleepTimerService();
    if (sleepTimerService.isEndOfVideoMode && !_episode.completionLatch.triggered) {
      _logVideoCompleted('sleepTimer');
      _episode.completionLatch.latch();
      sleepTimerService.notifyVideoCompleted();
      return;
    }
    if (widget.singleStory) {
      if (!_episode.completionLatch.triggered) {
        _episode.completionLatch.latch();
        unawaited(_handleBackButton());
      }
      return;
    }
    if (_episode.earlyPromptDismissed) {
      if (!_episode.completionLatch.triggered) _episode.completionLatch.latch();
      return;
    }
    if (_episode.earlyPrompt && _episode.showPlayNextDialog) {
      if (!_episode.completionLatch.triggered) _episode.completionLatch.latch();
      if ((KidsProfileService.instance.permitsAutoplay &&
              SettingsService.instance.read(SettingsService.autoPlayNextEpisode)) &&
          SettingsService.instance.read(SettingsService.playNextCountdown) == 0 &&
          !(_progressTracker?.stoppedByServer ?? false)) {
        unawaited(_playNext());
      }
      return;
    }
    if (!_canNavigateMediaItems()) {
      _logVideoCompleted('cannotNavigate');
      if (!_episode.completionLatch.triggered) _episode.completionLatch.latch();
      return;
    }

    var navigationAction = completionNavigationAction(
      hasNext: _episode.next != null,
      adjacentStatus: _episode.nextStatus,
    );
    if (navigationAction == CompletionNavigationAction.retryAdjacent) {
      _logVideoCompleted('action=retryAdjacent');
      _episode.isResolvingCompletionAdjacency = true;
      try {
        await _loadAdjacentEpisodes();
      } finally {
        _episode.isResolvingCompletionAdjacency = false;
      }
      if (!mounted) return;
      navigationAction = completionNavigationAction(
        hasNext: _episode.next != null,
        adjacentStatus: _episode.nextStatus,
      );
      if (navigationAction == CompletionNavigationAction.retryAdjacent) {
        _logVideoCompleted('action=retryAdjacent latched');
        _episode.completionLatch.latch();
        showGlobalErrorDialog(t.messages.errorLoadingSeries);
        return;
      }
    }

    if (navigationAction == CompletionNavigationAction.presentNext &&
        !_episode.showPlayNextDialog &&
        !_showStillWatchingPrompt &&
        !_episode.completionLatch.triggered) {
      _episode.completionLatch.latch();

      // The server ended this item's session (a Plex admin stop) and nobody
      // has touched playback since: the buffered item was allowed to finish,
      // but starting the next one on the viewer's behalf is not. The prompt
      // waits for a person instead of counting down.
      final serverStopped = _progressTracker?.stoppedByServer ?? false;

      // PiP: skip dialog (user can't interact), auto-play immediately
      if (PipService().isPipActive.value && !serverStopped && KidsProfileService.instance.permitsAutoplay) {
        _logVideoCompleted('action=presentNext pip');
        unawaited(_playNext());
        return;
      }

      // Capture keyboard mode before async gap
      final isKeyboardMode = PlatformDetector.isTV() && InputModeTracker.isKeyboardMode(context, listen: false);

      final settings = await SettingsService.getInstance();
      if (!mounted) return;
      final autoPlayEnabled =
          !serverStopped &&
          (KidsProfileService.instance.permitsAutoplay && settings.read(SettingsService.autoPlayNextEpisode));
      final countdownSeconds = settings.read(SettingsService.playNextCountdown);

      // A zero countdown behaves like the PiP path above: no prompt,
      // straight into the next episode.
      if (autoPlayEnabled && (skipAutoPlayCountdown || countdownSeconds == 0)) {
        _logVideoCompleted('action=presentNext autoplay');
        unawaited(_playNext());
        return;
      }

      _logVideoCompleted(serverStopped ? 'action=presentNext prompt serverStopped' : 'action=presentNext prompt');
      _setPlayerState(() {
        _episode.showPlayNextDialog = true;
        _episode.autoPlayCountdown.value = autoPlayEnabled ? countdownSeconds : -1;
      });

      // Auto-focus Play Next button on TV when dialog appears (only in keyboard/TV mode)
      if (isKeyboardMode) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            _playNextConfirmFocusNode.requestFocus();
          }
        });
      }

      if (autoPlayEnabled) {
        _startAutoPlayTimer();
      }
    } else if (navigationAction == CompletionNavigationAction.exit && !_episode.completionLatch.triggered) {
      _logVideoCompleted('action=exit');
      _episode.completionLatch.latch();
      unawaited(_handleBackButton());
    } else {
      _logVideoCompleted('action=${navigationAction.name} latched');
    }
  }

  /// The completion chain used to run silently; one line per accepted EOF
  /// names what the screen decided, for field diagnosis of items that never
  /// advance or exit.
  void _logVideoCompleted(String branch) {
    final state = player?.state;
    appLogger.i(
      'Video completed: $branch '
      '(position=${state?.position.inMilliseconds}ms duration=${state?.duration.inMilliseconds}ms)',
    );
  }

  void _startAutoPlayTimer() {
    if (!_canNavigateMediaItems()) return;
    _episode.autoPlayTimer?.cancel();
    _episode.autoPlayTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      // A backgrounded app on a platform that pauses there has nobody to
      // answer the prompt, and advancing would start the next episode behind
      // the viewer's back; the countdown holds until they return.
      if (_playNextPromptBackgrounded()) return;
      if (!KidsProfileService.instance.permitsAutoplay ||
          (_episode.earlyPrompt &&
              (!SettingsService.instance.read(SettingsService.autoPlayNextEpisode) ||
                  SleepTimerService().isEndOfVideoMode ||
                  (_progressTracker?.stoppedByServer ?? false)))) {
        timer.cancel();
        _episode.autoPlayCountdown.value = -1;
        return;
      }
      if (_episode.earlyPrompt &&
          ((player?.state.buffering ?? false) ||
              (!(player?.state.playing ?? false) && !(player?.state.completed ?? false))))
        return;
      final nextCountdown = _episode.autoPlayCountdown.value - 1;
      _episode.autoPlayCountdown.value = nextCountdown;
      if (nextCountdown <= 0) {
        timer.cancel();
        _playNext();
      }
    });
  }

  /// Whether the Play Next prompt is out of the viewer's sight: the app is in
  /// the background on a platform that pauses playback there
  /// ([shouldPauseVideoForBackground]). PiP stays visible, and its own path
  /// advances without a prompt.
  bool _playNextPromptBackgrounded() {
    if (PipService().isPipActive.value) return false;
    final isAutomotive = PlatformDetector.isAutomotive();
    final state = WidgetsBinding.instance.lifecycleState;
    final backgrounded =
        state == AppLifecycleState.hidden ||
        state == AppLifecycleState.paused ||
        // A car reports its background transition as inactive (see
        // didChangeAppLifecycleState).
        (isAutomotive && state == AppLifecycleState.inactive);
    return backgrounded &&
        shouldPauseVideoForBackground(
          isHandheld: PlatformDetector.isMobile(context),
          isTv: PlatformDetector.isTV(),
          isAutomotive: isAutomotive,
        );
  }

  /// Re-present the Play Next prompt after an EOF-driven advance failed on a
  /// transient server blip.
  ///
  /// The failed reload rolled back to the finished episode's last frame, so
  /// without a prompt the screen parks black until the device sleeps — while
  /// a retry seconds later typically succeeds (skipping manually did exactly
  /// that). [playNextRetryPresentation] owns the decision: only EOF-driven
  /// advances that failed with [PlaybackFailureReason.serverUnavailable]
  /// qualify, the auto-play countdown re-fires [_playNext] up to
  /// [maxPlayNextTransientRetries] times, and after that (with auto-play
  /// off, or in a Watch Together session) the prompt waits for a manual
  /// retry.
  void _presentPlayNextRetryPrompt({required bool wasAtCompletion}) async {
    if (!mounted || !_canNavigateMediaItems()) return;
    if (_episode.isLoadingNext || _episode.showPlayNextDialog || _showStillWatchingPrompt) return;

    // Capture keyboard mode before the async gap, same as _onVideoCompleted.
    final isKeyboardMode = PlatformDetector.isTV() && InputModeTracker.isKeyboardMode(context, listen: false);
    final settings = await SettingsService.getInstance();
    if (!mounted || _episode.isLoadingNext || _episode.showPlayNextDialog) return;

    final presentation = playNextRetryPresentation(
      wasAtCompletion: wasAtCompletion,
      failureReason: _episode.lastReloadFailureReason,
      hasNext: _episode.next != null,
      autoPlayEnabled:
          (KidsProfileService.instance.permitsAutoplay && settings.read(SettingsService.autoPlayNextEpisode)),
      inWatchTogetherSession: _watchTogetherRoom() != null,
      autoRetriesUsed: _episode.playNextTransientRetryCount,
    );
    if (presentation == PlayNextRetryPresentation.none) return;

    // The failed reload's rollback reset the latch; re-latch so a duplicate
    // EOF signal from the parked stream cannot stack a second prompt on top.
    if (!_episode.completionLatch.triggered) _episode.completionLatch.latch();

    final countdown = presentation == PlayNextRetryPresentation.countdown;
    if (countdown) _episode.playNextTransientRetryCount++;

    _setPlayerState(() {
      _episode.showPlayNextDialog = true;
      // Deliberately not [SettingsService.playNextCountdown]: this countdown
      // spaces transient-failure retries (see completion_latch.dart), so a
      // user preference of 0 must not collapse it into a hot retry loop.
      _episode.autoPlayCountdown.value = countdown ? 5 : -1;
    });

    if (isKeyboardMode) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _playNextConfirmFocusNode.requestFocus();
      });
    }

    if (countdown) _startAutoPlayTimer();
  }

  /// Put the Play Next prompt back after a reload of the same item cleared it
  /// (TV background suspend restore), resuming its countdown where it held;
  /// a countdown of -1 means auto-play was off and the prompt waits.
  Future<void> _restorePlayNextPrompt({required int countdown}) async {
    if (!mounted || !_canNavigateMediaItems()) return;
    if (_episode.isLoadingNext || _episode.showPlayNextDialog || _showStillWatchingPrompt) return;

    // The restored stream sits at the finished episode's end; its EOF must
    // not raise a second prompt while this one is being put back.
    if (!_episode.completionLatch.triggered) _episode.completionLatch.latch();

    // The reload dropped the adjacent episodes and re-resolves them in the
    // background; the prompt needs its target now.
    if (_episode.next == null) {
      final metadata = _currentMetadata;
      await _loadAdjacentEpisodes(metadata: metadata);
      if (!mounted || _currentMetadata != metadata) return;
    }
    if (_episode.isLoadingNext || _episode.showPlayNextDialog || _showStillWatchingPrompt) return;
    if (_episode.next == null) {
      // Nothing to advance to after all: hand the parked end back to the
      // ordinary completion flow, which retries or exits.
      _episode.completionLatch.reset();
      return;
    }

    final remaining = countdown == 0 ? 1 : countdown;
    _setPlayerState(() {
      _episode.showPlayNextDialog = true;
      _episode.autoPlayCountdown.value = remaining;
    });

    if (PlatformDetector.isTV() && InputModeTracker.isKeyboardMode(context, listen: false)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _playNextConfirmFocusNode.requestFocus();
      });
    }

    if (remaining > 0) _startAutoPlayTimer();
  }

  void _cancelAutoPlay() {
    if (_shuttingDown) return;
    _episode.autoPlayTimer?.cancel();
    if (_episode.earlyPrompt) _episode.earlyPromptDismissed = true;
    _episode.earlyPrompt = false;
    _unfocusPlayNextPrompt();
    _progressTracker?.resumeAfterStoppedReport();
    // Keep the latch set while playback is still parked at EOF, so duplicate
    // completed signals cannot re-open this prompt. It is re-armed once playback
    // seeks back clear of the end region (see the position listener) or new media loads.
    _setPlayerState(() {
      _episode.showPlayNextDialog = false;
    });
  }

  void _dismissPlaybackPromptForBack() {
    if (_episode.showPlayNextDialog) {
      _cancelAutoPlay();
      return;
    }
    if (_showStillWatchingPrompt) {
      _dismissStillWatching();
    }
  }

  /// Re-arm the end-of-video latch so Play Next can fire again. Callers
  /// decide *when* it is safe to re-arm (media reloaded, or playback moved
  /// back out of the end region); the latch itself refuses while a prompt
  /// or countdown is active.
  void _rearmCompletionLatch() {
    _episode.completionLatch.rearmIfClear(
      promptVisible: _episode.showPlayNextDialog,
      countdownActive: _episode.autoPlayTimer?.isActive == true,
    );
  }

  void _showStillWatchingDialog() {
    // Don't show if auto-play dialog is already visible
    if (_episode.showPlayNextDialog) return;

    final isKeyboardMode = PlatformDetector.isTV() && InputModeTracker.isKeyboardMode(context, listen: false);

    _setPlayerState(() {
      _showStillWatchingPrompt = true;
      _stillWatchingCountdown.value = 30;
    });

    if (isKeyboardMode) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _stillWatchingContinueFocusNode.requestFocus();
      });
    }

    _stillWatchingTimer?.cancel();
    _stillWatchingTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      final nextCountdown = _stillWatchingCountdown.value - 1;
      _stillWatchingCountdown.value = nextCountdown;
      if (nextCountdown <= 0) {
        timer.cancel();
        _onStillWatchingTimeout();
      }
    });
  }

  void _onStillWatchingTimeout() {
    _unfocusStillWatchingPrompt();
    final currentPlayer = player;
    if (currentPlayer != null) {
      _dispatchPlaybackIntent(_pauseWithPlaybackIntent(currentPlayer), source: 'Still watching');
    }
    _setPlayerState(() {
      _showStillWatchingPrompt = false;
    });
  }

  void _onStillWatchingContinue() {
    _stillWatchingTimer?.cancel();
    _unfocusStillWatchingPrompt();
    SleepTimerService().restartTimer();
    _setPlayerState(() {
      _showStillWatchingPrompt = false;
    });
  }

  void _onStillWatchingPause() {
    _stillWatchingTimer?.cancel();
    _unfocusStillWatchingPrompt();
    final currentPlayer = player;
    if (currentPlayer != null) {
      _dispatchPlaybackIntent(_pauseWithPlaybackIntent(currentPlayer), source: 'Still watching');
    }
    _setPlayerState(() {
      _showStillWatchingPrompt = false;
    });
  }

  void _dismissStillWatching() {
    _stillWatchingTimer?.cancel();
    if (_showStillWatchingPrompt) {
      _unfocusStillWatchingPrompt();
      // Back or a next-episode action on the visible prompt is the same
      // "still watching" acknowledgement as Continue: re-arm the sleep timer.
      // Guarded on prompt visibility — ordinary navigation also dismisses
      // here and must leave an armed timer untouched.
      SleepTimerService().restartTimer();
      _setPlayerState(() {
        _showStillWatchingPrompt = false;
      });
    }
  }

  void _unfocusPlayNextPrompt() {
    _playNextCancelFocusNode.unfocus();
    _playNextConfirmFocusNode.unfocus();
  }

  void _unfocusStillWatchingPrompt() {
    _stillWatchingPauseFocusNode.unfocus();
    _stillWatchingContinueFocusNode.unfocus();
  }
}

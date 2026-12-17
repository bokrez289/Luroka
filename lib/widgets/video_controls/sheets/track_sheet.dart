import 'dart:async';

import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../media/media_source_info.dart';
import '../../../mpv/mpv.dart';
import '../../../services/playback_subtitle_resolver.dart';
import '../../../services/subtitle_style_service.dart';
import '../../../services/settings_service.dart';
import '../../../screens/settings/subtitle_styling_screen.dart';
import '../../../i18n/strings.g.dart';
import '../../../utils/track_label_builder.dart';
import '../../../widgets/app_icon.dart';
import '../../../widgets/focusable_list_tile.dart';
import '../../../focus/focusable_button.dart';
import '../../../widgets/overlay_sheet.dart';
import 'base_video_control_sheet.dart';
import 'sheet_selection_column.dart';
import 'sheet_split_columns.dart';
import 'subtitle_search_sheet.dart';
import 'player_sync_bar.dart';
import 'tv_player_drawer.dart';
import '../widgets/tv_playback_layout.dart';
import '../models/track_controls_state.dart';
import '../helpers/track_filter_helper.dart';
import '../helpers/track_selection_helper.dart';

/// Combined bottom sheet for selecting audio and subtitle tracks side-by-side.
enum TrackSheetMode { combined, audio, subtitles, tvDrawer }

class TrackSheet extends StatelessWidget {
  final Player player;
  final TrackControlsState trackControlsState;
  final TrackSheetMode mode;
  final bool embedded;
  final bool phoneTray;
  final bool phonePopover;

  const TrackSheet({
    super.key,
    required this.player,
    required this.trackControlsState,
    this.mode = TrackSheetMode.combined,
    this.embedded = false,
    this.phoneTray = false,
    this.phonePopover = false,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<Tracks>(
      stream: player.streams.tracks,
      initialData: player.state.tracks,
      builder: (context, tracksSnapshot) {
        final tracks = tracksSnapshot.data;
        final playerAudioTracks = TrackFilterHelper.extractAndFilterTracks<AudioTrack>(tracks, (t) => t?.audio ?? []);
        final subtitleTracks = TrackFilterHelper.extractAndFilterTracks<SubtitleTrack>(
          tracks,
          (t) => t?.subtitle ?? [],
        );

        final state = trackControlsState;
        final useSourceAudio = state.canUseSourceAudio;
        final showAudio = useSourceAudio || playerAudioTracks.length >= (mode == TrackSheetMode.combined ? 2 : 1);
        final showSubtitles = state.hasSubtitleControls(tracks);

        final String title;
        final IconData icon;
        if (mode == TrackSheetMode.audio) {
          title = t.videoControls.audioLabel;
          icon = Symbols.audiotrack_rounded;
        } else if (mode == TrackSheetMode.subtitles) {
          title = t.videoControls.subtitlesLabel;
          icon = Symbols.subtitles_rounded;
        } else if (showAudio && showSubtitles) {
          title = t.videoControls.tracksButton;
          icon = Symbols.subtitles_rounded;
        } else if (showAudio) {
          title = t.videoControls.audioLabel;
          icon = Symbols.audiotrack_rounded;
        } else {
          title = t.videoControls.subtitlesLabel;
          icon = Symbols.subtitles_rounded;
        }

        final content = StreamBuilder<TrackSelection>(
          stream: player.streams.track,
          initialData: player.state.track,
          builder: (context, selSnapshot) {
            final selection = selSnapshot.data ?? player.state.track;

            final supportsSecondary = player.supportsSecondarySubtitles;

            Widget audioColumnFor(TrackSelection sel, bool showHeader) {
              if (useSourceAudio) {
                return _SourceAudioColumn(
                  tracks: state.sourceAudioTracks,
                  selectedId: state.playingSourceAudio(sel, tracks?.audio ?? const [])?.id,
                  onSelected: state.onSwitchAudioStreamId!,
                  showHeader: showHeader,
                  closeOnSelection: !embedded,
                  focusSelected: mode == TrackSheetMode.tvDrawer,
                  phoneTray: phoneTray,
                );
              }
              return _AudioColumn(
                tracks: playerAudioTracks,
                selection: sel,
                player: player,
                onTrackChanged: state.onAudioTrackChanged,
                showHeader: showHeader,
                closeOnSelection: !embedded,
                focusSelected: mode == TrackSheetMode.tvDrawer,
                phoneTray: phoneTray,
              );
            }

            Widget subtitleColumnFor(TrackSelection sel, bool showHeader) {
              if (state.canUseSourceSubtitles) {
                return _SourceSubtitleColumn(
                  tracks: state.sourceSubtitleTracks,
                  player: player,
                  trackControlsState: state,
                  selectedChoice: state.playingSourceSubtitle(sel),
                  showHeader: showHeader,
                  closeOnSelection: !embedded,
                  tvDrawer: mode == TrackSheetMode.tvDrawer,
                  phoneTray: phoneTray,
                  scrollFooter: phonePopover || embedded,
                );
              }
              return _SubtitleColumn(
                tracks: subtitleTracks,
                selection: sel,
                player: player,
                supportsSecondary: supportsSecondary,
                showHeader: showHeader,
                trackControlsState: state,
                sourceSidecars: state.directPlaySourceSidecars,
                closeOnSelection: !embedded,
                tvDrawer: mode == TrackSheetMode.tvDrawer,
                phoneTray: phoneTray,
                scrollFooter: phonePopover || embedded,
              );
            }

            if (mode == TrackSheetMode.audio) {
              return showAudio
                  ? audioColumnFor(selection, false)
                  : Padding(padding: const EdgeInsets.all(12), child: Text(t.common.notAvailable));
            }
            if (mode == TrackSheetMode.subtitles) return subtitleColumnFor(selection, false);
            if (mode == TrackSheetMode.tvDrawer) {
              return TvPlayerDrawerTabs(
                initialIndex: showAudio ? 0 : 1,
                labels: [t.videoControls.audioLabel, t.videoControls.subtitlesLabel],
                pages: [
                  showAudio ? audioColumnFor(selection, false) : Text(t.common.notAvailable),
                  subtitleColumnFor(selection, false),
                ],
              );
            }
            if (showAudio && showSubtitles) {
              if (MediaQuery.sizeOf(context).width < 600) {
                return DefaultTabController(
                  length: 2,
                  child: SizedBox(
                    height: MediaQuery.sizeOf(context).height * .58,
                    child: Column(
                      children: [
                        TabBar(
                          tabs: [
                            Tab(text: t.videoControls.audioLabel),
                            Tab(text: t.videoControls.subtitlesLabel),
                          ],
                        ),
                        Expanded(
                          child: TabBarView(
                            children: [audioColumnFor(selection, false), subtitleColumnFor(selection, false)],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }
              return SheetSplitColumns(
                start: FocusTraversalGroup(child: audioColumnFor(selection, true)),
                end: FocusTraversalGroup(child: subtitleColumnFor(selection, true)),
              );
            }

            if (showAudio) {
              return audioColumnFor(selection, false);
            }

            return subtitleColumnFor(selection, false);
          },
        );
        if (embedded) return content;
        if (mode == TrackSheetMode.tvDrawer) {
          return TvPlayerDrawer(title: t.lurokaWorkspace.audioSubtitles, child: content);
        }
        return BaseVideoControlSheet(
          title: title,
          icon: icon,
          compactPlayerSurface: true,
          phonePopover: phonePopover,
          child: content,
        );
      },
    );
  }
}

class _SourceAudioColumn extends StatelessWidget {
  final bool phoneTray;
  final List<MediaAudioTrack> tracks;
  final int? selectedId;
  final Future<void> Function(int) onSelected;
  final bool showHeader;
  final bool closeOnSelection;
  final bool focusSelected;

  const _SourceAudioColumn({
    required this.tracks,
    required this.selectedId,
    required this.onSelected,
    required this.showHeader,
    required this.closeOnSelection,
    required this.focusSelected,
    required this.phoneTray,
  });

  @override
  Widget build(BuildContext context) {
    final selectedIndex = selectedId == null ? null : tracks.indexWhere((t) => t.id == selectedId);

    return SheetSelectionColumn(
      closeOnSelection: closeOnSelection,
      headerLabel: showHeader ? t.videoControls.audioLabel : null,
      itemCount: tracks.length,
      initialIndex: selectedIndex,
      focusSelected: focusSelected,
      quickTrayTitle: phoneTray ? t.videoControls.audioLabel : null,
      quickTrayDetailsLabel: t.titlePage.more,
      itemBuilder: (context, index, scope) {
        final track = tracks[index];
        return TrackSelectionHelper.buildTrackTile(
          context: context,
          key: scope.keyFor(index),
          focusNode: scope.focusNodeFor(index),
          quickTile: scope.quickTiles,
          label: track.label,
          isSelected: track.id == selectedId,
          onTap: () => scope.runExclusive(() => onSelected(track.id)),
        );
      },
    );
  }
}

class _SourceSubtitleColumn extends StatelessWidget {
  final bool phoneTray;
  final bool scrollFooter;
  final List<MediaSubtitleTrack> tracks;
  final Player player;
  final TrackControlsState trackControlsState;

  final PlaybackSourceSubtitleChoice selectedChoice;
  final bool showHeader;
  final bool closeOnSelection;
  final bool tvDrawer;

  const _SourceSubtitleColumn({
    required this.tracks,
    required this.player,
    required this.trackControlsState,
    required this.selectedChoice,
    required this.showHeader,
    required this.closeOnSelection,
    required this.tvDrawer,
    required this.phoneTray,
    required this.scrollFooter,
  });

  @override
  Widget build(BuildContext context) {
    final selectedId = selectedChoice.sourceStreamId;
    final selectedIndex = selectedChoice.isOff ? 0 : tracks.indexWhere((t) => t.id == selectedId) + 1;

    return SheetSelectionColumn(
      closeOnSelection: closeOnSelection,
      headerLabel: showHeader ? t.videoControls.subtitlesLabel : null,
      itemCount: tracks.length + 1,
      initialIndex: selectedIndex,
      focusSelected: tvDrawer,
      quickTrayTitle: phoneTray ? t.videoControls.subtitlesLabel : null,
      quickTrayDetailsLabel: t.videoControls.subtitleOptions,
      scrollFooter: scrollFooter,
      footer: _buildSubtitleSearchFooter(context, trackControlsState, player, tvDrawer: tvDrawer),
      itemBuilder: (context, index, scope) {
        if (index == 0) {
          return TrackSelectionHelper.buildOffTile(
            context: context,
            key: scope.keyFor(index),
            focusNode: scope.focusNodeFor(index),
            quickTile: scope.quickTiles,
            isSelected: selectedChoice.isOff,
            onTap: () => scope.runExclusive(
              () => trackControlsState.onSwitchSubtitle!(const PlaybackSourceSubtitleChoice.off()),
            ),
          );
        }

        final track = tracks[index - 1];
        return TrackSelectionHelper.buildTrackTile(
          context: context,
          label: track.labelForIndex(index - 1),
          focusNode: scope.focusNodeFor(index),
          quickTile: scope.quickTiles,
          isSelected: track.id == selectedId,
          onTap: () => scope.runExclusive(
            () => trackControlsState.onSwitchSubtitle!(PlaybackSourceSubtitleChoice.source(track.id)),
          ),
        );
      },
    );
  }
}

class _AudioColumn extends StatelessWidget {
  final bool phoneTray;
  final List<AudioTrack> tracks;
  final TrackSelection selection;
  final Player player;
  final Function(AudioTrack)? onTrackChanged;
  final bool showHeader;
  final bool closeOnSelection;
  final bool focusSelected;

  const _AudioColumn({
    required this.tracks,
    required this.selection,
    required this.player,
    this.onTrackChanged,
    required this.showHeader,
    required this.closeOnSelection,
    required this.focusSelected,
    required this.phoneTray,
  });

  @override
  Widget build(BuildContext context) {
    final selectedId = selection.audio?.id ?? '';
    final selectedIndex = tracks.indexWhere((t) => t.id == selectedId);

    return SheetSelectionColumn(
      headerLabel: showHeader ? t.videoControls.audioLabel : null,
      itemCount: tracks.length,
      initialIndex: selectedIndex,
      focusSelected: focusSelected,
      quickTrayTitle: phoneTray ? t.videoControls.audioLabel : null,
      quickTrayDetailsLabel: t.titlePage.more,
      itemBuilder: (context, index, scope) {
        final track = tracks[index];
        final label = TrackLabelBuilder.audioLabel(
          title: track.title,
          language: track.language,
          codec: track.codec,
          codecProfile: track.codecProfile,
          channels: track.channelsCount,
          index: index,
        );
        return TrackSelectionHelper.buildTrackTile(
          context: context,
          key: scope.keyFor(index),
          focusNode: scope.focusNodeFor(index),
          quickTile: scope.quickTiles,
          label: label,
          isSelected: track.id == selectedId,
          onTap: () {
            player.selectAudioTrack(track);
            onTrackChanged?.call(track);
            if (closeOnSelection) OverlaySheetController.of(context).close();
          },
        );
      },
    );
  }
}

class _SubtitleColumn extends StatelessWidget {
  final bool phoneTray;
  final bool scrollFooter;
  final List<SubtitleTrack> tracks;
  final TrackSelection selection;
  final Player player;
  final bool supportsSecondary;
  final bool showHeader;
  final TrackControlsState trackControlsState;
  final List<MediaSubtitleTrack> sourceSidecars;
  final bool closeOnSelection;
  final bool tvDrawer;

  const _SubtitleColumn({
    required this.tracks,
    required this.selection,
    required this.player,
    this.supportsSecondary = false,
    required this.showHeader,
    required this.trackControlsState,
    this.sourceSidecars = const [],
    required this.closeOnSelection,
    required this.tvDrawer,
    required this.phoneTray,
    required this.scrollFooter,
  });

  @override
  Widget build(BuildContext context) {
    final selectedSub = selection.subtitle;
    final secondarySub = selection.secondarySubtitle;
    final isOffSelected = selectedSub == null || selectedSub.id == 'no';
    final hasSecondary = supportsSecondary && secondarySub != null;
    final selectedSourceId = trackControlsState.selectedSubtitleChoice?.sourceStreamId;
    final selectedSecondarySourceId = trackControlsState.selectedSecondarySubtitleStreamId;
    final attachedSourceSidecarIds = <int>{};
    for (final sidecar in trackControlsState.sourceSubtitleSidecars) {
      final sourceStreamId = sidecar.sourceStreamId;
      final uri = sidecar.track.uri;
      if (sourceStreamId == null || uri == null) continue;
      if (tracks.any((track) => track.isExternal && track.uri == uri)) {
        attachedSourceSidecarIds.add(sourceStreamId);
      }
    }
    final unloadedSourceSidecars = sourceSidecars
        .where(
          (track) =>
              !attachedSourceSidecarIds.contains(track.id) &&
              track.id != selectedSourceId &&
              track.id != selectedSecondarySourceId,
        )
        .toList(growable: false);

    // +1 for "Off". Source sidecars represented by native external tracks,
    // plus active source IDs awaiting native discovery, are not appended.
    final itemCount = tracks.length + unloadedSourceSidecars.length + 1;

    final selectedIndex = isOffSelected ? null : tracks.indexWhere((t) => t.id == selectedSub.id) + 1;

    return SheetSelectionColumn(
      closeOnSelection: closeOnSelection,
      headerLabel: showHeader ? t.videoControls.subtitlesLabel : null,
      itemCount: itemCount,
      initialIndex: selectedIndex,
      focusSelected: tvDrawer,
      quickTrayTitle: phoneTray ? t.videoControls.subtitlesLabel : null,
      quickTrayDetailsLabel: t.videoControls.subtitleOptions,
      scrollFooter: scrollFooter,
      footer: _buildSubtitleSearchFooter(context, trackControlsState, player, tvDrawer: tvDrawer),
      itemBuilder: (context, index, scope) {
        if (index == 0) {
          return TrackSelectionHelper.buildOffTile(
            context: context,
            key: scope.keyFor(index),
            focusNode: scope.focusNodeFor(index),
            quickTile: scope.quickTiles,
            isSelected: isOffSelected,
            onTap: () {
              // Turning off primary also clears secondary
              if (hasSecondary) {
                player.selectSecondarySubtitleTrack(SubtitleTrack.off);
                trackControlsState.onSecondarySubtitleTrackChanged?.call(SubtitleTrack.off);
              }
              player.selectSubtitleTrack(SubtitleTrack.off);
              trackControlsState.onSubtitleTrackChanged?.call(SubtitleTrack.off);
              if (closeOnSelection) OverlaySheetController.of(context).close();
            },
            onLongPress: supportsSecondary && hasSecondary
                ? () {
                    player.selectSecondarySubtitleTrack(SubtitleTrack.off);
                    trackControlsState.onSecondarySubtitleTrackChanged?.call(SubtitleTrack.off);
                  }
                : null,
            onSecondaryTap: supportsSecondary && hasSecondary
                ? () {
                    player.selectSecondarySubtitleTrack(SubtitleTrack.off);
                    trackControlsState.onSecondarySubtitleTrackChanged?.call(SubtitleTrack.off);
                  }
                : null,
          );
        }

        final trackIndex = index - 1;
        if (trackIndex >= tracks.length) {
          final sourceIndex = trackIndex - tracks.length;
          final sourceTrack = unloadedSourceSidecars[sourceIndex];
          return TrackSelectionHelper.buildTrackTile(
            context: context,
            label: sourceTrack.labelForIndex(trackIndex),
            quickTile: scope.quickTiles,
            isSelected: false,
            onTap: () => scope.runExclusive(
              () => trackControlsState.onSwitchSubtitle!(PlaybackSourceSubtitleChoice.source(sourceTrack.id)),
            ),
          );
        }

        final track = tracks[trackIndex];
        final isPrimary = !isOffSelected && track.id == selectedSub.id;
        final isSecondary = hasSecondary && track.id == secondarySub.id;
        final label = TrackLabelBuilder.subtitleLabel(
          title: track.title,
          language: track.language,
          codec: track.codec,
          forced: track.isForced,
          index: trackIndex,
        );

        Widget? badge;
        if (supportsSecondary && hasSecondary) {
          if (isPrimary) {
            badge = TrackSelectionHelper.buildTrackBadge(context, 1);
          } else if (isSecondary) {
            badge = TrackSelectionHelper.buildTrackBadge(context, 2);
          }
        }

        return TrackSelectionHelper.buildTrackTile(
          context: context,
          label: label,
          focusNode: scope.focusNodeFor(index),
          quickTile: scope.quickTiles,
          isSelected: isPrimary,
          badge: badge,
          onTap: () {
            // If tapping a track that is currently the secondary, clear secondary first
            if (isSecondary) {
              player.selectSecondarySubtitleTrack(SubtitleTrack.off);
              trackControlsState.onSecondarySubtitleTrackChanged?.call(SubtitleTrack.off);
            }
            player.selectSubtitleTrack(track);
            trackControlsState.onSubtitleTrackChanged?.call(track);
            if (closeOnSelection) OverlaySheetController.of(context).close();
          },
          onLongPress: supportsSecondary
              ? () {
                  if (isSecondary) {
                    // Already secondary — clear it
                    player.selectSecondarySubtitleTrack(SubtitleTrack.off);
                    trackControlsState.onSecondarySubtitleTrackChanged?.call(SubtitleTrack.off);
                  } else if (!isPrimary) {
                    // Set as secondary (don't close sheet so user sees badge update)
                    player.selectSecondarySubtitleTrack(track);
                    trackControlsState.onSecondarySubtitleTrackChanged?.call(track);
                  }
                }
              : null,
          onSecondaryTap: supportsSecondary
              ? () {
                  if (isSecondary) {
                    player.selectSecondarySubtitleTrack(SubtitleTrack.off);
                    trackControlsState.onSecondarySubtitleTrackChanged?.call(SubtitleTrack.off);
                  } else if (!isPrimary) {
                    player.selectSecondarySubtitleTrack(track);
                    trackControlsState.onSecondarySubtitleTrackChanged?.call(track);
                  }
                }
              : null,
        );
      },
    );
  }
}

List<Widget> _buildSubtitleSearchFooter(
  BuildContext context,
  TrackControlsState state,
  Player player, {
  required bool tvDrawer,
}) {
  void openSubtitles({bool uploadOnly = false}) {
    OverlaySheetController.of(context).push(
      builder: (_) => SubtitleSearchSheet(
        uploadOnly: uploadOnly,
        ratingKey: state.ratingKey,
        serverId: state.serverId!,
        mediaSourceId: state.mediaSourceId,
        mediaTitle: state.mediaTitle,
        onSubtitleDownloaded: state.onSubtitleDownloaded,
        onSubtitleDownloadedWithBaseline: state.onSubtitleDownloadedWithBaseline,
      ),
    );
  }

  void openStyling() {
    final positionLimit = tvDrawer ? tvPlaybackSubtitlePositionLimit(context) : null;
    OverlaySheetController.of(context).push(
      builder: (_) => SubtitleStylingScreen(
        embedded: true,
        onChanged: () => applyPlaybackSubtitleStyle(player, SettingsService.instance, positionLimit: positionLimit),
      ),
    );
  }

  Widget action(IconData icon, String label, VoidCallback callback) => tvDrawer
      ? FocusableListTile(leading: AppIcon(icon), title: Text(label), onTap: callback)
      : FocusableButton(
          borderRadius: 10,
          onPressed: callback,
          child: TextButton.icon(
            onPressed: callback,
            icon: AppIcon(icon, size: 18),
            label: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              minimumSize: const Size(0, 44),
              visualDensity: VisualDensity.compact,
            ),
          ),
        );
  final actions = [
    if (state.canUploadSubtitles)
      action(Icons.upload_file_rounded, t.subtitleUpload.chooseFile, () => openSubtitles(uploadOnly: true)),
    if (state.canSearchSubtitles)
      action(Symbols.search_rounded, t.videoControls.searchSubtitles, () => openSubtitles()),
    action(
      Symbols.sync_rounded,
      t.videoSettings.subtitleSync,
      () => showPlayerSyncBar(context, player, state, isSubtitle: true, inDrawer: tvDrawer),
    ),
    action(Symbols.tune_rounded, t.screens.subtitleStyling, openStyling),
  ];
  if (tvDrawer) {
    return [
      const Divider(),
      FocusableListTile(
        title: Text(t.videoControls.subtitleOptions),
        trailing: const Icon(Symbols.chevron_right_rounded),
        onTap: () => OverlaySheetController.of(context).push<void>(
          builder: (_) => TvPlayerDrawer(
            title: t.videoControls.subtitleOptions,
            child: ListView(children: actions),
          ),
        ),
      ),
    ];
  }
  return [
    Padding(
      padding: const EdgeInsets.fromLTRB(8, 4, 8, 8),
      child: Wrap(alignment: WrapAlignment.center, spacing: 8, children: actions),
    ),
  ];
}

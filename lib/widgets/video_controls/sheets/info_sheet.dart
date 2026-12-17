import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../i18n/strings.g.dart';
import '../../../focus/transport_keys.dart';
import '../../../focus/focusable_button.dart';
import '../../../focus/focusable_wrapper.dart';
import '../../../focus/key_event_utils.dart';
import '../../../media/ids.dart';
import '../../../media/media_item.dart';
import '../../../media/media_item_labels.dart';
import '../../../media/media_item_types.dart';
import '../../../media/media_role.dart';
import '../../../services/settings_service.dart';
import '../../../mpv/mpv.dart';
import '../../../theme/mono_tokens.dart';
import '../../../utils/content_utils.dart';
import '../../../utils/formatters.dart';
import '../../../utils/media_image_helper.dart';
import '../../../utils/platform_detector.dart';
import '../../../utils/provider_extensions.dart';
import '../../../utils/media_navigation_helper.dart';
import '../../../utils/error_dialog.dart';
import '../../../utils/app_logger.dart';
import '../../../widgets/cast_member_strip.dart';
import '../../../widgets/fitted_metadata_line.dart';
import '../../../widgets/fitting_title_text.dart';
import '../../../widgets/media_rating_badge.dart';
import '../../../widgets/settings_builder.dart';
import '../../optimized_media_image.dart';
import '../../overlay_sheet.dart';
import '../widgets/play_pause_stream_builder.dart';
import '../widgets/player_time_rail.dart';
import 'base_video_control_sheet.dart';
import 'player_file_info_page.dart';

/// Read-only details for the item currently playing — the detail page's
/// headline facts (title, year/runtime/certification/scores, genres,
/// synopsis, cast) without leaving playback. Selecting a cast member pauses
/// playback before opening their profile; returning leaves the player paused.
///
/// Sections the playing item's metadata cannot fill are omitted rather than
/// shown empty, and an unwatched episode's synopsis respects the viewer's
/// spoiler preference.
class MediaInfoSheet extends StatefulWidget {
  final MediaItem item;
  final Player? player;
  final bool canControl;
  final Future<void> Function(TransportCommand command)? onPlayPauseRequested;
  final bool cinematic;
  final bool isLive;
  final String? playbackMethodLabel;
  @visibleForTesting
  final Future<void> Function(BuildContext context, MediaRole role, MediaItem item)? openPerson;

  const MediaInfoSheet({
    super.key,
    required this.item,
    this.player,
    this.canControl = true,
    this.onPlayPauseRequested,
    this.cinematic = false,
    this.isLive = false,
    this.playbackMethodLabel,
    this.openPerson,
  });

  @override
  State<MediaInfoSheet> createState() => _MediaInfoSheetState();
}

class _MediaInfoSheetState extends State<MediaInfoSheet> {
  final _scroll = ScrollController();
  final _bodyFocus = FocusNode(debugLabel: 'player_info_body');
  final _backFocus = FocusNode(debugLabel: 'player_info_back');
  final _fileFocus = FocusNode(debugLabel: 'player_info_file');
  final _readFocus = FocusNode(debugLabel: 'player_info_read');
  bool _expanded = false;
  final _castKey = GlobalKey<CastMemberStripState>();
  bool _openingPerson = false;
  List<MediaRole>? _loadedRoles;
  bool _requestedRoles = false;
  MediaItem get item => widget.item;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadRoles();
  }

  void _loadRoles() {
    if (_requestedRoles || (item.roles?.isNotEmpty ?? false)) return;
    final client = context.tryGetMediaClientForServer(serverIdOrNull(item.serverId));
    if (client == null) return;
    _requestedRoles = true;
    final current = item.globalKey;
    unawaited(() async {
      try {
        final details = await client.fetchItem(item.id);
        if (mounted && widget.item.globalKey == current && details?.roles?.isNotEmpty == true) {
          setState(() => _loadedRoles = details!.roles);
        }
      } catch (_) {
        // Details remain usable if cast metadata is unavailable.
      }
    }());
  }

  @override
  void didUpdateWidget(MediaInfoSheet oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.item.globalKey != item.globalKey) {
      _expanded = false;
      _loadedRoles = null;
      _requestedRoles = false;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _loadRoles();
      });
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    _bodyFocus.dispose();
    _backFocus.dispose();
    _fileFocus.dispose();
    _readFocus.dispose();
    super.dispose();
  }

  KeyEventResult _handleScrollKey(FocusNode node, KeyEvent event) {
    if (!PlatformDetector.isTV() || (event is! KeyDownEvent && event is! KeyRepeatEvent) || !_scroll.hasClients) {
      return KeyEventResult.ignored;
    }
    final down = event.logicalKey == LogicalKeyboardKey.arrowDown;
    final up = event.logicalKey == LogicalKeyboardKey.arrowUp;
    if (!down && !up) return KeyEventResult.ignored;
    final position = _scroll.position;
    if (down && position.pixels >= position.maxScrollExtent - 2 && _castKey.currentState != null) {
      _castKey.currentState!.requestFocus();
    } else {
      if (up && !_bodyFocus.hasPrimaryFocus) _bodyFocus.requestFocus();
      _scroll.animateTo(
        (position.pixels + (down ? 160 : -160)).clamp(position.minScrollExtent, position.maxScrollExtent),
        duration: const Duration(milliseconds: 160),
        curve: Curves.easeOut,
      );
    }
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    return SettingValueBuilder<bool>(
      pref: SettingsService.hideSpoilers,
      builder: (context, hideSpoilers, _) {
        final synopsisMasked = hideSpoilers && item.shouldHideSpoiler;
        final roles = item.roles?.isNotEmpty == true ? item.roles! : _loadedRoles ?? const <MediaRole>[];
        if (widget.cinematic) return _buildCinematic(context, synopsisMasked, roles);
        final tv = PlatformDetector.isTV();
        return BaseVideoControlSheet(
          title: t.videoControls.infoButton,
          icon: Symbols.info_rounded,
          child: Focus(
            focusNode: _bodyFocus,
            onKeyEvent: _handleScrollKey,
            child: Scrollbar(
              controller: _scroll,
              child: SingleChildScrollView(
                key: const ValueKey('player_info_scroll'),
                controller: _scroll,
                padding: EdgeInsets.fromLTRB(tv ? 28 : 20, 22, tv ? 28 : 20, 28),
                child: tv
                    ? _buildTvContent(context, synopsisMasked, roles)
                    : Column(
                        crossAxisAlignment: .start,
                        children: [
                          LayoutBuilder(
                            builder: (context, constraints) {
                              final poster = item.posterThumb();
                              final showPoster = poster != null && constraints.maxWidth >= 480;
                              return Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (showPoster) ...[
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: OptimizedMediaImage.poster(
                                        client: context.tryGetMediaClientForServer(serverIdOrNull(item.serverId)),
                                        imagePath: poster,
                                        width: 110,
                                        height: 165,
                                      ),
                                    ),
                                    const SizedBox(width: 24),
                                  ],
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        if (item.isEpisode || item.isSeason) ...[
                                          Text(
                                            formatQueueItemSubtitle(item),
                                            key: const ValueKey('player_info_context'),
                                            maxLines: 1,
                                            overflow: .ellipsis,
                                            style: TextStyle(
                                              color: tokens(context).textMuted,
                                              fontSize: 13,
                                              fontWeight: .w600,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                        ],
                                        Text(
                                          item.title ?? '',
                                          key: const ValueKey('player_info_title'),
                                          style: TextStyle(
                                            fontSize: PlatformDetector.isTV() ? 26 : 22,
                                            fontWeight: .w800,
                                            height: 1.15,
                                          ),
                                        ),
                                        if (item.tagline?.trim().isNotEmpty == true) ...[
                                          const SizedBox(height: 4),
                                          Text(
                                            item.tagline!,
                                            style: TextStyle(
                                              color: tokens(context).textMuted,
                                              fontSize: 13,
                                              fontStyle: .italic,
                                            ),
                                          ),
                                        ],
                                        _buildMetaLine(context),
                                        _buildGenresAndDirector(context),
                                      ],
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                          const SizedBox(height: 20),
                          Text(
                            synopsisMasked ? t.dashboard.spoilerHidden : _synopsis,
                            key: ValueKey(synopsisMasked ? 'player_info_synopsis_masked' : 'player_info_synopsis'),
                            style: TextStyle(color: tokens(context).textMuted, fontSize: 14, height: 1.45),
                          ),
                          if (roles.isNotEmpty) _buildCast(context, roles),
                        ],
                      ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCinematic(BuildContext context, bool masked, List<MediaRole> roles) {
    final client = context.tryGetMediaClientForServer(serverIdOrNull(item.serverId));
    final fileClient = !widget.isLive && item.kind.hasFileInfo ? client : null;
    final player = widget.player;
    final hasTransport = player != null && widget.canControl;
    final title = masked && item.isEpisode ? item.grandparentTitle ?? t.common.mediaKind.episode : item.displayTitle;
    final synopsis = masked ? t.dashboard.spoilerHidden : item.summary?.trim();
    final episode = formatSeasonEpisodeLabel(item.parentIndex, item.index);
    final rawEpisodeTitle = item.title?.trim();
    final episodeTitle =
        !masked &&
            item.isEpisode &&
            rawEpisodeTitle != null &&
            rawEpisodeTitle.isNotEmpty &&
            rawEpisodeTitle != title &&
            !RegExp(r'^Episode\s+#?\d+(?:\.\d+)?$', caseSensitive: false).hasMatch(rawEpisodeTitle)
        ? rawEpisodeTitle
        : null;
    final contextLine = toBulletedString([?episode, ?episodeTitle]);
    final sheet = OverlaySheetController.of(context);
    final artwork = (masked ? item.resolvedGrandparentBackdropPaths : item.heroBackdropPaths).firstOrNull;

    void back() => sheet.pop();
    void openFile() {
      if (fileClient == null) return;
      unawaited(
        showTvFileInfo(context, fileClient, item).whenComplete(() {
          if (mounted && _fileFocus.context != null) _fileFocus.requestFocus();
        }),
      );
    }

    return Stack(
      key: const ValueKey('tv_player_cinematic_info'),
      fit: StackFit.expand,
      children: [
        if (masked) const ColoredBox(color: Color(0xff080f1c)),
        if (artwork != null && !widget.isLive)
          ExcludeSemantics(
            child: OptimizedMediaImage(
              client: client,
              imagePath: artwork,
              imageType: ImageType.art,
              alignment: Alignment.centerRight,
              placeholder: (_, _) => const SizedBox.shrink(),
              errorWidget: (_, _, _) => const SizedBox.shrink(),
            ),
          ),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: const [Color(0xf7080f1c), Color(0xe6080f1c), Color(0x18080f1c)],
              stops: [0, _expanded ? .48 : .36, _expanded ? .72 : .61],
            ),
          ),
        ),
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0x99060b16), Colors.transparent, Colors.transparent, Color(0xfc060b16)],
              stops: [0, .18, .46, .96],
            ),
          ),
        ),
        SafeArea(
          child: LayoutBuilder(
            builder: (context, bounds) {
              final h = bounds.maxHeight;
              final width = bounds.maxWidth;
              final scale = math.min(width / 1920, h / 1080);
              final copyWidth = width * .46;
              final style = DefaultTextStyle.of(
                context,
              ).style.copyWith(color: const Color(0xffedf1f8), fontSize: 33 * scale, height: 1.43);
              final canExpand =
                  !masked &&
                  synopsis != null &&
                  synopsis.isNotEmpty &&
                  _overflowsPreview(context, synopsis, style, copyWidth);
              final reading = canExpand && _expanded;
              final actions = [
                if (hasTransport) _bodyFocus,
                if (canExpand) _readFocus,
                if (fileClient != null) _fileFocus,
              ];

              void toggle() => setState(() => _expanded = !reading);
              Widget logo(double w, double height) => Semantics(
                key: const ValueKey('player_info_title'),
                header: true,
                label: title,
                excludeSemantics: true,
                child: ClearLogoImage(
                  client: client,
                  logoPath: masked ? null : item.clearLogoPath,
                  width: math.min(w, width * .34),
                  fallbackWidth: w,
                  height: height,
                  showFallbackWhileLoading: true,
                  fallbackBuilder: (_) => FittingTitleText(
                    title,
                    minFontSize: 18 * scale,
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      fontSize: height * .85,
                      height: 1.05,
                    ),
                  ),
                ),
              );
              final episodeLine = FittingTitleText(
                contextLine,
                key: const ValueKey('player_info_context'),
                minFontSize: 24 * scale,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: (reading ? 38 : 43) * scale,
                  height: 1.18,
                  fontWeight: FontWeight.w600,
                ),
              );
              final summary = Text(
                synopsis ?? '',
                key: ValueKey(masked ? 'player_info_synopsis_masked' : 'player_info_synopsis'),
                style: reading ? style.copyWith(fontSize: 31 * scale, height: 1.38) : style,
                maxLines: reading ? null : 3,
                overflow: reading ? TextOverflow.visible : TextOverflow.ellipsis,
              );
              return Focus(
                canRequestFocus: false,
                onKeyEvent: reading ? (_, event) => handleBackKeyAction(event, toggle) : null,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * .05, vertical: h * .05),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: h * .075,
                        child: _infoHeader(scale, reading ? toggle : back, actions.firstOrNull),
                      ),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: h * .032),
                          child: reading
                              ? SizedBox(
                                  width: width * .51,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        height: h * .075,
                                        child: Row(
                                          children: [
                                            logo(width * .215, h * .075),
                                            if (contextLine.isNotEmpty) ...[
                                              VerticalDivider(
                                                color: Colors.white38,
                                                width: 74 * scale,
                                                indent: 12 * scale,
                                                endIndent: 12 * scale,
                                              ),
                                              Expanded(child: episodeLine),
                                            ],
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: h * .032),
                                      Expanded(
                                        child: ExcludeFocus(
                                          child: Scrollbar(
                                            controller: _scroll,
                                            thumbVisibility: true,
                                            child: SingleChildScrollView(
                                              key: const ValueKey('player_info_scroll'),
                                              controller: _scroll,
                                              padding: EdgeInsets.only(right: 24 * scale),
                                              child: summary,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : FittedBox(
                                  alignment: Alignment.centerLeft,
                                  fit: BoxFit.scaleDown,
                                  child: SizedBox(
                                    width: copyWidth,
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        logo(copyWidth, h * .115),
                                        if (contextLine.isNotEmpty) ...[SizedBox(height: h * .032), episodeLine],
                                        _buildMetaLine(context, scale: scale),
                                        if (synopsis?.isNotEmpty == true) ...[SizedBox(height: h * .034), summary],
                                      ],
                                    ),
                                  ),
                                ),
                        ),
                      ),
                      if (actions.isNotEmpty)
                        SizedBox(
                          height: h * .092,
                          child: FittedBox(
                            alignment: Alignment.centerLeft,
                            fit: BoxFit.scaleDown,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              spacing: 12 * scale,
                              children: [
                                if (hasTransport)
                                  PlayPauseStreamBuilder(
                                    player: player,
                                    builder: (context, playing) => _infoAction(
                                      actions,
                                      _bodyFocus,
                                      scale,
                                      playing ? Symbols.pause_rounded : Symbols.play_arrow_rounded,
                                      playing ? t.videoControls.pauseButton : t.common.resume,
                                      () {
                                        if (!playing) back();
                                        final command = playing ? TransportCommand.pause : TransportCommand.play;
                                        unawaited(
                                          widget.onPlayPauseRequested?.call(command) ??
                                              (playing ? player.pause() : player.play()),
                                        );
                                      },
                                    ),
                                  ),
                                if (canExpand)
                                  _infoAction(
                                    actions,
                                    _readFocus,
                                    scale,
                                    reading ? Icons.keyboard_arrow_up_rounded : Icons.notes_rounded,
                                    reading ? t.mobileUi.readLess : t.mobileUi.readMore,
                                    toggle,
                                  ),
                                if (fileClient != null)
                                  _infoAction(
                                    actions,
                                    _fileFocus,
                                    scale,
                                    Icons.info_outline_rounded,
                                    t.mediaMenu.fileInfo,
                                    openFile,
                                  ),
                              ],
                            ),
                          ),
                        ),
                      SizedBox(
                        height: math.max(h * .105, CastMemberStrip.inlineHeight(context)),
                        child: roles.isEmpty ? null : Center(child: _buildCast(context, roles, tv: true, inline: true)),
                      ),
                      SizedBox(
                        height: h * .075,
                        child: player != null && !widget.isLive
                            ? PlayerTimeRail(player: player, infoScale: scale)
                            : null,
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
  }

  bool _overflowsPreview(BuildContext context, String text, TextStyle style, double width) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      maxLines: 3,
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
    )..layout(maxWidth: width);
    final overflows = painter.didExceedMaxLines;
    painter.dispose();
    return overflows;
  }

  Widget _infoHeader(double scale, VoidCallback back, FocusNode? first) {
    final player = widget.player;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        ExcludeFocusTraversal(
          excluding: first == _bodyFocus,
          child: FocusableButton(
            focusNode: _backFocus,
            autofocus: first != _bodyFocus,
            onPressed: back,
            onNavigateDown: () => first != null ? first.requestFocus() : _castKey.currentState?.requestFocus(),
            child: TextButton.icon(
              onPressed: back,
              style: TextButton.styleFrom(foregroundColor: Colors.white, padding: EdgeInsets.zero),
              icon: Icon(Icons.arrow_back, size: 36 * scale),
              label: Text(t.common.back, style: TextStyle(fontSize: 29 * scale)),
            ),
          ),
        ),
        if (player != null)
          PlayPauseStreamBuilder(
            player: player,
            builder: (_, playing) => playing
                ? const SizedBox.shrink()
                : DecoratedBox(
                    decoration: BoxDecoration(
                      color: Colors.black45,
                      borderRadius: BorderRadius.circular(50),
                      border: Border.all(color: Colors.white12),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24 * scale, vertical: 11 * scale),
                      child: Row(
                        spacing: 8 * scale,
                        children: [
                          Icon(Symbols.pause_rounded, fill: 1, color: Colors.white, size: 30 * scale),
                          Text(
                            t.videoControls.playbackPaused,
                            style: TextStyle(color: Colors.white, fontSize: 26 * scale, fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                  ),
          ),
      ],
    );
  }

  Widget _infoAction(
    List<FocusNode> actions,
    FocusNode node,
    double scale,
    IconData icon,
    String label,
    VoidCallback activate,
  ) {
    final index = actions.indexOf(node);
    void move(bool down) {
      if (_scroll.hasClients) {
        final position = _scroll.position;
        final target = (position.pixels + (down ? 1 : -1) * position.viewportDimension * .8).clamp(
          0.0,
          position.maxScrollExtent,
        );
        if (target != position.pixels) {
          _scroll.jumpTo(target);
          return;
        }
      }
      if (down) {
        _castKey.currentState?.requestFocus();
      } else {
        _backFocus.requestFocus();
      }
    }

    return FocusableWrapper(
      focusNode: node,
      autofocus: node == _bodyFocus,
      onSelect: activate,
      autoScroll: false,
      disableScale: true,
      descendantsAreFocusable: false,
      borderRadius: 23 * scale,
      focusColor: const Color(0xffff9986),
      onNavigateLeft: index > 0 ? actions[index - 1].requestFocus : null,
      onNavigateRight: actions.elementAtOrNull(index + 1)?.requestFocus,
      onNavigateUp: () => move(false),
      onNavigateDown: () => move(true),
      child: Padding(
        padding: EdgeInsets.all(4 * scale),
        child: ListenableBuilder(
          listenable: node,
          builder: (_, _) => FilledButton.icon(
            onPressed: activate,
            style: FilledButton.styleFrom(
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              minimumSize: Size(0, 80 * scale),
              foregroundColor: node.hasFocus ? const Color(0xff0d1421) : Colors.white,
              backgroundColor: node.hasFocus ? Colors.white : const Color(0xda222e40),
              padding: EdgeInsets.symmetric(horizontal: 34 * scale),
              textStyle: Theme.of(
                context,
              ).textTheme.labelLarge?.copyWith(fontSize: 29 * scale, fontWeight: FontWeight.w600),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15 * scale)),
            ),
            icon: Icon(icon, size: 34 * scale, fill: node == _bodyFocus ? 1 : null),
            label: Text(label),
          ),
        ),
      ),
    );
  }

  Widget _buildTvContent(BuildContext context, bool synopsisMasked, List<MediaRole> roles) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final synopsis = item.summary?.trim();
    final showOverview = synopsisMasked || synopsis?.isNotEmpty == true;
    final contextLine = item.isEpisode || item.isSeason ? formatQueueItemSubtitle(item) : '';
    final poster = item.posterThumb();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.alphaBlend(colors.primary.withValues(alpha: .12), colors.surfaceContainerHigh),
                colors.surfaceContainerLow,
              ],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: colors.outlineVariant.withValues(alpha: .55)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final headline = Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (poster != null && constraints.maxWidth >= 440) ...[
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: OptimizedMediaImage.poster(
                          client: context.tryGetMediaClientForServer(serverIdOrNull(item.serverId)),
                          imagePath: poster,
                          width: 92,
                          height: 138,
                        ),
                      ),
                      const SizedBox(width: 18),
                    ],
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (contextLine.isNotEmpty) ...[
                            Text(
                              contextLine,
                              key: const ValueKey('player_info_context'),
                              style: theme.textTheme.labelLarge?.copyWith(color: colors.primary),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 6),
                          ],
                          Text(
                            item.displayTitle,
                            key: const ValueKey('player_info_title'),
                            style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800, height: 1.12),
                          ),
                          _buildMetaLine(context),
                          if (!synopsisMasked && item.tagline?.trim().isNotEmpty == true) ...[
                            const SizedBox(height: 8),
                            Text(
                              item.tagline!,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: colors.onSurfaceVariant,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ],
                          _buildGenresAndDirector(context),
                        ],
                      ),
                    ),
                  ],
                );
                if (!showOverview) return headline;
                final overview = Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      t.discover.overview,
                      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      synopsisMasked ? t.dashboard.spoilerHidden : synopsis!,
                      key: ValueKey(synopsisMasked ? 'player_info_synopsis_masked' : 'player_info_synopsis'),
                      style: theme.textTheme.bodyLarge?.copyWith(color: colors.onSurfaceVariant, height: 1.45),
                    ),
                  ],
                );
                return constraints.maxWidth >= 600
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(flex: 5, child: headline),
                          Container(
                            width: 1,
                            height: 72,
                            margin: const EdgeInsets.symmetric(horizontal: 20),
                            color: colors.outlineVariant,
                          ),
                          Expanded(flex: 4, child: overview),
                        ],
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          headline,
                          const SizedBox(height: 12),
                          const Divider(),
                          const SizedBox(height: 8),
                          overview,
                        ],
                      );
              },
            ),
          ),
        ),
        if (roles.isNotEmpty) _buildCast(context, roles, tv: true),
      ],
    );
  }

  String get _synopsis {
    final summary = item.summary?.trim();
    return (summary?.isNotEmpty == true) ? summary! : item.displayTitle;
  }

  Future<void> _openCastMember(MediaRole role) async {
    final personId = role.id;
    final serverId = item.serverId;
    if (_openingPerson || personId == null || personId.isEmpty || serverId == null || serverId.isEmpty) return;
    final player = widget.player;
    if (player != null && player.state.playing && !widget.canControl) {
      await showErrorDialog(context, t.watchTogether.notices.controlRefused);
      return;
    }
    _openingPerson = true;
    try {
      if (player != null && player.state.playing) {
        final request = widget.onPlayPauseRequested;
        if (request != null) {
          await request(TransportCommand.pause);
        } else {
          await player.pause();
        }
      }
      if (!mounted || ModalRoute.of(context)?.isCurrent == false) return;
      final custom = widget.openPerson;
      if (custom != null) {
        await custom(context, role, item);
      } else {
        await navigateToPersonMedia(
          context,
          personId: personId,
          name: role.tag,
          thumbPath: role.thumbPath,
          characterName: role.role,
          serverId: serverId,
          serverName: item.serverName,
          backend: item.backend,
        );
      }
    } catch (error, stackTrace) {
      appLogger.w('Could not open a cast profile from the player', error: error, stackTrace: stackTrace);
    } finally {
      _openingPerson = false;
      if (mounted && PlatformDetector.isTV()) _castKey.currentState?.requestFocus();
    }
  }

  /// Fitted strip: year · runtime · certification · attributed scores, the
  /// same shedding behaviour as the detail title pages on narrow sheets.
  Widget _buildMetaLine(BuildContext context, {double? scale}) {
    final parts = <MetadataLinePart>[
      if (item.year != null) MetadataLineText('${item.year}', dropPriority: 3),
      if (item.durationMs != null && item.durationMs! > 0)
        MetadataLineText(formatDurationTextual(item.durationMs!), dropPriority: 2),
      if (item.contentRating?.trim().isNotEmpty == true)
        MetadataLineText(formatContentRating(item.contentRating), dropPriority: 1),
      if (widget.playbackMethodLabel case final String method when widget.cinematic)
        MetadataLineIconText(Icons.tv_rounded, method, dropPriority: 1),
      MetadataLineRatings(mediaRatingsFor(item), dropPriority: 0),
    ];
    if (parts.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: .only(top: scale == null ? 8 : 20 * scale),
      child: FittedMetadataLine(
        key: const ValueKey('player_info_meta_line'),
        textStyle: TextStyle(
          color: scale == null ? tokens(context).textMuted : const Color(0xffc3cedd),
          fontSize: scale == null ? 13 : 29 * scale,
          fontWeight: scale == null ? .w600 : .w500,
        ),
        parts: parts,
      ),
    );
  }

  Widget _buildGenresAndDirector(BuildContext context) {
    final genres = item.genres ?? const <String>[];
    final hasDirectors = item.isMovie && (item.directors?.isNotEmpty == true);
    if (genres.isEmpty && !hasDirectors) return const SizedBox.shrink();
    final scheme = Theme.of(context).colorScheme;
    Widget chip(String label) => Container(
      padding: const .symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withValues(alpha: 0.55),
        borderRadius: .circular(8),
        border: Border.all(color: scheme.onSurface.withValues(alpha: 0.12)),
      ),
      child: Text(label, style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant)),
    );
    return Padding(
      padding: const .only(top: 10),
      child: Wrap(
        spacing: 7,
        runSpacing: 5,
        children: [
          for (final genre in genres.take(6)) chip(genre),
          if (hasDirectors)
            Padding(
              padding: const .symmetric(vertical: 4),
              child: Text(
                '${t.discover.director}: ${item.directors!.take(2).join(', ')}',
                style: TextStyle(color: tokens(context).textMuted, fontSize: 12),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildCast(BuildContext context, List<MediaRole> roles, {bool tv = false, bool inline = false}) {
    final client = context.tryGetMediaClientForServer(serverIdOrNull(item.serverId));
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: .start,
      children: [
        if (!inline) ...[
          const SizedBox(height: 24),
          Text(
            t.discover.cast,
            style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontSize: tv ? 20 : 16, fontWeight: .w700),
          ),
          const SizedBox(height: 10),
        ],
        LayoutBuilder(
          builder: (context, constraints) => CastMemberStrip(
            key: _castKey,
            debugLabel: 'player_info_cast',
            imageClient: client,
            circularPortraits: true,
            inlinePortraits: inline,
            cardWidth: inline
                ? (constraints.maxWidth / 5 - 10).clamp(136.0, 210.0)
                : tv
                ? (constraints.maxWidth / 6).clamp(80.0, 112.0)
                : (constraints.maxWidth / 4).clamp(64.0, 112.0),
            members: [for (final role in roles) (name: role.tag, secondary: role.role, imagePath: role.thumbPath)],
            canOpenMember: (index) => roles[index].id?.isNotEmpty == true && item.serverId?.isNotEmpty == true,
            onMemberTap: (index) => _openCastMember(roles[index]),
            onNavigateUp: () {
              (_bodyFocus.context != null ? _bodyFocus : _backFocus).requestFocus();
            },
          ),
        ),
      ],
    );
  }
}

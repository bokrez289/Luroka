import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../focus/card_focus_scope.dart';
import '../focus/dpad_navigator.dart';
import '../focus/key_event_utils.dart';
import '../media/media_server_client.dart';
import '../services/settings_service.dart';
import '../theme/mono_tokens.dart';
import '../utils/grid_size_calculator.dart';
import '../utils/platform_detector.dart';
import '../utils/media_image_helper.dart';
import '../utils/scroll_utils.dart';
import 'focus_builders.dart';
import 'horizontal_scroll_with_arrows.dart';
import 'optimized_media_image.dart';
import 'tv_poster_title.dart';

/// One person in a [CastMemberStrip]: display name, secondary line
/// (character/role), and an image path — server-relative (resolved through
/// [CastMemberStrip.imageClient]) or an absolute URL.
typedef CastStripMember = ({String name, String? secondary, String? imagePath});

/// Horizontal cast/character strip shared by detail screens.
///
/// Owns the locked-focus row model — focus node, highlighted index, horizontal
/// scrolling, and D-pad handling — while its parent only defines which section
/// comes before and after it.
class CastMemberStrip extends StatefulWidget {
  static const double _innerPadding = 3;

  final List<CastStripMember> members;

  /// Resolves server-relative image paths; null when [members] carry
  /// absolute URLs.
  final MediaServerClient? imageClient;
  final void Function(int index)? onMemberTap;
  final VoidCallback? onNavigateUp;
  final VoidCallback? onNavigateDown;
  final String debugLabel;

  /// Override sizing and shape for compact surfaces such as player details.
  final double? cardWidth;
  final bool circularPortraits;
  final bool inlinePortraits;

  static double inlineHeight(BuildContext context) => 24 + MediaQuery.textScalerOf(context).scale(42);
  final bool Function(int index)? canOpenMember;

  const CastMemberStrip({
    super.key,
    required this.members,
    this.imageClient,
    this.onMemberTap,
    this.onNavigateUp,
    this.onNavigateDown,
    this.debugLabel = 'cast_row',
    this.cardWidth,
    this.circularPortraits = false,
    this.inlinePortraits = false,
    this.canOpenMember,
  });

  /// Card width matching the poster grids' cell width for the user's
  /// density setting.
  static double responsiveCardWidth(BuildContext context) {
    final density = SettingsService.instance.read(SettingsService.libraryDensity);
    final availableWidth = MediaQuery.sizeOf(context).width;
    if (PlatformDetector.isMobile(context)) return (availableWidth / 4.5).clamp(72, 96).toDouble();
    return GridSizeCalculator.getCellWidth(availableWidth, context, density);
  }

  /// The strip's fixed height for a given card width:
  /// image + inner padding + text area + list padding + focus scale headroom.
  static double heightForCardWidth(double cardWidth) => cardWidth + _innerPadding * 2 + 66 + 10;

  static double _itemExtentForCardWidth(double cardWidth) => cardWidth + _innerPadding * 2 + 4;

  @override
  State<CastMemberStrip> createState() => CastMemberStripState();
}

class CastMemberStripState extends State<CastMemberStrip> {
  late final FocusNode _focusNode;
  final ScrollController _scrollController = ScrollController();
  int _focusedIndex = 0;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode(debugLabel: widget.debugLabel)..addListener(_handleFocusChange);
  }

  @override
  void didUpdateWidget(CastMemberStrip oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.debugLabel != oldWidget.debugLabel) {
      _focusNode.debugLabel = widget.debugLabel;
    }
    if (widget.members.isEmpty) {
      _focusedIndex = 0;
    } else if (_focusedIndex >= widget.members.length) {
      _focusedIndex = widget.members.length - 1;
    }
  }

  @override
  void dispose() {
    _focusNode
      ..removeListener(_handleFocusChange)
      ..dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _handleFocusChange() {
    if (mounted) setState(() {});
  }

  void requestFocus() {
    if (widget.members.isEmpty) return;
    _focusNode.requestFocus();
    _scrollToFocusedMember();
  }

  void _scrollToFocusedMember() {
    scrollListToIndex(
      _scrollController,
      _focusedIndex,
      itemExtent: CastMemberStrip._itemExtentForCardWidth(
        widget.cardWidth ?? CastMemberStrip.responsiveCardWidth(context),
      ),
      leadingPadding: 0,
    );
  }

  void _moveFocus(int delta) {
    if (widget.members.isEmpty) return;
    final target = (_focusedIndex + delta).clamp(0, widget.members.length - 1).toInt();
    if (target == _focusedIndex) return;
    setState(() => _focusedIndex = target);
    _scrollToFocusedMember();
  }

  void _activateMember(int index) {
    if (_focusedIndex != index) setState(() => _focusedIndex = index);
    _focusNode.requestFocus();
    if (widget.canOpenMember?.call(index) ?? true) widget.onMemberTap?.call(index);
  }

  KeyEventResult _handleKeyEvent(FocusNode _, KeyEvent event) {
    final key = event.logicalKey;
    if (key.isBackKey || widget.members.isEmpty) return KeyEventResult.ignored;

    final onMemberTap = widget.onMemberTap;
    if (onMemberTap != null) {
      final selectResult = handleOneShotSelect(event, () {
        if (widget.canOpenMember?.call(_focusedIndex) ?? true) onMemberTap(_focusedIndex);
      });
      if (selectResult != KeyEventResult.ignored) return selectResult;
    }
    if (!event.isActionable) return KeyEventResult.ignored;

    if (key.isLeftKey) {
      _moveFocus(-1);
      return KeyEventResult.handled;
    }
    if (key.isRightKey) {
      _moveFocus(1);
      return KeyEventResult.handled;
    }
    if (key.isUpKey && widget.onNavigateUp != null) {
      widget.onNavigateUp!();
      return KeyEventResult.handled;
    }
    if (key.isDownKey && widget.onNavigateDown != null) {
      widget.onNavigateDown!();
      return KeyEventResult.handled;
    }

    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final mobile = PlatformDetector.isMobile(context);
    final nameStyle = theme.textTheme.bodyMedium?.copyWith(
      fontWeight: FontWeight.w600,
      height: widget.inlinePortraits ? 1.15 : null,
      fontSize: widget.inlinePortraits
          ? 13
          : mobile
          ? 12
          : null,
    );
    final secondaryStyle = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
      height: widget.inlinePortraits ? 1.15 : null,
      fontSize: widget.inlinePortraits
          ? 11
          : mobile
          ? 10.5
          : null,
    );
    final cardWidth = widget.cardWidth ?? CastMemberStrip.responsiveCardWidth(context);
    final inline = widget.inlinePortraits;
    final imageSize = inline ? 38.0 : cardWidth;
    final rounded = mobile || widget.circularPortraits || inline;
    final tv = PlatformDetector.isTV();
    Widget caption(Text text, {String? unfocusedText}) =>
        tv && !inline ? TvPosterTitle(title: text, unfocusedText: unfocusedText) : text;

    return Focus(
      focusNode: _focusNode,
      descendantsAreFocusable: false,
      onKeyEvent: _handleKeyEvent,
      child: SizedBox(
        height: inline
            ? CastMemberStrip.inlineHeight(context)
            : CastMemberStrip.heightForCardWidth(cardWidth) +
                  (mobile ? (MediaQuery.textScalerOf(context).scale(12) / 12 - 1).clamp(0, 2) * 60 : 0),
        child: HorizontalScrollWithArrows(
          controller: _scrollController,
          builder: (scrollController) => ListView.builder(
            addAutomaticKeepAlives: false,
            addSemanticIndexes: false,
            controller: scrollController,
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            padding: const EdgeInsets.symmetric(vertical: 5),
            itemExtent: inline ? CastMemberStrip._itemExtentForCardWidth(cardWidth) : null,
            itemCount: widget.members.length,
            itemBuilder: (context, index) {
              final member = widget.members[index];
              final portrait = CardFocusBorder(
                borderRadius: rounded ? imageSize / 2 : tokens(context).radiusSm,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(rounded ? imageSize / 2 : tokens(context).radiusSm),
                  child: OptimizedMediaImage(
                    client: widget.imageClient,
                    imagePath: member.imagePath,
                    width: imageSize,
                    height: imageSize,
                    alignment: OptimizedMediaImage.personPortraitAlignment,
                    imageType: ImageType.square,
                    fallbackIcon: Symbols.person_rounded,
                  ),
                ),
              );
              final names = Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: rounded && !inline ? CrossAxisAlignment.center : CrossAxisAlignment.start,
                children: [
                  caption(
                    Text(
                      member.name,
                      style: nameStyle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      textAlign: rounded && !inline ? TextAlign.center : null,
                    ),
                  ),
                  if (member.secondary != null) ...[
                    const SizedBox(height: 2),
                    caption(
                      Text(
                        member.secondary!,
                        style: secondaryStyle,
                        textAlign: rounded && !inline ? TextAlign.center : null,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      unfocusedText: member.secondary!.split(' / ').first,
                    ),
                  ],
                ],
              );

              return Padding(
                padding: const EdgeInsets.only(right: 4),
                child: FocusBuilders.buildLockedFocusWrapper(
                  context: context,
                  isFocused: _focusNode.hasFocus && index == _focusedIndex,
                  borderRadius: tokens(context).radiusSm,
                  onTap: widget.onMemberTap == null || !(widget.canOpenMember?.call(index) ?? true)
                      ? null
                      : () => _activateMember(index),
                  delegateFocusBorder: !inline,
                  child: Padding(
                    padding: const EdgeInsets.all(CastMemberStrip._innerPadding),
                    child: SizedBox(
                      width: cardWidth,
                      child: inline
                          ? Row(
                              children: [
                                portrait,
                                const SizedBox(width: 8),
                                Expanded(child: names),
                              ],
                            )
                          : Column(
                              crossAxisAlignment: rounded ? CrossAxisAlignment.center : CrossAxisAlignment.start,
                              children: [
                                portrait,
                                const SizedBox(height: 8),
                                Expanded(child: names),
                              ],
                            ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

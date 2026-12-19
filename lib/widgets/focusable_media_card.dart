import 'package:flutter/material.dart';

import '../focus/focus_theme.dart';
import '../focus/focusable_wrapper.dart';
import '../media/media_item.dart';
import '../media/show_watch_status.dart';
import '../services/settings_service.dart';
import '../services/kids_profile_service.dart';
import '../theme/kids_style.dart';
import '../utils/platform_detector.dart';
import 'media_card.dart';

/// A focusable wrapper for MediaCard that handles D-pad navigation.
///
/// Wraps MediaCard with focus handling for TV/desktop navigation:
/// - Shows scale + border decoration when focused
/// - Handles SELECT key for activation with long-press detection
/// - Accepts optional external focusNode for programmatic focus control
class FocusableMediaCard extends StatefulWidget {
  /// Either a [MediaItem] or a [MediaPlaylist]. Typed as [Object] because
  /// Dart has no nominal union type. Forwarded as-is to the inner [MediaCard].
  final Object item;
  final ShowWatchStatus? groupedShowWatchStatus;

  /// Optional row/column position announced with this card.
  final String? semanticValue;
  final void Function(MediaItem source)? onRefresh;
  final VoidCallback? onRemoveFromContinueWatching;
  final VoidCallback? onListRefresh;

  /// Replaces the card's default media navigation, for both pointer taps and
  /// D-pad SELECT. Null keeps [MediaCard]'s standard navigation.
  final VoidCallback? onTap;

  /// Pins the inner [MediaCard] to grid or list layout; null follows the
  /// user's view-mode setting.
  final ViewMode? viewModeOverride;
  final bool compactList;
  final bool isInContinueWatching;
  final bool usesContinueWatchingAction;
  final String? collectionId;

  /// True for downloaded content without server access
  final bool isOffline;

  /// True when in a hub with mixed content (movies + episodes)
  final bool mixedHubContext;
  final EpisodePosterMode? episodePosterModeOverride;
  final bool useEpisodePosterFallback;

  /// Render grid cards as image-only full-bleed cards.
  final bool fullBleedImage;
  final Widget? posterCaption;
  final Widget? gridArtwork;
  final bool showPosterDetails;
  final bool discoveryPoster;

  /// Overrides the silhouette inferred from [item]. Used for container types
  /// such as music collections and playlists.
  final CardShape? cardShapeOverride;

  /// Show server name in list view (multi-server)
  final bool showServerName;

  /// Library name to attribute the item with in list view, resolved by the
  /// caller (see `LibrariesProvider.libraryLabelFor`). Null renders nothing.
  final String? libraryName;

  /// Whether to disable the scale animation on focus (e.g. in list view).
  final bool disableScale;
  final bool autoScroll;
  final bool smoothGridScroll;
  final bool scrollAtEdge;
  final double scrollAlignment;

  /// Optional external focus node for programmatic focus control.
  /// If not provided, an internal focus node is created.
  final FocusNode? focusNode;

  /// Called when the user presses UP and there's no focusable item above.
  /// Used to navigate from the top row to filter chips.
  final VoidCallback? onNavigateUp;

  /// Called when the user presses DOWN and there's no focusable item below.
  /// When the grid wires explicit row navigation, this points at the item in
  /// the next row (or null on the last row).
  final VoidCallback? onNavigateDown;

  /// Called when the user presses LEFT and there's no focusable item to the left.
  /// Used to navigate from the first column to the sidebar.
  final VoidCallback? onNavigateLeft;
  final FocusOnKeyEventCallback? onKeyEvent;

  /// Called when the user presses RIGHT and there's no focusable item to the right.
  /// Used to navigate from the last column to the alpha jump bar.
  final VoidCallback? onNavigateRight;

  /// Called when the user presses BACK.
  /// Used to navigate from tab content to tab bar.
  final VoidCallback? onBack;

  /// Called when focus changes.
  /// Used to track which grid item was last focused.
  final ValueChanged<bool>? onFocusChange;

  const FocusableMediaCard({
    super.key,
    required this.item,
    this.groupedShowWatchStatus,
    this.semanticValue,
    this.onRefresh,
    this.onRemoveFromContinueWatching,
    this.onListRefresh,
    this.onTap,
    this.viewModeOverride,
    this.compactList = false,
    this.isInContinueWatching = false,
    bool? usesContinueWatchingAction,
    this.collectionId,
    this.isOffline = false,
    this.mixedHubContext = false,
    this.episodePosterModeOverride,
    this.useEpisodePosterFallback = false,
    this.fullBleedImage = false,
    this.posterCaption,
    this.gridArtwork,
    this.showPosterDetails = false,
    this.discoveryPoster = false,
    this.cardShapeOverride,
    this.showServerName = false,
    this.libraryName,
    this.disableScale = false,
    this.autoScroll = true,
    this.smoothGridScroll = false,
    this.scrollAtEdge = false,
    this.scrollAlignment = 0.5,
    this.focusNode,
    this.onNavigateUp,
    this.onNavigateDown,
    this.onNavigateLeft,
    this.onKeyEvent,
    this.onNavigateRight,
    this.onBack,
    this.onFocusChange,
  }) : usesContinueWatchingAction = usesContinueWatchingAction ?? isInContinueWatching;

  @override
  State<FocusableMediaCard> createState() => _FocusableMediaCardState();
}

class _FocusableMediaCardState extends State<FocusableMediaCard> {
  final GlobalKey<MediaCardState> _mediaCardKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return FocusableWrapper(
      focusNode: widget.focusNode,
      // The MediaCard already exposes the complete static button semantics.
      // Avoid invalidating a dense TV grid's semantics tree on every D-pad
      // focus change unless an accessibility service needs focused state.
      includeFocusSemantics: !PlatformDetector.isTV() || MediaQuery.accessibleNavigationOf(context),
      onSelect: () => _mediaCardKey.currentState?.handleTap(),
      onLongPress: () => _mediaCardKey.currentState?.showContextMenu(),
      onNavigateUp: widget.onNavigateUp,
      onNavigateDown: widget.onNavigateDown,
      onNavigateLeft: widget.onNavigateLeft,
      onKeyEvent: widget.onKeyEvent,
      onNavigateRight: widget.onNavigateRight,
      onBack: widget.onBack,
      onFocusChange: widget.onFocusChange,
      enableLongPress: true,
      disableScale:
          widget.disableScale || (KidsProfileService.instance.useKidsTheme && KidsStyle.reduceMotion(context)),
      autoScroll: widget.autoScroll,
      smoothGridScroll: widget.smoothGridScroll,
      scrollAtEdge: widget.scrollAtEdge,
      scrollAlignment: widget.scrollAlignment,
      focusScale: KidsProfileService.instance.useKidsTheme
          ? 1.035
          : widget.fullBleedImage
          ? FocusTheme.fullCardFocusScale
          : FocusTheme.focusScale,
      useFocusGlow: widget.fullBleedImage,
      // MediaCard draws the focus border itself, on the rect its layout
      // highlights (poster for standard grid cards, whole card otherwise).
      delegateFocusBorder: true,
      useComfortableZone: !PlatformDetector.isTV(), // Always center on TV
      child: MediaCard(
        key: _mediaCardKey,
        item: widget.item,
        groupedShowWatchStatus: widget.groupedShowWatchStatus,
        semanticValue: widget.semanticValue,
        onRefresh: widget.onRefresh,
        onRemoveFromContinueWatching: widget.onRemoveFromContinueWatching,
        onListRefresh: widget.onListRefresh,
        onTap: widget.onTap,
        viewModeOverride: widget.viewModeOverride,
        compactList: widget.compactList,
        isInContinueWatching: widget.isInContinueWatching,
        usesContinueWatchingAction: widget.usesContinueWatchingAction,
        collectionId: widget.collectionId,
        isOffline: widget.isOffline,
        mixedHubContext: widget.mixedHubContext,
        episodePosterModeOverride: widget.episodePosterModeOverride,
        useEpisodePosterFallback: widget.useEpisodePosterFallback,
        fullBleedImage: widget.fullBleedImage,
        posterCaption: widget.posterCaption,
        gridArtwork: widget.gridArtwork,
        showPosterDetails: widget.showPosterDetails,
        discoveryPoster: widget.discoveryPoster,
        cardShapeOverride: widget.cardShapeOverride,
        showServerName: widget.showServerName,
        libraryName: widget.libraryName,
      ),
    );
  }
}

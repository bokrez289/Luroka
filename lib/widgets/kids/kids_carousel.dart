part of 'kids_movie_shelf.dart';

class _PosterCaption extends StatelessWidget {
  const _PosterCaption(this.label, {this.bottom = 14, this.focus, this.selected = false, this.size = 14});
  final String label;
  final double bottom, size;
  final FocusNode? focus;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final wrap = selected;
    final text = Text(
      label,
      maxLines: wrap ? 2 : 1,
      overflow: TextOverflow.ellipsis,
      textAlign: TextAlign.center,
      style: TextStyle(
        color: Colors.white,
        fontSize: size,
        fontWeight: FontWeight.w900,
        shadows: const [Shadow(blurRadius: 6)],
      ),
    );
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.transparent, Color(0x22050820), Color(0xff050820)],
          stops: [0, .32, 1],
        ),
      ),
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Padding(
          padding: EdgeInsets.fromLTRB(10, 0, 10, bottom),
          child: wrap
              ? text
              : focus == null
              ? ScrollingTitle(title: text, enabled: selected, repeat: true)
              : PlatformDetector.isTV()
              ? ListenableBuilder(
                  listenable: focus!,
                  builder: (_, _) =>
                      ScrollingTitle(title: text, enabled: focus!.hasFocus, repeat: true, focusedPoster: true),
                )
              : TouchPosterTitle(title: text),
        ),
      ),
    );
  }
}

class _KidsCarousel extends StatefulWidget {
  const _KidsCarousel({
    super.key,
    required this.scene,
    required this.accent,
    required this.background,
    required this.items,
    required this.owner,
    required this.height,
    required this.wide,
    required this.play,
    required this.save,
    required this.resolve,
    required this.onPlay,
    required this.onDetails,
    required this.up,
    required this.down,
  });
  final List<MediaItem> items;
  final String scene;
  final Color accent, background;
  final String owner;
  final double height;
  final bool wide;
  final FocusNode play, save;
  final MediaServerClient? Function(MediaItem) resolve;
  final ValueChanged<MediaItem> onPlay, onDetails;
  final VoidCallback up, down;
  @override
  State<_KidsCarousel> createState() => _KidsCarouselState();
}

class _KidsCarouselState extends State<_KidsCarousel> {
  PageController? _pages;
  PageController get pages => _pages!;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final size = MediaQuery.sizeOf(context);
    final fraction = widget.scene != 'Carousel' || widget.items.length == 1
        ? 1.0
        : !widget.wide
        ? .63
        : PlatformDetector.isTV()
        ? (widget.height / size.width).clamp(.225, .43)
        : size.width > size.height
        ? .32
        : .46;
    if (_pages?.viewportFraction == fraction) return;
    final old = _pages;
    _pages = PageController(viewportFraction: fraction, initialPage: page, keepPage: false);
    if (old != null) WidgetsBinding.instance.addPostFrameCallback((_) => old.dispose());
  }

  late int page;
  Timer? timer;
  DateTime? lastInteraction;
  final kids = KidsProfileService.instance;
  MediaItem get current => widget.items[page % widget.items.length];
  bool permitted(MediaItem item) =>
      kids.activeId == widget.owner && kids.isActiveKids && kids.allows(item) && kids.fitsBedtime(item, DateTime.now());
  @override
  void initState() {
    super.initState();
    page = widget.items.length == 1 ? 0 : widget.items.length * 1000 + kidsOpeningPick('home', widget.items);
    timer = Timer.periodic(const Duration(seconds: 9), (_) {
      if ((lastInteraction != null && DateTime.now().difference(lastInteraction!) < const Duration(seconds: 15)) ||
          widget.items.length < 2 ||
          !pages.hasClients ||
          pages.position.isScrollingNotifier.value ||
          widget.play.hasFocus ||
          widget.save.hasFocus ||
          !TickerMode.valuesOf(context).enabled ||
          ModalRoute.isCurrentOf(context) == false ||
          kids.windingDown ||
          KidsStyle.reduceMotion(context)) {
        return;
      }
      move(1);
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    pages.dispose();
    super.dispose();
  }

  void move(int delta) {
    if (widget.items.length < 2) {
      widget.save.requestFocus();
      return;
    }
    if (page + delta < 0) return;
    if (KidsStyle.reduceMotion(context)) {
      pages.jumpToPage(page + delta);
    } else {
      pages.animateToPage(page + delta, duration: const Duration(milliseconds: 480), curve: Curves.easeInOutCubic);
    }
  }

  void openItem(MediaItem item) {
    if (!permitted(item) || item != current || pages.position.isScrollingNotifier.value) return;
    if (PlatformDetector.isMobile(context)) unawaited(HapticFeedback.lightImpact());
    if (item.isShow) {
      widget.onDetails(item);
    } else {
      widget.onPlay(item);
    }
  }

  Future<void> save() async {
    final item = current;
    if (!permitted(item)) return;
    try {
      await _bookmark(context, widget.owner, item);
    } catch (_) {
      if (mounted) await showErrorDialog(context, t.kids.saveFailed);
    }
  }

  Widget art(MediaItem item) {
    final path = item.thumbPath ?? item.artPath;
    final client = widget.resolve(item);
    if (client == null || path == null) {
      return Image.asset('assets/branding/worlds/${4 + item.globalKey.hashCode % 8}.webp', fit: BoxFit.cover);
    }
    return OptimizedMediaImage(
      client: client,
      imagePath: path,
      imageType: item.thumbPath == null ? ImageType.featureArt : ImageType.poster,
      fit: BoxFit.cover,
    );
  }

  Widget featuredBackground(MediaItem title) {
    final client = widget.resolve(title);
    final backdrop = title
        .heroArtCandidates(containerAspectRatio: MediaQuery.sizeOf(context).width / widget.height)
        .firstOrNull;
    final poster = title.thumbPath;
    Widget fallback() => !kids.windingDown
        ? Image.asset(
            sceneAsset(widget.scene),
            fit: BoxFit.cover,
            alignment: Alignment(.55, widget.scene == 'Sunlit Coast' ? -.62 : -.35),
          )
        : ColoredBox(color: widget.background);
    Widget posterArt() {
      if (poster == null || poster.isEmpty || poster == backdrop) return fallback();
      return OptimizedMediaImage(
        client: client,
        imagePath: poster,
        imageType: ImageType.poster,
        fit: BoxFit.cover,
        alignment: const Alignment(0, -.55),
        placeholder: (_, _) => fallback(),
        errorWidget: (_, _, _) => fallback(),
        fadeInDuration: KidsStyle.motion(context),
      );
    }

    if (backdrop == null) return posterArt();
    return OptimizedMediaImage(
      client: client,
      imagePath: backdrop,
      imageType: ImageType.featureArt,
      fit: BoxFit.cover,
      alignment: const Alignment(0, -.25),
      placeholder: (_, _) => fallback(),
      errorWidget: (_, _, _) => posterArt(),
      fadeInDuration: KidsStyle.motion(context),
    );
  }

  Widget afterglow(bool saved) {
    final item = current;
    final tv = PlatformDetector.isTV();
    final large = widget.wide;
    final title = Text(
      item.displayTitle,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        color: Colors.white,
        fontSize: tv
            ? 40
            : large
            ? 34
            : 27,
        fontWeight: FontWeight.w900,
        height: 1.04,
        letterSpacing: -.8,
        shadows: const [Shadow(blurRadius: 10)],
      ),
    );
    final inset = large ? (MediaQuery.sizeOf(context).width * .045).clamp(24.0, 70.0) : 18.0;
    final metadata = [
      if (item.year != null) '${item.year}',
      if (item.genres?.isNotEmpty == true) item.genres!.first,
      if ((item.durationMs ?? 0) > 0 && item.isMovie) t.kidsUi.minutesShort(count: item.durationMs! ~/ 60000),
      if (item.contentRating?.isNotEmpty == true) item.contentRating!,
    ].join('   •   ');
    return Listener(
      onPointerDown: (_) => lastInteraction = DateTime.now(),
      child: Stack(
        key: ValueKey('afterglow-${widget.scene}'),
        children: [
          Positioned.fill(
            child: PageView.builder(
              controller: pages,
              itemCount: widget.items.length == 1 ? 1 : null,
              onPageChanged: (index) => setState(() => page = index),
              itemBuilder: (_, index) {
                final title = widget.items[index % widget.items.length];
                return GestureDetector(
                  onTap: () {
                    if (permitted(title) && title == current) widget.onDetails(title);
                  },
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ExcludeSemantics(child: featuredBackground(title)),
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: tv
                                ? [Colors.black12, Colors.transparent, widget.background]
                                : [
                                    widget.background,
                                    widget.background.withValues(alpha: .42),
                                    Colors.transparent,
                                    Colors.black12,
                                    Colors.black54,
                                    widget.background,
                                  ],
                            stops: tv ? const [0, .48, 1] : const [0, .09, .25, .42, .69, 1],
                          ),
                        ),
                      ),
                      if (large)
                        DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: tv
                                ? LinearGradient(
                                    colors: [
                                      widget.background,
                                      widget.background.withValues(alpha: .77),
                                      Colors.transparent,
                                    ],
                                    stops: const [0, .28, .7],
                                  )
                                : const LinearGradient(colors: [Colors.black87, Colors.transparent], stops: [0, .65]),
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
          Container(
            alignment: Alignment.bottomLeft,
            constraints: BoxConstraints(minHeight: widget.height),
            padding: EdgeInsets.fromLTRB(
              inset,
              tv
                  ? 8
                  : large
                  ? 24
                  : 116,
              inset,
              tv ? 12 : 18,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    if (permitted(item)) widget.onDetails(item);
                  },
                  onHorizontalDragEnd: (e) {
                    if ((e.primaryVelocity ?? 0).abs() > 100) move(e.primaryVelocity! < 0 ? 1 : -1);
                  },
                  child: Row(
                    children: [
                      if (!tv &&
                          item.thumbPath?.isNotEmpty == true &&
                          widget.resolve(item) != null &&
                          item.resolvedBackdropPaths.isNotEmpty) ...[
                        ClipRRect(
                          borderRadius: BorderRadius.circular(9),
                          child: SizedBox(width: large ? 76 : 54, height: large ? 114 : 81, child: art(item)),
                        ),
                        const SizedBox(width: 14),
                      ],
                      Flexible(
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            maxWidth: tv
                                ? MediaQuery.sizeOf(context).width * .53
                                : large
                                ? 460
                                : 400,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (tv)
                                ClearLogoImage(
                                  key: ValueKey(item.globalKey),
                                  client: widget.resolve(item),
                                  logoPath: item.clearLogoPath,
                                  width: widget.height * 1.52,
                                  height: widget.height * .43,
                                  fallbackWidth: MediaQuery.sizeOf(context).width * .53,
                                  showFallbackWhileLoading: true,
                                  fadeInDuration: KidsStyle.motion(context, 320),
                                  fallbackBuilder: (_) => FittedBox(
                                    fit: BoxFit.scaleDown,
                                    alignment: Alignment.bottomLeft,
                                    child: SizedBox(width: MediaQuery.sizeOf(context).width * .53, child: title),
                                  ),
                                )
                              else
                                title,
                              if (metadata.isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.only(top: 7),
                                  child: Text(
                                    metadata,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                      shadows: [Shadow(blurRadius: 6)],
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 10,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    FocusableButton(
                      focusNode: widget.play,
                      unfocusedOpacity: 1,
                      onNavigateUp: widget.up,
                      onNavigateDown: widget.down,
                      onNavigateLeft: () => move(-1),
                      onNavigateRight: widget.save.requestFocus,
                      onPressed: () => openItem(current),
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: widget.accent,
                          foregroundColor: Colors.black,
                          minimumSize: const Size(100, 46),
                        ),
                        onPressed: () => openItem(current),
                        icon: Icon(item.isShow ? Icons.info_outline : Icons.play_arrow_rounded),
                        label: Text(item.isShow ? t.kidsUi.labelDetails : t.common.play),
                      ),
                    ),
                    FocusableButton(
                      focusNode: widget.save,
                      unfocusedOpacity: 1,
                      onNavigateUp: widget.up,
                      onNavigateDown: widget.down,
                      onNavigateLeft: widget.play.requestFocus,
                      onNavigateRight: () => move(1),
                      onPressed: save,
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.white12,
                          foregroundColor: Colors.white,
                          minimumSize: const Size(0, 46),
                        ),
                        onPressed: save,
                        icon: Icon(saved ? Icons.bookmark : Icons.bookmark_border),
                        label: Text(saved ? t.kidsUi.labelSaved : t.kidsUi.labelWatchLater),
                      ),
                    ),
                    if (widget.items.length > 1)
                      Text(
                        '${page % widget.items.length + 1} / ${widget.items.length}',
                        style: const TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final reduced = KidsStyle.reduceMotion(context);
    final count = widget.items.length;
    final saved = kids.collectionKeys(widget.owner, KidsProfileService.collections.first).contains(current.globalKey);
    final h = widget.height;
    final tv = PlatformDetector.isTV();
    final blur = tv && Platform.isAndroid ? 20.0 : 42.0;
    final tablet = !tv && widget.wide;
    final firstDot = count > 7 ? (page % count - 3).clamp(0, count - 7) : 0;
    if (widget.scene != 'Carousel') return afterglow(saved);
    return Listener(
      onPointerDown: (_) => lastInteraction = DateTime.now(),
      child: SizedBox(
        height: h + 26,
        child: Stack(
          fit: StackFit.expand,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: tv
                    ? RadialGradient(
                        center: const Alignment(-.14, -.06),
                        radius: 1.28,
                        colors: [const Color(0xff855944), const Color(0xff413644), widget.background],
                      )
                    : RadialGradient(
                        radius: 1.25,
                        colors: [
                          Color.alphaBlend(widget.accent.withValues(alpha: .21), widget.background),
                          widget.background,
                        ],
                      ),
              ),
            ),
            if (tv)
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [widget.background, Colors.transparent, Colors.transparent, widget.background],
                    stops: const [0, .35, .63, 1],
                  ),
                ),
              ),
            if (!reduced)
              IgnorePointer(
                child: ClipRect(
                  child: ShaderMask(
                    shaderCallback: (rect) => LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        tv || tablet ? const Color(0xc0ffffff) : const Color(0x90ffffff),
                        Colors.transparent,
                      ],
                    ).createShader(rect),
                    blendMode: BlendMode.dstIn,
                    child: ImageFiltered(
                      imageFilter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 560),
                        child: SizedBox.expand(key: ValueKey(current.globalKey), child: art(current)),
                      ),
                    ),
                  ),
                ),
              ),
            Positioned.fill(
              bottom: 22,
              child: Focus(
                focusNode: widget.play,
                descendantsAreFocusable: false,
                onFocusChange: (v) {
                  lastInteraction = DateTime.now();
                },
                onKeyEvent: (_, event) {
                  final key = event.logicalKey;
                  final action = <LogicalKeyboardKey, VoidCallback>{
                    LogicalKeyboardKey.arrowLeft: () => move(-1),
                    LogicalKeyboardKey.arrowRight: () => move(1),
                    LogicalKeyboardKey.arrowUp: widget.save.requestFocus,
                    LogicalKeyboardKey.arrowDown: widget.down,
                    LogicalKeyboardKey.enter: () => openItem(current),
                    LogicalKeyboardKey.select: () => openItem(current),
                    LogicalKeyboardKey.gameButtonA: () => openItem(current),
                    LogicalKeyboardKey.space: () => openItem(current),
                  }[key];
                  if (action == null) return KeyEventResult.ignored;
                  if (event is KeyDownEvent) action();
                  return KeyEventResult.handled;
                },
                child: PageView.builder(
                  key: const ValueKey('kids-carousel'),
                  controller: pages,
                  itemCount: count == 1 ? 1 : null,
                  onPageChanged: (i) => setState(() => page = i),
                  itemBuilder: (_, i) {
                    if ((i - page).abs() > count ~/ 2) {
                      return const SizedBox.shrink();
                    }
                    final item = widget.items[i % count];
                    final center = i == page;
                    return AnimatedBuilder(
                      animation: pages,
                      builder: (_, child) {
                        final delta =
                            (i -
                                    (pages.hasClients && pages.position.hasContentDimensions
                                        ? pages.page ?? page.toDouble()
                                        : page.toDouble()))
                                .clamp(-3.0, 3.0);
                        return Transform.rotate(
                          // Static tilt costs no blur or animation on reduced-effects TVs.
                          angle: tv
                              ? delta * .105
                              : reduced
                              ? 0
                              : delta * .075,
                          child: Transform.scale(
                            scale:
                                1 -
                                delta.abs().clamp(0, 1.35) *
                                    (tv
                                        ? .26
                                        : tablet
                                        ? .24
                                        : .17),
                            child: child,
                          ),
                        );
                      },
                      child: Center(
                        child: Container(
                          width:
                              h *
                              (tablet
                                  ? 1.25
                                  : widget.wide
                                  ? 1.05
                                  : .82),
                          height: h * .95,
                          decoration: tv || reduced
                              ? null
                              : BoxDecoration(
                                  borderRadius: BorderRadius.circular(22),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withValues(alpha: center ? .38 : .20),
                                      blurRadius: center ? 16 : 8,
                                      offset: const Offset(0, 5),
                                    ),
                                  ],
                                ),
                          child: Semantics(
                            button: true,
                            label: center ? (item.isShow ? t.kidsUi.labelDetails : t.common.play) : item.displayTitle,
                            child: GestureDetector(
                              onTap: () => center ? openItem(item) : move(i - page),
                              onLongPress: center ? save : null,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(22),
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    art(item),
                                    _PosterCaption(
                                      item.displayTitle,
                                      selected: center,
                                      size: (h * (tv ? .082 : .067)).clamp(16, tv ? 32 : 23),
                                    ),
                                    if (center || tv)
                                      ListenableBuilder(
                                        listenable: widget.play,
                                        builder: (_, _) => AnimatedContainer(
                                          duration: KidsStyle.motion(context, 180),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(22),
                                            border: Border.all(
                                              color: !center
                                                  ? Colors.transparent
                                                  : widget.play.hasFocus
                                                  ? Colors.white
                                                  : widget.accent,
                                              width: widget.play.hasFocus ? 5 : 3,
                                            ),
                                          ),
                                        ),
                                      ),
                                    if (center)
                                      Positioned(
                                        top: 12,
                                        right: 12,
                                        child: CircleAvatar(
                                          radius: tv ? 19 : 24,
                                          backgroundColor: widget.accent,
                                          child: Icon(
                                            item.isShow ? Icons.info_outline : Icons.play_arrow_rounded,
                                            color: const Color(0xff0b1027),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            Positioned(
              top: tv ? 16 : 12,
              left: tv ? (MediaQuery.sizeOf(context).width - h * 1.05) / 2 + 9 : 12,
              child: FocusableButton(
                focusNode: widget.save,
                onNavigateUp: widget.up,
                onNavigateLeft: widget.play.requestFocus,
                onNavigateDown: widget.play.requestFocus,
                onPressed: save,
                child: IconButton.filledTonal(
                  iconSize: tv ? 24 : 28,
                  tooltip: saved ? t.kidsUi.labelRemoveFromWatchLater : t.kidsUi.labelAddToWatchLater,
                  onPressed: save,
                  icon: Icon(saved ? Icons.bookmark : Icons.bookmark_border),
                ),
              ),
            ),
            if (count > 1)
              Positioned(
                bottom: 6,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (var i = firstDot; i < count && i < firstDot + 7; i++)
                      AnimatedContainer(
                        duration: KidsStyle.motion(context, 180),
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        width: i == page % count ? 16 : 5,
                        height: 5,
                        decoration: BoxDecoration(
                          color: i == page % count ? widget.accent : Colors.white30,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

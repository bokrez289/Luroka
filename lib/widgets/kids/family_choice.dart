import '../../i18n/strings.g.dart';
import '../../utils/platform_detector.dart';
import '../../theme/kids_style.dart';
import '../../focus/key_event_utils.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/companion_remote_provider.dart';
import 'kids_artwork.dart';
import '../../services/kids_profile_service.dart';

const cinemaScenes = {
  'Moonlight': 0,
  'Galaxy': 1,
  'Red carpet': 2,
  'Treehouse': 4,
  'Beach': 5,
  'Castle': 6,
  'Camping': 7,
  'Winter': 8,
  'Underwater': 9,
};

class CinemaPage extends StatelessWidget {
  const CinemaPage({
    super.key,
    required this.title,
    required this.child,
    this.art = 'sky',
    this.subtitle,
    this.backdrop,
  });
  final Widget? backdrop;
  final String title, art;
  final String? subtitle;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 700;
    final centered = PlatformDetector.isMobile(context) && MediaQuery.sizeOf(context).shortestSide >= 600;
    final olderRoom = art == 'theatre-3' && KidsProfileService.instance.usesAfterglow;
    return FocusScope(
      autofocus: PlatformDetector.isTV(),
      onKeyEvent: (_, event) => handleBackKeyNavigation(context, event),
      child: Scaffold(
        backgroundColor: cinemaBackground,
        body: Stack(
          fit: StackFit.expand,
          children: [
            ?backdrop,
            if (centered && backdrop == null) ...[
              Image.asset(cinemaAsset(art), fit: BoxFit.cover, alignment: Alignment.topCenter),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.black38, cinemaBackground.withValues(alpha: .82), cinemaBackground],
                    stops: const [0, .45, 1],
                  ),
                ),
              ),
            ],
            SafeArea(
              child: LayoutBuilder(
                builder: (context, bounds) => SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: centered ? bounds.maxHeight : 0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Stack(
                          fit: StackFit.passthrough,
                          children: [
                            if (!centered && backdrop == null)
                              Positioned.fill(child: Image.asset(cinemaAsset(art), fit: BoxFit.cover)),
                            if (!centered && backdrop == null)
                              Positioned.fill(
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [Colors.black26, Colors.transparent, cinemaBackground],
                                      stops: const [0, .24, 1],
                                    ),
                                  ),
                                ),
                              ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: wide ? 36 : 20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (centered)
                                    const SizedBox(height: 68)
                                  else ...[
                                    const SizedBox(height: 10),
                                    const BackButton(
                                      color: Colors.white,
                                      style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(Colors.black45)),
                                    ),
                                    SizedBox(
                                      height: olderRoom
                                          ? (MediaQuery.sizeOf(context).height * .24).clamp(96.0, 240.0)
                                          : wide
                                          ? 12
                                          : 32,
                                    ),
                                  ],
                                  Text(
                                    title,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 30,
                                      fontWeight: FontWeight.w900,
                                      height: 1.08,
                                      shadows: [Shadow(color: Colors.black, blurRadius: 10)],
                                    ),
                                  ),
                                  if (subtitle != null)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 8),
                                      child: Text(
                                        subtitle!,
                                        style: TextStyle(
                                          color: cinemaAccent,
                                          fontWeight: FontWeight.w700,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ),
                                  const SizedBox(height: 20),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: EdgeInsets.fromLTRB(wide ? 36 : 18, 0, wide ? 36 : 18, centered ? 68 : 28),
                          child: child,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            if (centered)
              const SafeArea(
                child: Align(
                  alignment: AlignmentDirectional.topStart,
                  child: Padding(
                    padding: EdgeInsetsDirectional.only(start: 20, top: 10),
                    child: BackButton(
                      color: Colors.white,
                      style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(Colors.black45)),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class CinemaTile extends StatefulWidget {
  const CinemaTile({
    super.key,
    required this.label,
    this.subtitle,
    required this.art,
    required this.onTap,
    this.first = false,
    this.compact = false,
  });
  final bool compact;
  final String label;
  final String? subtitle;
  final Widget art;
  final VoidCallback onTap;
  final bool first;
  @override
  State<CinemaTile> createState() => _CinemaTileState();
}

class _CinemaTileState extends State<CinemaTile> {
  bool focused = false;
  @override
  Widget build(BuildContext context) {
    final cinema = PlatformDetector.isTV() && KidsProfileService.instance.usesAfterglow;
    return AnimatedContainer(
      duration: cinema ? KidsStyle.motion(context, 180) : Duration.zero,
      curve: Curves.easeOutCubic,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: cinema && focused
            ? [BoxShadow(color: cinemaAccent.withValues(alpha: .32), blurRadius: 18)]
            : const [],
      ),
      foregroundDecoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          width: focused ? (PlatformDetector.isTV() ? 5 : 4) : 1,
          color: focused ? cinemaAccent : Colors.white24,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (cinema)
              AnimatedScale(
                scale: focused && !KidsStyle.reduceMotion(context) ? 1.045 : 1,
                duration: KidsStyle.motion(context, 280),
                curve: Curves.easeOutCubic,
                child: widget.art,
              )
            else
              widget.art,
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Color(0xfa050d20)],
                  stops: [.38, 1],
                ),
              ),
            ),
            Align(
              alignment: widget.compact ? Alignment.bottomCenter : Alignment.bottomLeft,
              child: Padding(
                padding: EdgeInsets.all(widget.compact ? 6 : 14),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: widget.compact ? CrossAxisAlignment.center : CrossAxisAlignment.start,
                  children: [
                    Flexible(
                      child: Text(
                        widget.label,
                        textAlign: widget.compact ? TextAlign.center : TextAlign.start,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: widget.compact ? 13 : 17,
                          fontWeight: FontWeight.w800,
                          height: 1.12,
                        ),
                      ),
                    ),
                    if (widget.subtitle != null)
                      Text(
                        widget.subtitle!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: cinemaAccent, fontWeight: FontWeight.w700),
                      ),
                  ],
                ),
              ),
            ),
            Material(
              color: Colors.transparent,
              child: InkWell(
                autofocus: widget.first && PlatformDetector.isTV(),
                onFocusChange: (v) => setState(
                  () => focused = v && FocusManager.instance.highlightMode == FocusHighlightMode.traditional,
                ),
                onTap: widget.onTap,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Future<T?> familyChoice<T>(
  BuildContext context,
  String title,
  Map<T, String> choices, {
  Widget Function(T)? artwork,
}) async {
  final remote = context.read<CompanionRemoteProvider?>();
  final device = remote?.connectedDevice;
  VoidCallback? cancel;
  final entries = choices.entries.toList();
  try {
    return await Navigator.of(context).push<T>(
      MaterialPageRoute(
        builder: (ctx) => CinemaPage(
          title: title,
          subtitle: artwork == null ? null : t.kidsUi.labelTapYourFavourite,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (remote != null && remote.isHost && remote.isConnected && device != null && entries.length <= 48)
                FilledButton.tonalIcon(
                  icon: const Icon(Icons.phone_android_rounded),
                  onPressed: () {
                    if (remote.connectedDevice?.id != device.id) return;
                    cancel?.call();
                    cancel = remote.inviteFamilyChoice(title, choices.values.toList(), (index) {
                      if (ctx.mounted && ModalRoute.of(ctx)?.isCurrent == true) Navigator.pop(ctx, entries[index].key);
                    });
                  },
                  label: Text(t.kidsUi.chooseDevice(name: device.name)),
                ),
              if (artwork != null)
                LayoutBuilder(
                  builder: (context, bounds) {
                    final columns = (bounds.maxWidth / 156).floor().clamp(2, 6);
                    final width = (bounds.maxWidth - 14 * (columns - 1)) / columns;
                    return Wrap(
                      spacing: 14,
                      runSpacing: 14,
                      children: [
                        for (final entry in entries)
                          SizedBox(
                            width: width,
                            height: width * 1.52,
                            child: CinemaTile(
                              first: entry == entries.first,
                              label: entry.value,
                              art: artwork(entry.key),
                              onTap: () => Navigator.pop(ctx, entry.key),
                            ),
                          ),
                      ],
                    );
                  },
                )
              else
                for (final entry in entries)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: FilledButton.tonalIcon(
                      autofocus: PlatformDetector.isTV() && entry == entries.first,
                      style: FilledButton.styleFrom(minimumSize: const Size(0, 58)),
                      icon: Icon(
                        entry.key == 'deny'
                            ? Icons.close_rounded
                            : entry.key == 'once'
                            ? Icons.looks_one_rounded
                            : Icons.check_circle_rounded,
                      ),
                      onPressed: () => Navigator.pop(ctx, entry.key),
                      label: Text(entry.value),
                    ),
                  ),
              TextButton(onPressed: () => Navigator.pop(ctx), child: Text(t.kidsUi.labelDecideLater)),
            ],
          ),
        ),
      ),
    );
  } finally {
    cancel?.call();
  }
}

class CinemaIntro extends StatefulWidget {
  const CinemaIntro({super.key, required this.scene, required this.title, required this.ready});
  final String scene, title;
  final ValueNotifier<bool> ready;
  @override
  State<CinemaIntro> createState() => _CinemaIntroState();
}

class _CinemaIntroState extends State<CinemaIntro> {
  bool skipped = false;
  @override
  Widget build(BuildContext context) => ValueListenableBuilder<bool>(
    valueListenable: widget.ready,
    builder: (context, ready, _) => ready
        ? const SizedBox.shrink()
        : skipped
        ? IgnorePointer(
            child: Center(child: CircularProgressIndicator(color: cinemaAccent)),
          )
        : Material(
            color: cinemaBackground,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(cinemaAsset('theatre-${cinemaScenes[widget.scene] ?? 0}'), fit: BoxFit.cover),
                const ColoredBox(color: Colors.black38),
                if (!KidsStyle.reduceMotion(context))
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: .51, end: 0),
                    duration: const Duration(milliseconds: 1150),
                    curve: Curves.easeInOutCubic,
                    builder: (_, amount, _) => Stack(
                      fit: StackFit.expand,
                      children: [
                        for (final side in [Alignment.centerLeft, Alignment.centerRight])
                          Align(
                            alignment: side,
                            child: FractionallySizedBox(
                              widthFactor: amount,
                              heightFactor: 1,
                              child: const DecoratedBox(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [Color(0xff420421), Color(0xffbe2547), Color(0xff520927)],
                                    end: Alignment(-.6, 0),
                                    tileMode: TileMode.mirror,
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          widget.title,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            fontSize: 30,
                            shadows: [Shadow(color: Colors.black, blurRadius: 10)],
                          ),
                        ),
                        Text(t.kidsUi.labelGettingYourMovieReady, style: TextStyle(color: cinemaAccent, fontSize: 17)),
                      ],
                    ),
                  ),
                ),
                SafeArea(
                  child: Align(
                    alignment: Alignment.bottomRight,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: FilledButton.tonal(
                        onPressed: () => setState(() => skipped = true),
                        child: Text(t.kidsUi.labelSkipIntro),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
  );
}

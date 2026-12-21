import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../focus/focusable_wrapper.dart';
import '../focus/input_mode_tracker.dart';
import '../i18n/strings.g.dart';
import '../theme/mono_theme.dart';
import '../utils/app_identity.dart';
import '../utils/platform_detector.dart';

/// Keep the guide chrome stable while the user previews different themes.
class StudioSurface extends StatelessWidget {
  const StudioSurface({super.key, required this.child, this.soft = false});

  final Widget child;
  final bool soft;

  @override
  Widget build(BuildContext context) {
    final theme = monoTheme(MonoPalette.lurokaElectric);
    final size = MediaQuery.sizeOf(context);
    final portrait = size.width < 740 || size.height > size.width;
    return Theme(
      data: theme.copyWith(
        platform: Theme.of(context).platform,
        scaffoldBackgroundColor: Colors.transparent,
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            minimumSize: const Size(48, 48),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            backgroundColor: theme.colorScheme.primary,
            foregroundColor: theme.colorScheme.onPrimary,
            textStyle: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
      ),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: theme.scaffoldBackgroundColor,
        body: Stack(
          fit: StackFit.expand,
          children: [
            if (portrait)
              Align(
                alignment: Alignment.topCenter,
                child: SizedBox(
                  height: size.height * .44,
                  width: double.infinity,
                  child: DecoratedBox(
                    position: DecorationPosition.foreground,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          theme.scaffoldBackgroundColor.withValues(alpha: soft ? .87 : .59),
                          theme.scaffoldBackgroundColor,
                        ],
                      ),
                    ),
                    child: Image.asset(
                      'assets/branding/wall-mobile.webp',
                      fit: BoxFit.cover,
                      excludeFromSemantics: true,
                    ),
                  ),
                ),
              )
            else
              Image.asset(
                soft ? 'assets/branding/wall-soft.webp' : 'assets/branding/wall.webp',
                fit: BoxFit.cover,
                alignment: Alignment.centerLeft,
                excludeFromSemantics: true,
                color: soft ? theme.scaffoldBackgroundColor.withValues(alpha: .65) : null,
                colorBlendMode: BlendMode.srcOver,
              ),
            Padding(
              padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
              child: SafeArea(child: child),
            ),
          ],
        ),
      ),
    );
  }
}

class StudioHeader extends StatelessWidget {
  const StudioHeader({super.key, this.step, this.total = 3, this.caption, this.onBack});
  final int? step;
  final int total;
  final String? caption;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final small = box.maxWidth < 580;
      final tight = box.maxWidth < MediaQuery.textScalerOf(context).scale(440);
      final name = ExcludeSemantics(
        child: Text(
          AppIdentity.name,
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: small ? 21 : 25, letterSpacing: -.7),
        ),
      );
      return Row(
        children: [
          if (onBack != null) BackButton(onPressed: onBack),
          SvgPicture.asset(
            'assets/branding/studio-symbol.svg',
            width: small ? 36 : 46,
            semanticsLabel: AppIdentity.name,
          ),
          if (step == null) Flexible(child: name) else if (!tight) name,
          if (caption != null && !small && !tight) ...[
            Container(width: 1, height: 23, margin: const EdgeInsets.symmetric(horizontal: 14), color: Colors.white30),
            Expanded(
              flex: 3,
              child: Text(caption!, style: const TextStyle(fontSize: 15, color: Color(0xffced6ea))),
            ),
          ],
          if (step != null) ...[
            Expanded(
              flex: 3,
              child: Semantics(
                liveRegion: true,
                child: Text(
                  t.onboarding.progress(step: step!, total: total),
                  textAlign: TextAlign.end,
                  style: TextStyle(color: Colors.white, fontSize: small ? 16 : 20, fontWeight: FontWeight.w700),
                ),
              ),
            ),
            const SizedBox(width: 8),
            for (var i = 0; i < total; i++)
              Container(
                width: small ? 21 : 38,
                height: 5,
                margin: const EdgeInsetsDirectional.only(start: 4),
                decoration: BoxDecoration(
                  color: i < step! ? Theme.of(context).colorScheme.primary : const Color(0xff64708c),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
          ],
        ],
      );
    },
  );
}

/// The same scroll subtree survives keyboard insets, even on a short TV.
class OnboardingScaffold extends StatelessWidget {
  const OnboardingScaffold({
    super.key,
    required this.title,
    required this.description,
    required this.child,
    this.step,
    this.progress,
    this.preview,
    this.emblem,
    this.wideForm = false,
    this.welcome = false,
    this.onBack,
    this.subpage = false,
  });
  final String title;
  final String description;
  final String? step;
  final int? progress;
  final Widget child;
  final Widget? preview;
  final Widget? emblem;
  final bool wideForm;
  final bool welcome;
  final VoidCallback? onBack;
  final bool subpage;

  @override
  Widget build(BuildContext context) => StudioSurface(
    soft: preview != null,
    child: LayoutBuilder(
      builder: (context, bounds) {
        final theme = Theme.of(context);
        final screen = MediaQuery.sizeOf(context);
        final wide = bounds.maxWidth >= 740 && screen.width >= screen.height;
        final typing = MediaQuery.viewInsetsOf(context).bottom > 0;
        final mobileWelcome = welcome && PlatformDetector.isMobile(context) && !typing;
        final tablet = PlatformDetector.isMobile(context) && screen.shortestSide >= 600;
        final profile = preview != null;
        final inset = wide ? (bounds.maxWidth * .06).clamp(32.0, 96.0) : 20.0;
        final width = wide
            ? (bounds.maxWidth * (profile || mobileWelcome ? .43 : .37)).clamp(
                emblem != null || step != null ? 400.0 : 342.0,
                550.0,
              )
            : 530.0;
        final compact =
            typing || (wide && (bounds.maxHeight < 510 || profile || step != null || (emblem != null && !wideForm)));
        final showHeader = !subpage && bounds.maxHeight > 260 && (!typing || bounds.maxHeight > 350);
        final top = typing
            ? 8.0
            : wide && !compact
            ? (bounds.maxHeight * .06).clamp(22.0, 60.0)
            : 18.0;
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: inset - 6),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: mobileWelcome && !wide ? width + 12 : 1412),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (showHeader)
                    Padding(
                      padding: EdgeInsets.fromLTRB(6, top, 6, 0),
                      child: StudioHeader(step: progress, onBack: onBack),
                    ),
                  Expanded(
                    child: Align(
                      alignment: mobileWelcome || ((profile || tablet) && !typing)
                          ? Alignment.center
                          : Alignment.topCenter,
                      child: SingleChildScrollView(
                        padding: EdgeInsets.fromLTRB(
                          6,
                          showHeader && !compact
                              ? wide
                                    ? 46
                                    : 36
                              : 9,
                          6,
                          16,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Align(
                                alignment: wide ? AlignmentDirectional.centerStart : Alignment.center,
                                child: ConstrainedBox(
                                  constraints: BoxConstraints(maxWidth: wide && (typing || wideForm) ? 620 : width),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.stretch,
                                    children: [
                                      if (step != null) Text(step!, style: theme.textTheme.labelLarge),
                                      if (!typing || bounds.maxHeight >= 245)
                                        Row(
                                          children: [
                                            if (emblem != null) ...[emblem!, const SizedBox(width: 12)],
                                            Expanded(
                                              child: Text(
                                                title,
                                                style: TextStyle(
                                                  fontSize: typing
                                                      ? 24
                                                      : wide || (mobileWelcome && bounds.maxWidth >= 600)
                                                      ? 34
                                                      : 29,
                                                  height: 1.14,
                                                  letterSpacing: -.9,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      if (!typing && description.isNotEmpty) ...[
                                        const SizedBox(height: 7),
                                        Text(
                                          description,
                                          style: TextStyle(
                                            color: const Color(0xffc7cfe1),
                                            fontSize: compact ? 14 : 16,
                                            height: 1.35,
                                          ),
                                        ),
                                      ],
                                      SizedBox(height: compact ? 9 : 26),
                                      if (profile && !wide && !typing) ...[preview!, const SizedBox(height: 16)],
                                      child,
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            if (wide && profile) Expanded(child: preview!),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    ),
  );
}

class StudioChoice extends StatelessWidget {
  const StudioChoice({
    super.key,
    required this.label,
    required this.leading,
    required this.onPressed,
    this.hint,
    this.trailing,
    this.autofocus = false,
    this.spacious = false,
    this.focusNode,
  });
  final String label;
  final String? hint;
  final Widget? trailing;
  final Widget leading;
  final VoidCallback? onPressed;
  final bool autofocus;
  final bool spacious;
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) => FocusableWrapper(
    focusNode: focusNode,
    autofocus: autofocus && onPressed != null,
    disableScale: true,
    descendantsAreFocusable: false,
    delegateFocusBorder: true,
    canRequestFocus: onPressed != null,
    onSelect: onPressed,
    child: Builder(
      builder: (context) {
        final focused = Focus.of(context).hasFocus && InputModeTracker.isKeyboardMode(context);
        final colors = Theme.of(context).colorScheme;
        final ink = focused ? colors.surface : colors.onSurface;
        return Material(
          color: focused ? colors.onSurface : colors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(13),
            side: focused
                ? BorderSide(color: colors.primary, width: 2, strokeAlign: 4)
                : const BorderSide(color: Colors.white12),
          ),
          child: InkWell(
            onTap: onPressed,
            borderRadius: BorderRadius.circular(13),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: spacious ? 16 : 13, vertical: spacious ? 14 : 11),
              child: Row(
                children: [
                  Container(
                    width: spacious ? 44 : 37,
                    height: spacious ? 44 : 37,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: colors.surfaceDim, borderRadius: BorderRadius.circular(10)),
                    child: IconTheme(
                      data: IconThemeData(color: colors.primary, size: 22),
                      child: leading,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          label,
                          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 17, color: ink),
                        ),
                        if (hint != null)
                          Text(hint!, style: TextStyle(color: ink.withValues(alpha: .78), fontSize: 13)),
                      ],
                    ),
                  ),
                  IconTheme(
                    data: IconThemeData(color: ink),
                    child: trailing ?? const Icon(Icons.chevron_right_rounded),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    ),
  );
}

import 'package:flutter/material.dart';

import '../utils/app_identity.dart';
import 'luroka_mark.dart';
import 'tv_settings_chrome.dart';

/// A quiet, responsive sign-in surface shared by the service connection flows.
class ConnectionSetupScaffold extends StatelessWidget {
  const ConnectionSetupScaffold({
    super.key,
    required this.title,
    required this.description,
    required this.child,
    this.emblem,
    this.canGoBack = true,
  });

  final String title;
  final String description;
  final Widget child;
  final Widget? emblem;
  final bool canGoBack;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final subpage = TvSettingsNavigation.maybeOf(context)?.subpage == true;
    return Scaffold(
      backgroundColor: subpage ? Colors.transparent : colors.surface,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, bounds) {
            // Keyboard insets must not move the form into a different tree:
            // that would dispose the active field halfway through typing.
            final wide =
                MediaQuery.orientationOf(context) == Orientation.landscape &&
                bounds.maxWidth >= 760 &&
                bounds.maxWidth >= MediaQuery.textScalerOf(context).scale(760);
            final compact = bounds.maxWidth < 600;
            final heading = Text(
              title,
              style: (wide ? theme.textTheme.displaySmall : theme.textTheme.headlineMedium)?.copyWith(
                fontWeight: FontWeight.w700,
                letterSpacing: -0.6,
                height: 1.15,
              ),
            );
            final intro = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (emblem != null && compact)
                  Row(
                    children: [
                      emblem!,
                      const SizedBox(width: 14),
                      Expanded(child: heading),
                    ],
                  )
                else ...[
                  if (emblem != null) ...[emblem!, const SizedBox(height: 20)],
                  heading,
                ],
                const SizedBox(height: 12),
                Text(
                  description,
                  style: theme.textTheme.bodyLarge?.copyWith(color: colors.onSurfaceVariant, height: 1.5),
                ),
              ],
            );
            return Column(
              children: [
                if (!subpage)
                  Padding(
                    padding: EdgeInsets.fromLTRB(wide ? 40 : 16, 12, wide ? 40 : 20, 12),
                    child: Row(
                      children: [
                        if (canGoBack && Navigator.of(context).canPop()) ...[
                          const BackButton(),
                          const SizedBox(width: 8),
                        ],
                        const LurokaMark(size: 28),
                        const SizedBox(width: 10),
                        Text(
                          AppIdentity.name,
                          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                  ),
                Expanded(
                  child: Align(
                    alignment: compact ? Alignment.topCenter : Alignment.center,
                    child: SingleChildScrollView(
                      padding: EdgeInsets.symmetric(horizontal: wide ? 48 : 20, vertical: compact ? 16 : 32),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: wide ? 1080 : 520),
                        child: wide
                            ? Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(child: intro),
                                  const SizedBox(width: 48),
                                  Expanded(child: child),
                                ],
                              )
                            : Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  intro,
                                  SizedBox(height: compact ? 20 : 28),
                                  child,
                                ],
                              ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

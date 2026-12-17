import 'package:flutter/material.dart';

import 'onboarding_scaffold.dart';
import 'tv_settings_chrome.dart';

class ConnectionSetupScaffold extends StatelessWidget {
  const ConnectionSetupScaffold({
    super.key,
    required this.title,
    required this.description,
    required this.child,
    this.emblem,
    this.preview,
    this.wideForm = false,
    this.welcome = false,
  });
  final String title;
  final String description;
  final Widget child;
  final Widget? emblem;
  final Widget? preview;
  final bool wideForm;
  final bool welcome;

  @override
  Widget build(BuildContext context) => OnboardingScaffold(
    title: title,
    description: description,
    emblem: emblem,
    preview: preview,
    wideForm: wideForm,
    welcome: welcome,
    subpage: TvSettingsNavigation.maybeOf(context)?.subpage == true,
    onBack: !welcome && Navigator.canPop(context) ? () => Navigator.maybePop(context) : null,
    child: child,
  );
}

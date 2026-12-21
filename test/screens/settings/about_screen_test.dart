import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../test_helpers/cinema_preview.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:luroka/i18n/strings.g.dart';
import 'package:luroka/focus/input_mode_tracker.dart';
import 'package:luroka/screens/settings/about_screen.dart';
import 'package:luroka/screens/settings/privacy_policy_screen.dart';
import 'package:luroka/screens/settings/privacy_policy_content.g.dart';
import 'package:luroka/services/settings_service.dart';
import 'package:luroka/theme/mono_theme.dart';
import 'package:luroka/utils/app_identity.dart';
import 'package:luroka/utils/platform_detector.dart';
import '../../test_helpers/prefs.dart';

void main() {
  setUp(() async {
    resetSharedPreferencesForTest();
    await SettingsService.getInstance();
    LocaleSettings.setLocaleSync(AppLocale.en);
    PackageInfo.setMockInitialValues(
      appName: 'Luroka',
      packageName: 'com.bokrez.luroka',
      version: '2.1.0',
      buildNumber: '42',
      buildSignature: '',
    );
  });
  for (final size in [const Size(320, 640), const Size(960, 540)]) {
    testWidgets('Luroka About describes the product and installed version at $size', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(MaterialApp(theme: monoTheme(MonoPalette.dark), home: const AboutScreen()));
      await tester.pumpAndSettle();
      expect(find.text('Luroka'), findsWidgets);
      expect(find.textContaining('2.1.0'), findsOneWidget);
      expect(find.textContaining('2.1.0 (42)'), findsNothing);
      expect(find.text(t.settingsRedesign.aboutDescription), findsOneWidget);
      expect(find.text('Plex'), findsOneWidget);
      expect(find.text('Jellyfin'), findsOneWidget);
      expect(find.text('Emby'), findsOneWidget);
      expect(find.text(t.about.openSourceLicenses), findsOneWidget);
      expect(find.text(t.about.privacyPolicy), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  testWidgets('About credits Plezy and distinguishes the release list from verified source', (tester) async {
    await tester.pumpWidget(MaterialApp(theme: monoTheme(MonoPalette.dark), home: const AboutScreen()));
    await tester.pumpAndSettle();
    final link = find.text('Source Code & Licensing');
    await tester.ensureVisible(link);
    await tester.tap(link);
    await tester.pumpAndSettle();
    expect(find.textContaining('Edvard Wikhall'), findsOneWidget);
    expect(find.text(AppIdentity.upstreamUrl), findsOneWidget);
    await tester.ensureVisible(find.text('View GPLv3 licence'));
    await tester.tap(find.text('View GPLv3 licence'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Version 3, 29 June 2007'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('TV source QR points to the pinned release or the explicitly labelled fallback', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    PlatformDetector.debugSetIsDesktopOSOverride(false);
    addTearDown(() {
      TvDetectionService.debugSetAppleTVOverride(null);
      PlatformDetector.debugSetIsDesktopOSOverride(null);
    });
    tester.view.physicalSize = const Size(960, 540);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await cinemaFonts(tester);
    PackageInfo.setMockInitialValues(
      appName: 'Luroka',
      packageName: 'com.bokrez.luroka',
      version: '1.4.3',
      buildNumber: '2148',
      buildSignature: '',
    );
    await tester.pumpWidget(
      RepaintBoundary(
        child: InputModeTracker(
          child: MaterialApp(theme: monoTheme(MonoPalette.dark), home: const AboutScreen()),
        ),
      ),
    );
    await tester.pumpAndSettle();
    Future<void> open(String title) async {
      final tile = find.widgetWithText(ListTile, title);
      await tester.ensureVisible(tile);
      tester.widget<ListTile>(tile).focusNode!.requestFocus();
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.select);
      await tester.pumpAndSettle();
    }

    await open('Source Code & Licensing');
    await captureCinema(tester, 'licensing');
    const revision = String.fromEnvironment('LUROKA_SOURCE_COMMIT');
    final pinned = RegExp(r'^[0-9a-f]{40}$').hasMatch(revision);
    await open(pinned ? 'View release-specific source code' : 'Browse release sources');
    expect(find.byType(QrImageView), findsOneWidget);
    expect(find.text('${AppIdentity.sourceUrl}/${pinned ? 'tree/$revision' : 'releases'}'), findsOneWidget);
    await captureCinema(tester, 'qr');
  });

  testWidgets('privacy policy opens the Luroka policy from About', (tester) async {
    const channel = MethodChannel('plugins.flutter.io/url_launcher');
    MethodCall? launched;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
      launched = call;
      return true;
    });
    addTearDown(
      () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(channel, null),
    );

    await tester.pumpWidget(MaterialApp(theme: monoTheme(MonoPalette.dark), home: const AboutScreen()));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text(t.about.privacyPolicy));
    await tester.tap(find.text(t.about.privacyPolicy));
    await tester.pumpAndSettle();

    expect(launched?.method, 'launch');
    expect((launched?.arguments as Map)['url'], 'https://luroka.app/privacy.html');
    expect(AppIdentity.privacyUrl, 'https://luroka.app/privacy.html');
  });

  testWidgets('privacy policy shows its address if no browser is available', (tester) async {
    const channel = MethodChannel('plugins.flutter.io/url_launcher');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
      channel,
      (_) async => false,
    );
    addTearDown(
      () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(channel, null),
    );

    await tester.pumpWidget(MaterialApp(theme: monoTheme(MonoPalette.dark), home: const AboutScreen()));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text(t.about.privacyPolicy));
    await tester.tap(find.text(t.about.privacyPolicy));
    await tester.pumpAndSettle();
    expect(find.textContaining(AppIdentity.privacyUrl), findsOneWidget);
    expect(find.textContaining(t.about.linkOpenFailed), findsOneWidget);
  });

  testWidgets('TV remote can open the privacy policy', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    PlatformDetector.debugSetIsDesktopOSOverride(false);
    addTearDown(() {
      TvDetectionService.debugSetAppleTVOverride(null);
      PlatformDetector.debugSetIsDesktopOSOverride(null);
    });
    const channel = MethodChannel('plugins.flutter.io/url_launcher');
    MethodCall? launched;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
      launched = call;
      return true;
    });
    addTearDown(
      () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(channel, null),
    );

    await tester.pumpWidget(
      InputModeTracker(
        child: MaterialApp(theme: monoTheme(MonoPalette.dark), home: const AboutScreen()),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text(t.about.versionLabel(version: '2.1.0 (42)')), findsOneWidget);
    expect(find.text(t.settingsRedesign.aboutFeatures), findsNothing);
    final versionDetails = find.widgetWithText(ListTile, t.about.versionDetails);
    tester.widget<ListTile>(versionDetails).focusNode!.requestFocus();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(find.text(t.about.packageLine(package: 'com.bokrez.luroka')), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text(t.about.privacyPolicy));
    final tile = find.ancestor(of: find.text(t.about.privacyPolicy), matching: find.byType(ListTile));
    tester.widget<ListTile>(tile).focusNode!.requestFocus();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(launched, isNull);
    expect(find.byType(PrivacyPolicyScreen), findsOneWidget);
    expect(find.text('Last updated: November 12, 2026'), findsOneWidget);
    expect(privacyPolicySections.map((section) => section.heading), contains('Camera and QR scanning'));
    final scroll = tester.state<ScrollableState>(
      find.descendant(of: find.byKey(const ValueKey('privacy-policy-content')), matching: find.byType(Scrollable)),
    );
    expect(scroll.position.pixels, 0);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(scroll.position.pixels, greaterThan(0));
  });
}

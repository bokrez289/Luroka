# Building Luroka

Use the [source revision for your build](SOURCE_CODE.md). For an independent
build, clone `https://github.com/bokrez289/Luroka.git` and check out the
full revision shown in About. Keep generated files, native lockfiles,
`mpv-build.lock.json`, local packages and `shared/apple` together.

Use Flutter 3.47.1 with its bundled Dart SDK and Python 3.10+. See
[CONTRIBUTING.md](CONTRIBUTING.md) for regeneration and setup. From the root:

```sh
flutter pub get --enforce-lockfile --no-example
python3 scripts/checks/release_source.py
flutter analyze --no-pub
flutter test --no-pub test/screens/settings/about_screen_test.dart
```

Android: install JDK 21, the Android SDK and the build tools specified in
`android/app/build.gradle.kts`. Set `ANDROID_HOME`. Run `flutter build apk
--debug --no-pub` for a local build. Platform dependencies are fetched on
first build. Private signing keys are not required for debugging.

Apple: use macOS with Xcode, iOS/tvOS SDKs, CocoaPods and Flutter on PATH.
Set `FLUTTER_ROOT` to the Flutter installation. Use `flutter build ios
--release --no-codesign` for an unpinned test build. For tvOS run
`tvos/scripts/fetch_engine.sh`, `tvos/scripts/pod_install.sh`, then open
`tvos/Runner.xcworkspace` and build Runner for Apple TV. The engine is
pinned in `tvos/engine.version` and verified by the fetch script.

## Release preparation

Use a separate clean checkout per target. First verify anonymous access
to the reviewed full commit and its version tag (e.g. `v1.4.3`).
Check that the build number in `pubspec.yaml` is available on both platforms.
Only after these checks:

```sh
export LUROKA_SOURCE_COMMIT="$(git rev-parse HEAD)"
python3 scripts/checks/release_source.py --production
python3 scripts/checks/capture_release_source_manifest.py > ../source-manifest.json
bash scripts/release/build_apple.sh ios
# In the separate tvOS checkout with the same revision and environment:
bash scripts/release/build_apple.sh tvos
```

For the v1.4.3 GitHub Android downloads, use the same verified revision with
the release signing configuration described in the README. The sideload
numbering series is independent of the Apple build number:

```sh
flutter build apk --release --no-pub --split-per-abi --target-platform android-arm,android-arm64 \
  --build-number=3300 --dart-define=LUROKA_DISTRIBUTION=sideload \
  --dart-define=LUROKA_ANDROID_VARIANT=split --dart-define=LUROKA_SOURCE_COMMIT="$LUROKA_SOURCE_COMMIT"
```

These are unsigned builds, not App Store submissions. For a separately signed
archive preserve the same revision (iOS Flutter `--dart-define=LUROKA_SOURCE_COMMIT=…`,
tvOS Xcode `LUROKA_SOURCE_COMMIT=…`), build number and reviewed build flags.
Use your own signing team and entitlements. Test the final About link and QR
on-device. For each IPA run `python3 scripts/checks/release_source.py --ipa
/absolute/path/to/Luroka.ipa` and `python3 scripts/checks/inspect_apple_license_artifact.py
/absolute/path/to/Luroka.ipa`. Inspect compiled asset catalogs separately.
Retain artifact checksums and dependency/source records outside the checkout.
Local checks cannot establish public availability, rights or bit-for-bit reproducibility.

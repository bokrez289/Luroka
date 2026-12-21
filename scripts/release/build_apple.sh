#!/usr/bin/env bash
# Local builds only. No signing, upload or repository changes.
set -euo pipefail
cd "$(dirname "$0")/../.."
case "${1:-}" in
  ios|tvos) ;;
  *) echo "Usage: bash scripts/release/build_apple.sh ios|tvos" >&2; exit 2 ;;
esac
python3 scripts/checks/release_source.py --production
flutter pub get --enforce-lockfile --no-example
if [[ "$1" == ios ]]; then
  flutter build ios --release --no-codesign --no-pub \
    --dart-define="LUROKA_SOURCE_COMMIT=$LUROKA_SOURCE_COMMIT"
else
  tvos/scripts/fetch_engine.sh
  tvos/scripts/pod_install.sh
  xcodebuild -workspace tvos/Runner.xcworkspace -scheme Runner \
    -configuration Release -destination 'generic/platform=tvOS' \
    CODE_SIGNING_ALLOWED=NO "LUROKA_SOURCE_COMMIT=$LUROKA_SOURCE_COMMIT" \
    -derivedDataPath "$PWD/build/tvos-unsigned" build
fi

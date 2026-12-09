#!/usr/bin/env bash
# Build the Flutter mobile app with its output outside the source tree.
# Usage: scripts/build-mobile.sh [android|ios|test] [debug|release]
#   test: contract schema check, Drift code generation, analyze, unit tests
#
# The Flutter tool always writes to apps/mobile/build/. This script makes that
# path a symlink to $JJ_BUILD_ROOT/mobile, so Flutter, Gradle and Xcode output
# all land outside the repository (mobile spec 4.4). The symlink is git-ignored.
set -euo pipefail
source "$(dirname "$0")/env.sh"

TARGET="${1:-test}"
MODE="$(jj_lower "${2:-debug}")"
APP="$JJ_REPO_ROOT/apps/mobile"
OUT="$JJ_BUILD_ROOT/mobile"

mkdir -p "$OUT"
if [[ -L "$APP/build" ]]; then
  :
elif [[ -e "$APP/build" ]]; then
  echo "Removing in-source build output $APP/build" >&2
  rm -rf "$APP/build"
fi
ln -sfn "$OUT" "$APP/build"

cd "$APP"
flutter pub get

case "$TARGET" in
  test)
    # Data contract (WS1.4): Drift schema copy must match the canonical file,
    # and generated Drift code must be up to date (a stale file shows up as a
    # change in scripts/check-clean-tree.sh).
    "$JJ_REPO_ROOT/scripts/sync-contract-schema.sh" --check
    dart run build_runner build
    flutter analyze
    flutter test
    ;;
  android)
    flutter build apk "--$MODE"
    ;;
  ios)
    # No code signing until an Apple Developer team is configured.
    flutter build ios "--$MODE" --no-codesign
    ;;
  *)
    echo "Unknown target: $TARGET (use test, android or ios)" >&2
    exit 1
    ;;
esac

echo "Mobile output in $OUT"

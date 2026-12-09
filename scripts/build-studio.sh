#!/usr/bin/env bash
# Build Journey Journal Studio (apps/studio) out of source and run its tests.
# Usage: scripts/build-studio.sh [Debug|Release]
# Set JJ_QT_PREFIX to choose a Qt install (default: ~/Qt/6.10.0/macos).
set -euo pipefail
source "$(dirname "$0")/env.sh"

TYPE="$(jj_build_type "${1:-Debug}")"
BUILD_DIR="$JJ_BUILD_ROOT/studio-$(jj_lower "$TYPE")"

QT_ARGS=()
if [[ -n "$JJ_QT_PREFIX" ]]; then
  if [[ ! -d "$JJ_QT_PREFIX/lib/cmake/Qt6" ]]; then
    echo "Qt not found at JJ_QT_PREFIX=$JJ_QT_PREFIX (expected lib/cmake/Qt6)" >&2
    exit 1
  fi
  QT_ARGS=(-DCMAKE_PREFIX_PATH="$JJ_QT_PREFIX")
fi

cmake -S "$JJ_REPO_ROOT/apps/studio" -B "$BUILD_DIR" \
  -DCMAKE_BUILD_TYPE="$TYPE" \
  ${QT_ARGS[@]+"${QT_ARGS[@]}"} ${JJ_CMAKE_LAUNCHER_ARGS[@]+"${JJ_CMAKE_LAUNCHER_ARGS[@]}"}
cmake --build "$BUILD_DIR" --config "$TYPE" --parallel
QT_QPA_PLATFORM="${QT_QPA_PLATFORM:-offscreen}" \
  ctest --test-dir "$BUILD_DIR" --build-config "$TYPE" --output-on-failure

echo "Studio built in $BUILD_DIR"

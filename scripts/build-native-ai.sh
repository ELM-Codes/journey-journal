#!/usr/bin/env bash
# Build the native AI library (native/ai) out of source and run its tests.
# Usage: scripts/build-native-ai.sh [Debug|Release]
set -euo pipefail
source "$(dirname "$0")/env.sh"

TYPE="$(jj_build_type "${1:-Debug}")"
BUILD_DIR="$JJ_BUILD_ROOT/native-ai-$(jj_lower "$TYPE")"

cmake -S "$JJ_REPO_ROOT/native/ai" -B "$BUILD_DIR" \
  -DCMAKE_BUILD_TYPE="$TYPE" ${JJ_CMAKE_LAUNCHER_ARGS[@]+"${JJ_CMAKE_LAUNCHER_ARGS[@]}"}
cmake --build "$BUILD_DIR" --config "$TYPE" --parallel
ctest --test-dir "$BUILD_DIR" --build-config "$TYPE" --output-on-failure

echo "native/ai built in $BUILD_DIR"

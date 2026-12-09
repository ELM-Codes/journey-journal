#!/usr/bin/env bash
# Delete all build output for this repository (the external build root).
set -euo pipefail
source "$(dirname "$0")/env.sh"

case "$JJ_BUILD_ROOT" in
  ""|"/"|"$HOME"|"$JJ_REPO_ROOT"|"$JJ_REPO_ROOT"/*)
    echo "Refusing to delete JJ_BUILD_ROOT=$JJ_BUILD_ROOT" >&2
    exit 1 ;;
esac

echo "Deleting $JJ_BUILD_ROOT"
rm -rf "$JJ_BUILD_ROOT"
rm -f "$JJ_REPO_ROOT/apps/mobile/build"  # symlink only

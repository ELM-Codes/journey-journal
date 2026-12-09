#!/usr/bin/env bash
# Fail if building left untracked or modified files in the working tree.
# Run after a build (CI runs it after every job). Staged changes are ignored,
# so it can also be used locally before the first commit.
set -euo pipefail
cd "$(dirname "$0")/.."

dirty="$(git status --porcelain --untracked-files=all | grep -E '^(\?\?|.[^ ])' || true)"
if [[ -n "$dirty" ]]; then
  echo "Build left files in the source tree (out-of-source rule violated):" >&2
  echo "$dirty" >&2
  echo "Fix: send this output to the external build directory, or add it to .gitignore if it is a tool cache." >&2
  exit 1
fi
echo "Source tree is clean."

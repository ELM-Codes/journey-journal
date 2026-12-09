#!/usr/bin/env bash
# Copy the canonical contract schema into the mobile app's Drift file.
# Usage: scripts/sync-contract-schema.sh          # update the copy
#        scripts/sync-contract-schema.sh --check  # fail if the copy differs (CI)
#
# The canonical schema (database/schema/schema_vN.sql) is the source of truth.
# Drift reads apps/mobile/lib/core/database/contract_v1.drift, which must be a
# byte-identical copy (WS1.4 in the project plan).
set -euo pipefail
cd "$(dirname "$0")/.."

SRC=database/schema/schema_v1.sql
DST=apps/mobile/lib/core/database/contract_v1.drift

if [[ "${1:-}" == "--check" ]]; then
  if ! cmp -s "$SRC" "$DST"; then
    echo "$DST is out of date with $SRC." >&2
    echo "Run scripts/sync-contract-schema.sh, then rebuild Drift code:" >&2
    echo "  (cd apps/mobile && dart run build_runner build)" >&2
    diff -u "$SRC" "$DST" >&2 || true
    exit 1
  fi
  echo "Drift contract schema matches $SRC."
else
  cp "$SRC" "$DST"
  echo "Copied $SRC to $DST"
fi

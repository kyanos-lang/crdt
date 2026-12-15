#!/usr/bin/env bash
# Offline smoke: check library + harness, build, run (expects `crdt_smoke_ok`).
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

if [[ -z "${KYANOS_LIB:-}" ]]; then
  echo "build_smoke: set KYANOS_LIB to your kyanos lib/ directory" >&2
  exit 1
fi

KYANOS="${KYANOS:-kyanos}"
mkdir -p "$ROOT/target"
"$KYANOS" check --manifest-path "$ROOT/kyanos.toml"
"$KYANOS" check --manifest-path "$ROOT/tests/smoke/kyanos.toml"
"$KYANOS" build --manifest-path "$ROOT/tests/smoke/kyanos.toml" -o "$ROOT/target/crdt_smoke"
set +e
out="$("$ROOT/target/crdt_smoke")"
rc=$?
set -e
echo "$out"
if [[ $rc -ne 0 ]] || ! grep -q "crdt_smoke_ok" <<<"$out"; then
  echo "build_smoke: FAILED" >&2
  exit 1
fi

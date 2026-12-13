#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
cd "$ROOT"
VERSION="$(node -p 'require("./package.json").version')"
WORK="$ROOT/dist/fnos/fnpack-src"
OUT="$ROOT/dist/fnos/DockerStart-${VERSION}-x86_64.fpk"
FNPACK="${FNPACK:-${FNOS_FNPACK:-$(command -v fnpack || printf '%s' "$ROOT/tools/fnpack/fnpack")}}"
FNPACK="$(realpath "$FNPACK")"
test -x "$FNPACK" || { echo 'Set FNPACK to the fnpack executable.' >&2; exit 1; }
node scripts/prepare-runtime-native.mjs
node scripts/prepare-fnpack-source.mjs
(cd "$WORK" && "$FNPACK" build)
test -s "$WORK/dockerstart.fpk"
mv "$WORK/dockerstart.fpk" "$OUT"
echo "Built $OUT"

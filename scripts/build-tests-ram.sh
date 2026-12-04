#!/usr/bin/env bash
# Builds only the OrbisARM smoke tests in RAM-backed /run.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
command -v cmake >/dev/null || { echo "cmake missing" >&2; exit 2; }
command -v findmnt >/dev/null || { echo "findmnt missing" >&2; exit 2; }
fs="$(findmnt -nro FSTYPE -T /run 2>/dev/null || true)"
[[ "$fs" == tmpfs ]] || { echo "REFUSED: /run is not tmpfs; no build performed." >&2; exit 2; }
b="/run/orbisarm-build-${UID:-0}"
cmake -S "$ROOT" -B "$b" -DCMAKE_BUILD_TYPE=Release
cmake --build "$b" --parallel "${ORBISARM_JOBS:-2}"
ctest --test-dir "$b" --output-on-failure

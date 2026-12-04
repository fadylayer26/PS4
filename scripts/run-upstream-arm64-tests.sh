#!/usr/bin/env bash
# Runs upstream CPU/JIT phases 5, 13 and 15 on native Linux/AArch64; output under /run.
set -euo pipefail
[[ "$(uname -m)" == aarch64 ]] || { echo "REFUSED: native Linux/AArch64 required." >&2; exit 2; }
command -v findmnt >/dev/null || { echo "findmnt missing" >&2; exit 2; }
fs="$(findmnt -nro FSTYPE -T /run 2>/dev/null || true)"
[[ "$fs" == tmpfs ]] || { echo "REFUSED: /run is not tmpfs." >&2; exit 2; }
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
HARNESS="$ROOT/vendor/orbis-on-macos/scripts/cpu_harness.sh"
[[ -f "$HARNESS" ]] || { echo "Missing upstream CPU harness: $HARNESS" >&2; exit 2; }
export OUT="/run/orbisarm-upstream-cpu-${UID:-0}"
export CXX_NATIVE="${CXX_NATIVE:-g++}"
bash "$HARNESS" 5 13 15

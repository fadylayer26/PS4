#!/usr/bin/env bash
# Safe OrbisARM command dispatcher. It does nothing unless an explicit action is chosen.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT"

usage() {
  cat <<'USAGE'
OrbisARM development helper

Usage:
  bash install.sh --check             Read-only hardware and storage preflight
  sudo bash install.sh --deps         Install development packages into verified Arch USB root
  bash install.sh --build-tests       Build and run OrbisARM smoke tests in RAM (/run tmpfs)
  bash install.sh --upstream-cpu      Run upstream CPU/JIT tests on native Linux/AArch64
  bash install.sh --help              Show this help

Safety:
  - This is not a PS4 game/firmware installer.
  - --deps refuses ChromeOS, eMMC and unknown root storage.
  - Build/test commands require /run to be tmpfs.
  - No command repartitions disks, flashes firmware or modifies ChromeOS boot files.
USAGE
}

case "${1:---help}" in
  --help|-h)
    usage
    ;;
  --check)
    exec bash scripts/preflight.sh
    ;;
  --deps)
    exec bash scripts/install-arch-deps.sh
    ;;
  --build-tests)
    exec bash scripts/build-tests-ram.sh
    ;;
  --upstream-cpu)
    exec bash scripts/run-upstream-arm64-tests.sh
    ;;
  *)
    echo "Unknown option: $1" >&2
    usage >&2
    exit 2
    ;;
esac

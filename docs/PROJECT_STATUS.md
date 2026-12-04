# Project status

**Stage: initial import and ARM64/Linux port scaffold.**

Implemented at OrbisARM root:
- AArch64 instruction encoder for MOVZ W, ADD immediate W and RET.
- Linux/AArch64 JIT smoke probe using RW-to-RX memory transition.
- Encoding regression test.
- Read-only host preflight.
- USB-root guarded Arch build dependency installer.
- RAM-backed build and upstream CPU/JIT test wrappers.

Imported for study and reuse:
- Upstream `orbis-on-macos` source snapshot under `vendor/orbis-on-macos/`.

Not implemented in the Linux port:
- General x86-64 to AArch64 dynamic binary translator (the upstream has a JIT; it has not yet been ported as a full Linux product).
- Linux PS4 loader/HLE runtime.
- Linux GPU renderer or GCN shader backend.
- PS4 game boot on Linux/ARM64.

Do not infer OrbisARM compatibility from the upstream macOS project's compatibility reports.

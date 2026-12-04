# Linux/ARM64 porting notes

The original source is preserved in `vendor/orbis-on-macos/` at the upstream commit recorded in ORIGIN.md. It contains CPU/JIT, ELF, memory, HLE and PM4/GCN components.

The upstream CMake project is macOS-specific: it enables Objective-C++ and requires Metal, AppKit, Foundation, QuartzCore, AudioToolbox, CoreAudio and GameController. It is not a complete Linux build.

The upstream `scripts/cpu_harness.sh` selects native g++ when `uname -m` is aarch64 and builds CPU-side sources only. OrbisARM wraps phases 5, 13 and 15 and stores compiler output under `/run`.

Porting sequence:
1. Run CPU/JIT phases 5, 13 and 15 on native Linux/AArch64.
2. Audit W^X, executable memory and instruction-cache synchronization on the CM1406 kernel.
3. Isolate memory, threading, file, clock, audio, input and display host services.
4. Implement Linux host interfaces while retaining the upstream macOS backend.
5. Verify the actual Mali driver and Vulkan capabilities; `/dev/mali0` alone proves neither Vulkan 1.3 nor any extension.
6. Build a backend-neutral PM4/GCN layer and then a Linux renderer.
7. Grow Orbis HLE through clean-room test programs before testing commercial game data.

# OrbisARM

**An experimental clean-room PlayStation 4 userland emulator port for Linux/ARM64.**

OrbisARM explores running PS4 userland software on AArch64 hosts through x86-64-to-ARM64 dynamic binary translation, Orbis compatibility services, and a portable graphics backend. The first target device is the ASUS Chromebook CM1406 (MediaTek MT8189 / Tarkin, Cortex-A78 + Cortex-A55, Mali-G57).

> **Research status:** early Linux/ARM64 porting scaffold. OrbisARM is not yet a complete Linux PS4 emulator and does not currently claim retail-game compatibility on ARM64.

[![CI](https://github.com/fadylayer26/PS4/actions/workflows/ci.yml/badge.svg?branch=orbisarm%2Finitial-port)](https://github.com/fadylayer26/PS4/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Host](https://img.shields.io/badge/host-Linux%20%2F%20ARM64-brightgreen)](#target-hardware)

## Project goals

- Reuse and port mature clean-room PS4 emulation components instead of rewriting everything.
- Execute guest x86-64 code on ARM64 through an interpreter and a dynamic binary translator (JIT).
- Reproduce documented PS4 userland interfaces (Orbis HLE) needed by homebrew and, later, compatible games.
- Introduce a host-independent GPU abstraction for the PS4 GCN/PM4 pipeline.
- Keep the emulator portable across ARM64 Linux devices; the CM1406 is a development target, not a hard limit.

## Current repository contents

| Component | State |
|---|---|
| Upstream PS4 runtime snapshot | All 208 upstream files imported under `vendor/orbis-on-macos/`, with original blob contents, modes and MIT license preserved |
| AArch64 instruction-emitter smoke test | Implemented for MOVZ, ADD-immediate and RET |
| Linux/ARM64 JIT execution probe | Implemented; must be run on native Linux/AArch64 |
| Upstream CPU/JIT test harness | Wrapper provided for native Linux/AArch64 |
| Linux Orbis platform layer | Not implemented yet |
| Linux GPU backend / GCN-to-Vulkan | Not implemented yet |
| Complete PS4 game boot on Linux/ARM64 | Not implemented yet |

The upstream snapshot is **not** a ready-made Linux build: its main CMake project uses Objective-C++ and Apple frameworks (Metal, AppKit, CoreAudio). Its CPU-only harness is the first reusable validation path on Linux/AArch64. See [docs/PORTING.md](docs/PORTING.md), [ORIGIN.md](ORIGIN.md) and [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

## Target hardware

The first target is the ASUS Chromebook CM1406 / Tarkin (MT8189). The VT2 observations supplied during the initial audit identified ARM64, six Cortex-A55 cores, two Cortex-A78 cores, and a Mali device node. Vulkan support is **not yet verified**. See [docs/TARKIN_HARDWARE.md](docs/TARKIN_HARDWARE.md).

## Safety model

The intended development environment is Arch Linux ARM booted from a removable USB drive on the CM1406.

- Do not repartition, flash, or replace ChromeOS, its firmware, kernel or bootloader.
- Do not run the Arch dependency installer from ChromeOS VT2.
- The dependency installer requires Arch Linux and checks that the root filesystem is backed by USB storage before using pacman.
- Build output is placed in `/run` and the scripts refuse to build there unless it is a tmpfs.
- No installer is intended to write to the internal eMMC. This cannot guarantee that firmware or the host OS never makes background writes.
- No Sony firmware, keys, system modules, game dumps or copyrighted game data are included.

Read [docs/SAFETY.md](docs/SAFETY.md) before running any script.

## Quick start (Arch Linux ARM on external USB)

Clone this repository onto the Arch USB filesystem. First inspect the environment; this command is read-only:

```bash
bash scripts/preflight.sh
```

Install build tools only after Arch has booted from the removable USB. This changes the **external Arch USB installation** by installing packages with pacman; the script refuses ChromeOS and internal eMMC roots:

```bash
sudo bash scripts/install-arch-deps.sh
```

Build and run OrbisARM smoke tests with generated build files under RAM-backed `/run`:

```bash
bash scripts/build-tests-ram.sh
```

Run the upstream CPU/JIT tests on native AArch64 Linux:

```bash
bash scripts/run-upstream-arm64-tests.sh
```

The upstream CPU/JIT suite is more demanding and may expose host-kernel or W^X differences. A failure is useful diagnostic information; it does not mean ChromeOS is damaged.

## Manual build (temporary output only)

```bash
cmake -S . -B /run/orbisarm-build -DCMAKE_BUILD_TYPE=Release
cmake --build /run/orbisarm-build --parallel 2
ctest --test-dir /run/orbisarm-build --output-on-failure
```

The ARM64 execution probe is marked skipped on non-AArch64 hosts. The instruction encoding test runs on any supported C++20 host.

## Development roadmap

1. **CPU validation:** run upstream interpreter/JIT tests on native AArch64 Linux.
2. **Portable CPU core:** isolate CPU execution, memory and JIT code from Apple-only application services.
3. **Linux platform layer:** implement executable-memory, threading, file, clock, audio and input abstractions.
4. **GPU capability audit:** verify the actual Mali driver and Vulkan extensions on the CM1406; `/dev/mali0` alone does not prove Vulkan support.
5. **GPU backend:** define a backend-neutral PM4/GCN interface, then implement a supported Linux renderer.
6. **Orbis HLE:** incrementally implement and test the userland interfaces required by clean-room homebrew.
7. **Compatibility:** test only with homebrew and legally obtained game data supplied by the user.

See [docs/ROADMAP.md](docs/ROADMAP.md).

## Contributing

Contributions are welcome. Read [CONTRIBUTING.md](CONTRIBUTING.md), [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) and [SECURITY.md](SECURITY.md). Keep upstream notices intact and add provenance for every imported component.

## Legal

OrbisARM is an independent clean-room research project and is not affiliated with, endorsed by, or sponsored by Sony Interactive Entertainment. "PlayStation", "PS4" and "Orbis" are trademarks of their respective owner. You must provide your own legally obtained game data. Do not distribute firmware, encryption keys, system modules or copyrighted game content.

## Upstream attribution

The initial code snapshot is from [nacimoualla/orbis-on-macos](https://github.com/nacimoualla/orbis-on-macos), imported at commit `3743444d25effbfb7983348719caac2633cb1c10`. All 208 upstream files are preserved under `vendor/orbis-on-macos/`; its MIT license and copyright notice remain intact. See [ORIGIN.md](ORIGIN.md) and [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

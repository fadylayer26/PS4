# Roadmap

All items below are planned work, not claims of current functionality.

## M0 — Repository and safety baseline
- [x] Preserve upstream source and MIT notices.
- [x] Add Linux/ARM64 smoke build.
- [x] Add read-only host preflight.
- [x] Guard Arch package installation to a positively identified USB-backed root.
- [x] Place builds under RAM-backed /run.
- [ ] Verify CI and run smoke test on CM1406.

## M1 — CPU/JIT validation
- [ ] Run upstream phases 5, 13 and 15 on native AArch64 Linux.
- [ ] Record host-kernel failures.
- [ ] Audit W^X and instruction-cache flush.
- [ ] Differential-test interpreter and JIT.

## M2 — Linux host abstraction
- [ ] Extract CPU and loader from Apple application services.
- [ ] Implement Linux memory, threading, file, clock and event interfaces.
- [ ] Keep macOS backend intact.

## M3 — GPU
- [ ] Identify actual Mali driver and version.
- [ ] Verify Vulkan API version and extensions on Arch.
- [ ] Add headless PM4 decode tests.
- [ ] Implement a supported Linux renderer.

## M4 — Orbis HLE and compatibility
- [ ] Build clean-room homebrew test harness.
- [ ] Implement HLE libraries incrementally with tests.
- [ ] Publish reproducible compatibility reports.
- [ ] Later test legally obtained game data.

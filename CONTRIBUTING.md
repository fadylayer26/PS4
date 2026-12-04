# Contributing

Keep changes small, testable and scoped by subsystem (CPU, loader, memory, HLE, GPU, platform).

- Add regression tests for new instructions, syscalls and GPU behavior.
- Preserve upstream copyright and license notices.
- Record provenance for copied/adapted components.
- Never commit firmware, encryption keys, system modules, game dumps, saves or copyrighted game content.
- Do not add code that repartitions disks, flashes firmware, replaces ChromeOS kernels or writes to internal eMMC.
- Keep generated build output outside the source tree; use /run on CM1406 when tmpfs.

Run `bash scripts/build-tests-ram.sh` and, on native ARM64, `bash scripts/run-upstream-arm64-tests.sh`.
Every PR should list the host, architecture, tests run and any unverified behavior.

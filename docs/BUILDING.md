# Building

Recommended host: Arch Linux ARM booted from the CM1406 USB drive.

1. Read-only inspection: `bash scripts/preflight.sh`.
2. Read `docs/SAFETY.md`.
3. Install tools into the external Arch system: `sudo bash scripts/install-arch-deps.sh`.
4. Build smoke tests in RAM: `bash scripts/build-tests-ram.sh`.
5. Run native CPU/JIT tests: `bash scripts/run-upstream-arm64-tests.sh`.

Manual build:
```bash
cmake -S . -B /run/orbisarm-build -DCMAKE_BUILD_TYPE=Release
cmake --build /run/orbisarm-build --parallel 2
ctest --test-dir /run/orbisarm-build --output-on-failure
```

Both automated build scripts refuse unless /run is tmpfs. The CPU harness does not build the macOS GUI, Metal renderer or CoreAudio backend.

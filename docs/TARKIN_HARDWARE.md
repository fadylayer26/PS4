# CM1406 / Tarkin hardware observations

Captured from the user's ChromeOS VT2 session on 2026-12-04; verify again from Arch Linux USB before relying on these values.

## CPU
- `uname -m`: `aarch64`
- CPU implementer `0x41` (Arm).
- processors 0–5 report CPU part `0xd05` (Cortex-A55).
- processors 6–7 report CPU part `0xd41` (Cortex-A78).

## Memory
- MemTotal: 8072916 kB (reported session).
- MemAvailable: 2429204 kB (varies by running system).

## Graphics
- DRM: `/dev/dri/card0`, `/dev/dri/renderD128`.
- DRM driver: `mediatek-drm`.
- platform driver directory: `mali`.
- device node: `/dev/mali0`.

These observations confirm exposed device interfaces, not Vulkan 1.3 or any specific Vulkan extension. Verify actual Arch driver, API version and extensions after booting from USB.

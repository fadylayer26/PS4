# Security policy

Report issues affecting the loader, CPU/JIT, memory manager, host integration and build scripts through GitHub private vulnerability reporting when available. Otherwise open a minimal issue without a working exploit and request a private contact route.

Treat guest executables as untrusted input. Validate guest addresses and sizes. Keep generated memory W^X. Never run guest code with host privileges. Never put firmware, keys or proprietary system modules in bug reports.

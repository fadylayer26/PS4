# Architecture

```text
PS4 ELF / SELF / PRX
        |
        v
Loader + relocations + NID resolution
        |
        v
Orbis userland compatibility (HLE)
        |
        +-- CPU: x86-64 interpreter / ARM64 JIT
        |
        +-- GPU: PM4 command processor / GCN shaders / host backend
        |
        +-- Host services: virtual memory, threads, files, clocks,
                           audio, input and display
```

Design constraints:
- Guest CPU state is independent of host register allocation.
- The interpreter is the correctness oracle for the JIT.
- Generated code follows W^X; never map pages writable and executable simultaneously.
- GPU decoding is separate from Vulkan, Metal or OpenGL implementations.
- Host services are behind interfaces so the upstream macOS backend and future Linux backends can coexist.

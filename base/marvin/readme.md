# Marvin

Compile statically typed systems and game programs directly to standalone executables in milliseconds using a single self-hosted binary with no LLVM, libc, or external linker. Replaces garbage collection and borrow checking with bulk-reclaimed arenas and regions alongside exhaustive match, zero undefined behavior, stable diagnostic codes, and a built-in graphics and audio standard library.

## Implementation notes

- Upstream public repository: [Jamination/Marvin](https://github.com/Jamination/Marvin).
- Marvin (formerly AL) is a self-hosted 6 MB compiler with its own x86-64 code generator and static linker requiring no LLVM, libc, or external toolchain.
- It uses arena and region memory reclamation with deep `clone`, exhaustive `match`, and a game-oriented standard library covering audio and Direct3D 12 / WebGPU.
- This is an initial catalog manifest authored from public upstream documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Byte-reproducible self-hosting builds and sub-second compilation deliver standalone binaries with deterministic error codes.
- Production backend maturity centers on x86-64 Linux and Windows while ARM64, macOS, and WebAssembly remain experimental.

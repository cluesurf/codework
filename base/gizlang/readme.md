# Gizlang

Gizlang compiles `.giz` programs with TypeScript-style syntax through LLVM to static native binaries, WebAssembly, freestanding firmware, and CUDA, ROCm, and Apple Metal GPU kernels. One toolchain unifies GC-free ordinary data, aliasing and effect checking without lifetime annotations, typed SQL schemas, and `.ghtml` live server-rendered web views.

## Implementation notes

- Upstream public repository: [gizai/gizlang](https://github.com/gizai/gizlang).
- `01-hello-world` adapts the upstream `examples/start/main.giz` greeting and `tests/examples/run.giz` `.giz` import syntax into `code.giz` and `test.giz`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Sharing one type checker across web pages, typed SQL, services, and GPU kernels eliminates cross-language FFI boundaries.
- The toolchain remains a pre-1.0 developer preview without an independent security audit and couples a wide platform surface into one rapidly moving stack.

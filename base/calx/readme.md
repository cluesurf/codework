# Calx

Calx is a general-purpose compiled systems language whose C++ compiler emits C built with Clang across Windows, Linux, and Apple Silicon macOS. It enforces compile-time ownership without a garbage collector, Java-identical deterministic integer and floating-point arithmetic, and compile-time race checking on `parallel for` loops.

## Implementation notes

- Upstream public repository: [ellipog/calx](https://github.com/ellipog/calx).
- `01-hello-world` adapts the upstream `bench/start/hello.calx` minimal entry point into `code.calx` and `test.calx`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Emitting C through Clang with a custom allocator and standard library yields native compute speed and fast incremental rebuilds.
- Strict defaults forbid implicit conversions, dropped values, unused names, and shadowing in an early 0.1 nightly toolchain.

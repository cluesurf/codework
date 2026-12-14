# Rinzu

Develop typed concurrent applications with structured async tasks, isolated CPU workers, and C library interop using fast Cranelift JIT in development and AOT executables for deployment. Combines a Rust-hosted Cranelift JIT/AOT compiler, structured taskScope concurrency, typed throws/nothrow exceptions, and first-class native C FFI blocks.

## Implementation notes

- Upstream public repository: [remi0753/rinzu](https://github.com/remi0753/rinzu).
- Rinzu compiles `.rinzu` files via a Rust/Cranelift toolchain supporting JIT execution (`rinzu run`) and AOT native binaries (`rinzu build`) on macOS arm64 and Linux x86-64.
- It combines garbage collection, structured `taskScope` async concurrency, isolated Workers, `throws`/`nothrow` annotations, and native C SDK blocks.
- This is an initial catalog manifest authored from public upstream documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Fast Cranelift JIT feedback paired with AOT deployment and built-in C bindings streamlines application development.
- The platform matrix currently excludes Windows and omits an explicit open-source license file in the repository.

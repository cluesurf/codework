# Narra

Narra is a self-hosted compiled language pairing TypeScript-inspired syntax with Rust-style enums, exhaustive pattern matching, `Option` and `Result` error values, and garbage-collector-free memory safety via Perceus reference counting with in-place reuse. Its `narrac` compiler emits C to build small native binaries and supports explicit effect annotations such as `uses io`.

## Implementation notes

- Upstream public repository: [lxsmnsyc/narra](https://github.com/lxsmnsyc/narra).
- `01-hello-world` adapts the upstream `testdata/hello.nra` and `testdata/build-targets/cross_hello.nra` entry signature into `code.nra` and `test.nra`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Compiling through a checked-in C seed enables fast parallel module builds and compact native executables without a garbage collector.
- TypeScript-like surface syntax does not accept TypeScript programs directly, and both syntax and standard library modules remain subject to pre-1.0 change.

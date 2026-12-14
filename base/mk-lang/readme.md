# Mk

Mk is a memory-safe systems programming language that compiles through LLVM with ownership and borrowing checked without lifetime annotations, explicit allocation, typed error unions (`WriteError!void`), and explicit I/O handles (`&System`). The unified `mk` CLI builds native binaries, answers compiler queries for humans and AI agents, explores concurrent task schedules, and replays failing races deterministically.

## Implementation notes

- Upstream public repository: [zerodayokay/Mk-Lang](https://github.com/zerodayokay/Mk-Lang).
- Releases publish prebuilt bundles with signed checksums for macOS (aarch64), Linux (x86_64, aarch64), and Windows (x86_64), plus a VS Code `.vsix` extension.
- The `01-hello-world` files use the `hello.mk` program from the upstream README directly and await live toolchain verification in `cluesurf/codework`.

## Trade-offs

- Built-in schedule exploration and `--replay-schedule` make concurrency bugs reproducible across machines and agent sessions without a garbage collector.
- Threading explicit `System` and capability references through signatures adds boilerplate, code generation depends on LLVM, and `.mk` collides with Makefile naming conventions.

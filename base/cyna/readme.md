# Cyna

Cyna is a C-ABI compatible systems language implemented in Zig that emphasizes explicit memory control, value-first containers, distinct owned (`^T`), borrowed (`&T`), and raw (`*T`) pointers, and return-only `T!E` error handling. It compiles through LLVM to native binaries and includes a bytecode VM, formatting tooling, and direct C layout interoperability via `c struct`, `extern c`, and `export c`.

## Implementation notes

- Upstream public repository: [neucine/cyna](https://github.com/neucine/cyna).
- `01-hello-world` adapts the upstream README `puts` and `export c("greet")` examples directly into `code.cy` and `test.cy`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Separating owned, borrowed, and raw pointers while isolating unsafe work inside `unchecked` keeps C-level control readable and predictable.
- Building the compiler from source pins Zig 0.17.0 and a sibling `zig-libs` checkout while keeping the standard library compact.

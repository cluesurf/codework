# Emela

Emela is a statically typed functional language (`.emel`) featuring first-class typed algebraic effects, typed error `escape` blocks, algebraic data types, exhaustive pattern matching, traits with `derive`, and scoped `with` handlers. In the `0.29` series, the Rust-built compiler targets JavaScript on Node 22+ or Bun, WASI 0.3 WebAssembly components via Wasmtime, and native executables via a C11 compiler.

## Implementation notes

- Upstream public repository: [emela-lang/emela](https://github.com/emela-lang/emela).
- `code.emel` is taken directly from `examples/hello/src/main.emel`, and `test.emel` invokes the same `greet` function under `with SystemConsole` to print `Hello, world!`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Separating typed error recovery from lexically scoped capability handlers makes network and console effects trivial to substitute in unit tests via `@test`.
- The compiler evolves rapidly across `0.2x` releases (removing the standalone C target in `0.29` in favor of `--target native`), and native compilation does not yet support Windows.

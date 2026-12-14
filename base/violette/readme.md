# Violette

Violette is a statically typed compiled programming language written in Rust that transpiles `.vio` source files to C99 and compiles them with `clang` or `gcc`. It combines immutable-by-default bindings, null safety, tagged `variant` unions with `match`, block-scoped `defer`, and the `~>` sprout pipeline operator.

## Implementation notes

- Upstream public repository: [Krev3tka/Violette](https://github.com/Krev3tka/Violette).
- `01-hello-world` puts the upstream sprout pipeline example in `code.vio` and the upstream strings and prelude `main` example in `test.vio`, runnable with `violette run`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Transpiling to C99 keeps C FFI direct while enforcing static typing, null safety, and exhaustive variant matching up front.
- Planned Perceus reference counting, dependent types, and an embedded standard library are still unimplemented in release `0.3.0`.

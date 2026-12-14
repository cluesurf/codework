# Vow

Vow is a self-hosted, Rust-bootstrapped native systems language targeting Cranelift directly while lowering `vow` contracts (`requires`, `ensures`, loop `invariant`) to C for ESBMC bounded model checking. It enforces explicit `[io]` effect sets, `linear struct` single-use resources, distinct checked/wrapping arithmetic operators, structured Caller/Callee blame JSON diagnostics, and a compiler-bundled agent skill.

## Implementation notes

- Upstream public repository: [vow-lang/vow](https://github.com/vow-lang/vow).
- `01-hello-world` follows the exact upstream `examples/hello.vow` syntax (`module Hello`, `fn main() -> i32 [io] { print_str("Hello, world!"); 0 }`) with a greeting helper stub in `code.vow`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- ESBMC produces concrete counterexample inputs for CEGIS repair loops while Cranelift compiles standalone native binaries with no GC.
- Bounded verification holds only up to the unwinding depth, and generics, traits, closures, and macros are intentionally omitted.

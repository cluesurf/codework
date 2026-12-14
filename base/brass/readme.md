# Brass

Brass is a statically and structurally typed scripting language (`.cz`) with flexible call-site type inference, records, sum types, exhaustive pattern matching, `T?` nullables, and `T!` `Result` error propagation. Programs execute on an LLVM just-in-time compiler natively or on a matching interpreter for REPL sessions and `wasm32-wasip1`.

## Implementation notes

- Upstream public repository: [brass-cz/brass](https://github.com/brass-cz/brass).
- `code.cz` uses the `Vec2` record and methods example from `examples/18_methods.cz`. `test.cz` provides a minimal `fun main()` program calling `println("Hello, world!")`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Structural subtyping with inferred read-or-copy parameter passing keeps script code terse while still type-checking functions before execution.
- Native JIT compilation requires linking LLVM, and experimental concurrency primitives (`spawn`, `with`, `sync`) are restricted to the native JIT backend.

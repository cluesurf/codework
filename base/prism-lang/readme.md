# Prism (2026)

Prism is a functional programming language by Stephen Diehl with inferred extensible algebraic effect rows, multishot continuations, rank-N polymorphism, typeclasses, deterministic reference counting, and native LLVM codegen (distinct from the 2001 PRISM probabilistic model checker). Programs elaborate to a strict ANF call-by-push-value IR differentially checked against a Lean-modeled CEK interpreter oracle.

## Implementation notes

- Upstream public repository: [sdiehl/prism](https://github.com/sdiehl/prism).
- Supports native LLVM compilation (`prism program.pr -O2 -o out`), interpretation (`prism run program.pr`), optional textual MLIR output, and WebAssembly. The `01-hello-world` files use upstream `tests/projects/hello/src/Greet.pr` and `examples/ad.pr`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Extensible algebraic effect rows, content-addressed builds, and deterministic simulation testing make effectful code composable and reproducible without monad stacks.
- Native codegen requires LLVM 22 and `clang` at runtime, and the language ecosystem is still early at v0.25.0.

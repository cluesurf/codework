# Lom

Lom is a zero-dependency Rust-implemented dynamic language designed around automated compiler-agent repair loops. It executes programs identically on a tree-walking interpreter and a WebAssembly backend, exposes stable diagnostic code registries and confidence-graded `lom fix` plans, and serves as the reference implementation for the ACRI repair-interface specification.

## Implementation notes

- Upstream public repository: [lom-lang/lom](https://github.com/lom-lang/lom).
- `01-hello-world` places a pure `greeting` function in `code.lom` and a `main() -> Unit` calling `println` in `test.lom`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Confidence-graded fixes and an explicit safety axiom avoid silent wrong-variable rewrites during unattended repair loops.
- Dynamic typing and a small 20-keyword surface trade away static contract checking and native ahead-of-time code generation.

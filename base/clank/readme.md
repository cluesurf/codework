# Clank

Clank is a terse, statically typed functional scripting language implemented in Go and compiled to bytecode for a custom stack VM. Its type system combines Koka-style effect rows (`<>`, `<io>`, user-defined resumable effects), numeric refinement predicates checked by an embedded QF_LIA solver, and affine resource types layered over garbage collection so lifetime annotations are unnecessary.

## Implementation notes

- Upstream public repository: [dalurness/clank](https://github.com/dalurness/clank).
- `01-hello-world` puts a pure `greeting : () -> <> Str` function in `code.clk` and `main : () -> <io> ()` calling `print` in `test.clk`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Compact specification size, `clank terse` / `clank pretty` round-tripping, and built-in numeric refinements give strong static guarantees without an external SMT dependency.
- WebAssembly compilation and broader collection refinements remain on the roadmap, and no independent token-cost benchmark is published yet.

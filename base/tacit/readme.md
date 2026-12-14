# Tacit

Tacit is a Rust-implemented LLVM language where the AST is the authoritative program representation. Every valid AST has one byte-exact canonical `.tac` rendering, display names live in `.tacd` JSON sidecars, imports pin exact BLAKE3 definition hashes, syntax errors lower into typed `Hole` nodes, and unit boundaries declare explicit `IO`/`Alloc`/`Mut`/`Div` effect rows.

## Implementation notes

- Upstream public repository: [weetster/tacit](https://github.com/weetster/tacit).
- `01-hello-world` supplies starter `unit` definitions in `code.tac` and `test.tac` matching Tacit's unit/export syntax.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Byte-exact canonical text, BLAKE3-addressed imports, and typed error holes stabilize tooling and partial-program inspection.
- Release artifacts currently target Linux x86-64 with LLVM 19, while refinement types, debugger support, and a public package registry remain deferred.

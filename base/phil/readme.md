# Phil

Phil is a research systems language built around a focused, polarized, intuitionistic substructural dependent type system where system architectures, protocols, and authority contracts are executable and underlying provider implementations can be replaced and certified. Its repository pairs a Haskell checking and LLVM lowering implementation with Rocq correspondence proofs.

## Implementation notes

- Upstream public repository: [abiggerhammer/phil](https://github.com/abiggerhammer/phil).
- `01-hello-world` preserves the upstream `app/LLVMHelloPolicyValidationMain.hs` Haskell driver verbatim in `code.hs` and `test.hs` rather than inventing unverified surface syntax.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification with canonical Phase 1 surface files in `cluesurf/codework`.

## Trade-offs

- Separating source verification, provider qualification, and artifact certification enables strong assurance with compile-time erasure of completed proof machinery.
- Active Phase 1 development leaves portable handoff artifacts and full ordinary-source exit witnesses still in progress alongside steep formal-methods notation.

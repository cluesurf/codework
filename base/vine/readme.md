# Vine

Vine is an experimental multi-paradigm programming language based on interaction nets. Programs written in Rust-inspired syntax with algebraic types, traits, and explicit `&IO` references compile to Ivy interaction combinators and run on the IVM runtime.

## Implementation notes

- Upstream public repository: [VineLang/vine](https://github.com/VineLang/vine) and website [vine.dev](https://vine.dev).
- Ships a Rust workspace containing the `vine` CLI, `ivy` low-level combinator compiler, `ivm` runtime, and `vine-lsp` language server with Tree-sitter grammars.
- Dual-licensed under Apache-2.0 or MIT.

## Trade-offs

- Interaction nets provide deterministic linear/affine memory behavior and inherent parallelism without garbage collection.
- Still pre-1.0 and executes on IVM rather than compiling directly to native CPU machine code.

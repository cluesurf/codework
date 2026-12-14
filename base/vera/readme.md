# Vera

Vera is a Python-implemented verification language compiling to WebAssembly and WASI Preview 2 components. Every function requires `requires`, `ensures`, and `effects` clauses (including first-class `<Inference>` and literal-provenance `<DB>` effects), replaces parameter names with typed De Bruijn slot references (`@Int.0`, `@Int.1`), and verifies obligations with Z3 while falling back to reconciled runtime checks when undecidable.

## Implementation notes

- Upstream public repository: [aallan/vera](https://github.com/aallan/vera).
- `01-hello-world` follows the exact upstream `examples/hello_world.vera` syntax (`public fn main(@Unit -> @Unit) requires(true) ensures(true) effects(<IO>) { IO.print(...) }`) across `code.vera` and `test.vera`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Mandatory contracts, termination checking, stable JSON error codes, and LSP proof-delta methods give agents a tight machine-checkable loop.
- Name-free slot indexing adds cognitive overhead for human readers, Tier 2 hint-guided proving is not yet implemented, and there is no package registry.

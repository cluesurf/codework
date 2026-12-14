# Hale

Hale is a Rust-implemented LLVM and WebAssembly language organized around a recursive hypergraph architecture. State-owning components (`locus`) hold arena-allocated memory without garbage collection or lifetime annotations, communicate over typed topic buses, and are verified against transitive effect certificates and whole-program `claims` with minimal countermodel witnesses.

## Implementation notes

- Upstream public repository: [hale-lang/hale](https://github.com/hale-lang/hale).
- `01-hello-world` puts a pure `@no_syscall @deterministic` `greeting()` helper in `code.hl` and a `fn main()` calling `println` in `test.hl`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Architectural reachability proofs, embedded MCP tooling, and zero async function coloring eliminate whole classes of concurrency and topology bugs.
- Pre-1.0 releases break compatibility without deprecation windows, and API bindings, roles, and fleet composition remain marked experimental.

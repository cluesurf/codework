# Magpie

Magpie is a Rust-implemented LLVM and WebAssembly systems language whose textual source is already in SSA form. Every value is `%`-prefixed and typed at definition, control flow uses explicit basic blocks (`bb0:`, `cbr`, `br`), operations take named fields (`i.add { lhs=%a, rhs=%b }`), and ownership transitions are explicit statements.

## Implementation notes

- Upstream public repository: [magpie-lang/magpie](https://github.com/magpie-lang/magpie).
- `01-hello-world` supplies starter `.mp` SSA modules in `code.mp` and `test.mp` following the upstream `module` / `exports` / `bb0:` structure.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Making SSA and ownership explicit removes operator precedence, implicit coercion, and hidden lifetime rules.
- Explicit IR-level syntax uses more tokens per operation, and the v0.1 workspace does not yet ship an LSP, package registry, or broad standard library.

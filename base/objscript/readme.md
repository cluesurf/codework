# ObjScript

Allow AI agents to emit portable, database-storable scripts in pure JSON that are statically type-checked before running inside fuel-metered host sandboxes. Encodes every statement and expression as a single-key JSON object node with explicit host-granted capabilities, fuel limits, and a shared Rust interpreter compiled to both native CLI and WebAssembly.

## Implementation notes

- Upstream public repository: [Morgandri1/objscript](https://github.com/Morgandri1/objscript).
- ObjScript encodes Turing-complete statically typed scripts as single-key JSON AST objects executed by a Rust interpreter compiled to CLI and WebAssembly.
- Host applications grant typed capabilities and enforce step-fuel, call-depth, and value-size caps.
- This is an initial catalog manifest authored from public upstream documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- JSON syntax eliminates lexer/parser ambiguity for LLM tool generation and database storage while reporting all type errors in one pass.
- Hand-writing nested JSON AST nodes is verbose and the repository is currently an unlicensed proof of concept.

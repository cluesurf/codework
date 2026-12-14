# Knox

Knox is a Wasm-first statically typed programming language implemented in Rust that combines explicit file-based modules, private-by-default struct fields with `@pub(get, set)` generated accessors, and `Option`/`Result` error handling targeting Wasmtime and browsers.

## Implementation notes

- Upstream public repository: [VisionDeCreator/Knox](https://github.com/VisionDeCreator/Knox).
- Multi-crate Rust workspace (`knox_cli`, `knox_compiler`, `knox_syntax`, `knox_codegen_wasm`, `knox_pkg`, `knox_runtime`) plus a VS Code TextMate grammar.
- Licensed under Apache-2.0.

## Trade-offs

- Enforces explicit visibility and generated accessor methods without class inheritance or hidden nulls.
- Early prototype where borrowing codegen, formatting, and package management remain under construction.

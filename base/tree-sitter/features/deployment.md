# Tree-sitter grammar Deployment

Compilation strategies virtual machines targets and binary distribution.

## Native compilation

- Feature slug: `native-compilation`
- Support: built in
- Reference: https://tree-sitter.github.io/tree-sitter/creating-parsers

Compile source code ahead of time into standalone native machine-code executables.

## WebAssembly compilation

- Feature slug: `webassembly-target`
- Support: built in

Compile modules directly to portable WebAssembly binaries for browsers and WASI.

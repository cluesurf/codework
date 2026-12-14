# Linear temporal logic (LTL) Deployment

Compilation strategies virtual machines targets and binary distribution.

## Source to source transpilation

- Feature slug: `source-to-source-transpilation`
- Support: library

Compile into another high-level target language such as JavaScript C or Rust.

## Native compilation

- Feature slug: `native-compilation`
- Support: unsupported

Compile source code ahead of time into standalone native machine-code executables.

## WebAssembly compilation

- Feature slug: `webassembly-target`
- Support: unsupported

Compile modules directly to portable WebAssembly binaries for browsers and WASI.

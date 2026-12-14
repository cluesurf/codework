# Pyfun Deployment

Compilation strategies virtual machines targets and binary distribution.

## Source to source transpilation

- Feature slug: `source-to-source-transpilation`
- Support: built in
- Reference: https://simontreanor.github.io/Pyfun/

Compile into another high-level target language such as JavaScript C or Rust.

## WebAssembly compilation

- Feature slug: `webassembly-target`
- Support: built in

Compile modules directly to portable WebAssembly binaries for browsers and WASI.

## Native compilation

- Feature slug: `native-compilation`
- Support: unsupported
- Reference: https://simontreanor.github.io/Pyfun/

Compile source code ahead of time into standalone native machine-code executables.

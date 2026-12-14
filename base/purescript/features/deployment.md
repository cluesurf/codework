# PureScript Deployment

Compilation strategies virtual machines targets and binary distribution.

## Source to source transpilation

- Feature slug: `source-to-source-transpilation`
- Support: built in

Compile into another high-level target language such as JavaScript C or Rust.

## Multi target single codebase

- Feature slug: `multi-target-single-codebase`
- Support: library

Compile one shared source tree cleanly to multiple distinct runtime ecosystems.

## Native compilation

- Feature slug: `native-compilation`
- Support: unsupported

Compile source code ahead of time into standalone native machine-code executables.

## WebAssembly compilation

- Feature slug: `webassembly-target`
- Support: unsupported

Compile modules directly to portable WebAssembly binaries for browsers and WASI.

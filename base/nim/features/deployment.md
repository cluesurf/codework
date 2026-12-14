# Nim Deployment

Compilation strategies virtual machines targets and binary distribution.

## Multi target single codebase

- Feature slug: `multi-target-single-codebase`
- Support: built in

Compile one shared source tree cleanly to multiple distinct runtime ecosystems.

## Freestanding bare metal mode

- Feature slug: `freestanding-bare-metal-mode`
- Support: built in

Compile without an operating system allocator or standard library runtime.

## Native compilation

- Feature slug: `native-compilation`
- Support: built in

Compile source code ahead of time into standalone native machine-code executables.

## Self hosting compiler

- Feature slug: `self-hosting-compiler`
- Support: built in

Write and bootstrap the language compiler in the language itself.

## Single static binary distribution

- Feature slug: `single-static-binary-distribution`
- Support: built in

Ship a self-contained executable requiring no external runtime or shared libraries.

## Source to source transpilation

- Feature slug: `source-to-source-transpilation`
- Support: built in

Compile into another high-level target language such as JavaScript C or Rust.

## WebAssembly compilation

- Feature slug: `webassembly-target`
- Support: workaround

Compile modules directly to portable WebAssembly binaries for browsers and WASI.

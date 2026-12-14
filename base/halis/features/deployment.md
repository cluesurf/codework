# Halis Deployment

Compilation strategies virtual machines targets and binary distribution.

## Native compilation

- Feature slug: `native-compilation`
- Support: built in
- Reference: https://github.com/mhieuhonda/halis-lang#readme

Compile source code ahead of time into standalone native machine-code executables.

## Reproducible deterministic binaries

- Feature slug: `reproducible-deterministic-binaries`
- Support: built in
- Reference: https://github.com/mhieuhonda/halis-lang#readme

Produce bit-for-bit identical output artifacts from identical source inputs.

## Self hosting compiler

- Feature slug: `self-hosting-compiler`
- Support: built in
- Reference: https://github.com/mhieuhonda/halis-lang#readme

Write and bootstrap the language compiler in the language itself.

## Source to source transpilation

- Feature slug: `source-to-source-transpilation`
- Support: built in
- Reference: https://github.com/mhieuhonda/halis-lang#readme

Compile into another high-level target language such as JavaScript C or Rust.

## WebAssembly compilation

- Feature slug: `webassembly-target`
- Support: built in
- Reference: https://github.com/mhieuhonda/halis-lang#readme

Compile modules directly to portable WebAssembly binaries for browsers and WASI.

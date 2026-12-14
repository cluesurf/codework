# F# Deployment

Compilation strategies virtual machines targets and binary distribution.

## Bytecode virtual machine

- Feature slug: `bytecode-virtual-machine`
- Support: built in

Execute portable instruction bytecode inside a managed runtime engine.

## Just in time compilation

- Feature slug: `just-in-time-compilation`
- Support: built in

Compile hot execution paths dynamically to native machine code at runtime.

## Native AOT image compilation

- Feature slug: `native-aot-image-compilation`
- Support: built in

Compile managed virtual-machine applications ahead of time into instant-start binaries.

## Native compilation

- Feature slug: `native-compilation`
- Support: built in

Compile source code ahead of time into standalone native machine-code executables.

## Self hosting compiler

- Feature slug: `self-hosting-compiler`
- Support: built in

Write and bootstrap the language compiler in the language itself.

## Source interpretation

- Feature slug: `source-interpretation`
- Support: built in

Execute scripts directly from source text or syntax trees without an explicit build step.

## Source to source transpilation

- Feature slug: `source-to-source-transpilation`
- Support: library

Compile into another high-level target language such as JavaScript C or Rust.

## WebAssembly compilation

- Feature slug: `webassembly-target`
- Support: library

Compile modules directly to portable WebAssembly binaries for browsers and WASI.

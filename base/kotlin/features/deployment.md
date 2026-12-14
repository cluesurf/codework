# Kotlin Deployment

Compilation strategies virtual machines targets and binary distribution.

## Multi target single codebase

- Feature slug: `multi-target-single-codebase`
- Support: built in

Compile one shared source tree cleanly to multiple distinct runtime ecosystems.

## Bytecode virtual machine

- Feature slug: `bytecode-virtual-machine`
- Support: built in

Execute portable instruction bytecode inside a managed runtime engine.

## Native compilation

- Feature slug: `native-compilation`
- Support: built in
- Reference: https://kotlinlang.org/docs/home.html

Kotlin/Native compiles via LLVM to standalone binaries and Apple frameworks.

## Self hosting compiler

- Feature slug: `self-hosting-compiler`
- Support: built in

Write and bootstrap the language compiler in the language itself.

## Source to source transpilation

- Feature slug: `source-to-source-transpilation`
- Support: built in

Compile into another high-level target language such as JavaScript C or Rust.

## WebAssembly compilation

- Feature slug: `webassembly-target`
- Support: built in
- Reference: https://kotlinlang.org/docs/home.html

Kotlin/Wasm targeting WasmGC browsers and WASI runtimes.

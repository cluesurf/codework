# Gleam Deployment

Compilation strategies virtual machines targets and binary distribution.

## Multi target single codebase

- Feature slug: `multi-target-single-codebase`
- Support: built in

Compile one shared source tree cleanly to multiple distinct runtime ecosystems.

## Bytecode virtual machine

- Feature slug: `bytecode-virtual-machine`
- Support: built in

Execute portable instruction bytecode inside a managed runtime engine.

## Source to source transpilation

- Feature slug: `source-to-source-transpilation`
- Support: built in

Compile into another high-level target language such as JavaScript C or Rust.

## Native compilation

- Feature slug: `native-compilation`
- Support: unsupported
- Reference: https://tour.gleam.run

Targets Erlang BEAM and JavaScript.

## WebAssembly compilation

- Feature slug: `webassembly-target`
- Support: unsupported
- Reference: https://tour.gleam.run

Targets Erlang BEAM and JavaScript rather than direct WebAssembly.

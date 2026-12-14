# TypeScript Deployment

Compilation strategies virtual machines targets and binary distribution.

## Just in time compilation

- Feature slug: `just-in-time-compilation`
- Support: built in

Compile hot execution paths dynamically to native machine code at runtime.

## Self hosting compiler

- Feature slug: `self-hosting-compiler`
- Support: built in

Write and bootstrap the language compiler in the language itself.

## Source to source transpilation

- Feature slug: `source-to-source-transpilation`
- Support: built in

Compile into another high-level target language such as JavaScript C or Rust.

## Native compilation

- Feature slug: `native-compilation`
- Support: unsupported
- Reference: https://www.typescriptlang.org/docs/

Emits JavaScript rather than native machine code.

## WebAssembly compilation

- Feature slug: `webassembly-target`
- Support: unsupported
- Reference: https://www.typescriptlang.org/docs/

Targets JavaScript runtimes rather than compiling directly to Wasm.

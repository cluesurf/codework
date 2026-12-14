# Ren'Py Deployment

Compilation strategies virtual machines targets and binary distribution.

## Multi target single codebase

- Feature slug: `multi-target-single-codebase`
- Support: built in

Compile one shared source tree cleanly to multiple distinct runtime ecosystems.

## Bytecode virtual machine

- Feature slug: `bytecode-virtual-machine`
- Support: built in

Execute portable instruction bytecode inside a managed runtime engine.

## Source interpretation

- Feature slug: `source-interpretation`
- Support: built in

Execute scripts directly from source text or syntax trees without an explicit build step.

## WebAssembly compilation

- Feature slug: `webassembly-target`
- Support: built in

Compile modules directly to portable WebAssembly binaries for browsers and WASI.

## Native compilation

- Feature slug: `native-compilation`
- Support: unsupported

Compile source code ahead of time into standalone native machine-code executables.

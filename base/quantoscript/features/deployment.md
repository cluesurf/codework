# QuantoScript Deployment

Compilation strategies virtual machines targets and binary distribution.

## Multi target single codebase

- Feature slug: `multi-target-single-codebase`
- Support: built in
- Reference: https://github.com/PySudo/QuantoScript#readme

Compile one shared source tree cleanly to multiple distinct runtime ecosystems.

## Bytecode virtual machine

- Feature slug: `bytecode-virtual-machine`
- Support: built in
- Reference: https://github.com/PySudo/QuantoScript#readme

Execute portable instruction bytecode inside a managed runtime engine.

## Source interpretation

- Feature slug: `source-interpretation`
- Support: built in
- Reference: https://github.com/PySudo/QuantoScript#readme

Execute scripts directly from source text or syntax trees without an explicit build step.

## Source to source transpilation

- Feature slug: `source-to-source-transpilation`
- Support: built in
- Reference: https://github.com/PySudo/QuantoScript#readme

Compile into another high-level target language such as JavaScript C or Rust.

## WebAssembly compilation

- Feature slug: `webassembly-target`
- Support: built in
- Reference: https://github.com/PySudo/QuantoScript#readme

Compile modules directly to portable WebAssembly binaries for browsers and WASI.

## Native compilation

- Feature slug: `native-compilation`
- Support: workaround
- Reference: https://github.com/PySudo/QuantoScript#readme

Compile source code ahead of time into standalone native machine-code executables.

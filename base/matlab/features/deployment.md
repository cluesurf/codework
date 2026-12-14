# MATLAB Deployment

Compilation strategies virtual machines targets and binary distribution.

## Just in time compilation

- Feature slug: `just-in-time-compilation`
- Support: built in

Compile hot execution paths dynamically to native machine code at runtime.

## Source interpretation

- Feature slug: `source-interpretation`
- Support: built in

Execute scripts directly from source text or syntax trees without an explicit build step.

## Native compilation

- Feature slug: `native-compilation`
- Support: library

Compile source code ahead of time into standalone native machine-code executables.

## Source to source transpilation

- Feature slug: `source-to-source-transpilation`
- Support: library

Compile into another high-level target language such as JavaScript C or Rust.

## WebAssembly compilation

- Feature slug: `webassembly-target`
- Support: unsupported

Compile modules directly to portable WebAssembly binaries for browsers and WASI.

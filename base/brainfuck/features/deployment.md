# Brainfuck Deployment

Compilation strategies virtual machines targets and binary distribution.

## Source interpretation

- Feature slug: `source-interpretation`
- Support: built in

Execute scripts directly from source text or syntax trees without an explicit build step.

## WebAssembly compilation

- Feature slug: `webassembly-target`
- Support: built in

Compile modules directly to portable WebAssembly binaries for browsers and WASI.

## Just in time compilation

- Feature slug: `just-in-time-compilation`
- Support: library

Compile hot execution paths dynamically to native machine code at runtime.

## Native compilation

- Feature slug: `native-compilation`
- Support: library

Compile source code ahead of time into standalone native machine-code executables.

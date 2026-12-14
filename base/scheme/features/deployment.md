# Scheme Deployment

Compilation strategies virtual machines targets and binary distribution.

## Native compilation

- Feature slug: `native-compilation`
- Support: built in
- Reference: https://standards.scheme.org

Compile source code ahead of time into standalone native machine-code executables.

## Source interpretation

- Feature slug: `source-interpretation`
- Support: built in

Execute scripts directly from source text or syntax trees without an explicit build step.

## WebAssembly compilation

- Feature slug: `webassembly-target`
- Support: built in

Compile modules directly to portable WebAssembly binaries for browsers and WASI.

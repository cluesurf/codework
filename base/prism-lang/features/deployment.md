# Prism (2026) Deployment

Compilation strategies virtual machines targets and binary distribution.

## Native compilation

- Feature slug: `native-compilation`
- Support: built in
- Reference: https://sdiehl.github.io/prism/spec.html

Compile source code ahead of time into standalone native machine-code executables.

## Source interpretation

- Feature slug: `source-interpretation`
- Support: built in
- Reference: https://sdiehl.github.io/prism/spec.html

Execute scripts directly from source text or syntax trees without an explicit build step.

## WebAssembly compilation

- Feature slug: `webassembly-target`
- Support: built in
- Reference: https://sdiehl.github.io/prism/spec.html

Compile modules directly to portable WebAssembly binaries for browsers and WASI.

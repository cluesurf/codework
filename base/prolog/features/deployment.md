# Prolog Deployment

Compilation strategies virtual machines targets and binary distribution.

## Native compilation

- Feature slug: `native-compilation`
- Support: built in
- Reference: https://www.swi-prolog.org/pldoc/doc_for?object=manual

Compile source code ahead of time into standalone native machine-code executables.

## WebAssembly compilation

- Feature slug: `webassembly-target`
- Support: built in

Compile modules directly to portable WebAssembly binaries for browsers and WASI.

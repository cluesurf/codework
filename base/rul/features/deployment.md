# Rul Deployment

Compilation strategies virtual machines targets and binary distribution.

## Native compilation

- Feature slug: `native-compilation`
- Support: built in

Compile source code ahead of time into standalone native machine-code executables.

## Reproducible deterministic binaries

- Feature slug: `reproducible-deterministic-binaries`
- Support: built in

Produce bit-for-bit identical output artifacts from identical source inputs.

## Single static binary distribution

- Feature slug: `single-static-binary-distribution`
- Support: built in

Ship a self-contained executable requiring no external runtime or shared libraries.

## WebAssembly compilation

- Feature slug: `webassembly-target`
- Support: unsupported

Compile modules directly to portable WebAssembly binaries for browsers and WASI.

# Fortran Deployment

Compilation strategies virtual machines targets and binary distribution.

## Link time optimization

- Feature slug: `link-time-optimization`
- Support: built in

Inline and optimize machine code across separate compilation units during linking.

## Native compilation

- Feature slug: `native-compilation`
- Support: built in

Compile source code ahead of time into standalone native machine-code executables.

## Profile guided optimization

- Feature slug: `profile-guided-optimization`
- Support: built in

Guide compiler inlining and branch layout using real production execution profiles.

## Single static binary distribution

- Feature slug: `single-static-binary-distribution`
- Support: built in

Ship a self-contained executable requiring no external runtime or shared libraries.

## WebAssembly compilation

- Feature slug: `webassembly-target`
- Support: unsupported

Compile modules directly to portable WebAssembly binaries for browsers and WASI.

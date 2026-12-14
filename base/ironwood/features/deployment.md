# Ironwood Deployment

Compilation strategies virtual machines targets and binary distribution.

## Native AOT image compilation

- Feature slug: `native-aot-image-compilation`
- Support: built in

Compile managed virtual-machine applications ahead of time into instant-start binaries.

## Native compilation

- Feature slug: `native-compilation`
- Support: built in

Compile source code ahead of time into standalone native machine-code executables.

## Single static binary distribution

- Feature slug: `single-static-binary-distribution`
- Support: built in

Ship a self-contained executable requiring no external runtime or shared libraries.

## WebAssembly compilation

- Feature slug: `webassembly-target`
- Support: unsupported

Compile modules directly to portable WebAssembly binaries for browsers and WASI.

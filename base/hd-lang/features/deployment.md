# hd-lang Deployment

Compilation strategies virtual machines targets and binary distribution.

## WebAssembly compilation

- Feature slug: `webassembly-target`
- Support: built in
- Reference: https://github.com/HerringtonDarkholme/hd-lang#readme

Compile modules directly to portable WebAssembly binaries for browsers and WASI.

## Native compilation

- Feature slug: `native-compilation`
- Support: unsupported
- Reference: https://github.com/HerringtonDarkholme/hd-lang#readme

Compile source code ahead of time into standalone native machine-code executables.

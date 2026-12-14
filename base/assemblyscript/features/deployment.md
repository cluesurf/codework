# AssemblyScript Deployment

Compilation strategies virtual machines targets and binary distribution.

## Freestanding bare metal mode

- Feature slug: `freestanding-bare-metal-mode`
- Support: built in

Compile without an operating system allocator or standard library runtime.

## Link time optimization

- Feature slug: `link-time-optimization`
- Support: built in

Inline and optimize machine code across separate compilation units during linking.

## WebAssembly compilation

- Feature slug: `webassembly-target`
- Support: built in

Compile modules directly to portable WebAssembly binaries for browsers and WASI.

## Native compilation

- Feature slug: `native-compilation`
- Support: unsupported

Compile source code ahead of time into standalone native machine-code executables.

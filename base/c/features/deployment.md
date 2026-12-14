# C Deployment

Compilation strategies virtual machines targets and binary distribution.

## Freestanding bare metal mode

- Feature slug: `freestanding-bare-metal-mode`
- Support: built in

Compile without an operating system allocator or standard library runtime.

## Link time optimization

- Feature slug: `link-time-optimization`
- Support: built in

Inline and optimize machine code across separate compilation units during linking.

## Native compilation

- Feature slug: `native-compilation`
- Support: built in
- Reference: https://en.cppreference.com/w/c

Compile source code ahead of time into standalone native machine-code executables.

## Self hosting compiler

- Feature slug: `self-hosting-compiler`
- Support: built in

Write and bootstrap the language compiler in the language itself.

## WebAssembly compilation

- Feature slug: `webassembly-target`
- Support: built in

Compile modules directly to portable WebAssembly binaries for browsers and WASI.

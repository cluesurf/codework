# Xu Deployment

Compilation strategies virtual machines targets and binary distribution.

## Freestanding bare metal mode

- Feature slug: `freestanding-bare-metal-mode`
- Support: built in
- Reference: https://github.com/xulang-org/xu#readme

Compile without an operating system allocator or standard library runtime.

## Native compilation

- Feature slug: `native-compilation`
- Support: built in
- Reference: https://github.com/xulang-org/xu#readme

Compile source code ahead of time into standalone native machine-code executables.

## Profile guided optimization

- Feature slug: `profile-guided-optimization`
- Support: built in
- Reference: https://github.com/xulang-org/xu#readme

Guide compiler inlining and branch layout using real production execution profiles.

## Self hosting compiler

- Feature slug: `self-hosting-compiler`
- Support: built in
- Reference: https://github.com/xulang-org/xu#readme

Write and bootstrap the language compiler in the language itself.

## WebAssembly compilation

- Feature slug: `webassembly-target`
- Support: built in
- Reference: https://github.com/xulang-org/xu#readme

Compile modules directly to portable WebAssembly binaries for browsers and WASI.

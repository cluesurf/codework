# Zig Deployment

Compilation strategies virtual machines targets and binary distribution.

## Built in cross compilation

- Feature slug: `built-in-cross-compilation`
- Support: built in

Target foreign operating systems and CPU architectures from one host toolchain.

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
- Reference: https://ziglang.org/documentation/master/

Fast native cross-compilation across targets.

## Reproducible deterministic binaries

- Feature slug: `reproducible-deterministic-binaries`
- Support: built in

Produce bit-for-bit identical output artifacts from identical source inputs.

## Self hosting compiler

- Feature slug: `self-hosting-compiler`
- Support: built in

Write and bootstrap the language compiler in the language itself.

## Single static binary distribution

- Feature slug: `single-static-binary-distribution`
- Support: built in

Ship a self-contained executable requiring no external runtime or shared libraries.

## WebAssembly compilation

- Feature slug: `webassembly-target`
- Support: built in
- Reference: https://ziglang.org/documentation/master/

Built-in wasm32-freestanding and wasm32-wasi cross-compilation.

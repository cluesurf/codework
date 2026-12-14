# Swift Deployment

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
- Reference: https://docs.swift.org/swift-book/

LLVM native executables.

## Single static binary distribution

- Feature slug: `single-static-binary-distribution`
- Support: built in

Ship a self-contained executable requiring no external runtime or shared libraries.

## WebAssembly compilation

- Feature slug: `webassembly-target`
- Support: built in
- Reference: https://docs.swift.org/swift-book/

Official WebAssembly and WASI SDK target.

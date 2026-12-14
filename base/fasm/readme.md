# FASM

FASM (Flat Assembler) is a self-hosting multipass x86 and x86-64 assembler capable of emitting complete ELF64, PE, Mach-O, and flat binary executables directly without an external linker. Its multipass engine resolves minimal branch encodings automatically while giving full control over segment headers and layouts.

## Implementation notes

- Each benchmark keeps pure x86-64 subroutines in `code.asm` included into a single-step `format ELF64 executable 3` program in `test.asm` that assembles directly into a runnable Linux binary.
- `01-hello-world` computes `hello_length = $ - hello_bytes` and outputs `Hello, world!` via Linux `syscall`.
- `02-prime-sieve` runs a byte-array Sieve of Eratosthenes over `0..1000` in a `segment readable writeable` `rb 1001` buffer and verifies `168`.
- `03-dot-product` computes the 64-bit inner product of two eight-element `dq` arrays in `dot_product` and verifies `2040`.

## Trade-offs

- Direct executable emission with zero linker step produces tiny self-contained binaries and fast builds, while FASM's distinct directive syntax and x86-only backend do not integrate with multi-architecture toolchains.

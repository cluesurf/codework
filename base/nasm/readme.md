# NASM

NASM (Netwide Assembler) is a portable Intel-syntax assembler for x86 and x86-64 that targets ELF, Mach-O, Win64, and flat binary formats. Its syntax separates addresses from memory dereferences unambiguously: bare labels denote addresses, square brackets always denote memory operands, and `default rel` enables RIP-relative addressing across 64-bit code.

## Implementation notes

- Each benchmark assembles `code.asm` and `test.asm` into separate ELF64 object files (`nasm -f elf64`) linked with `ld`, using System V AMD64 calling conventions and Linux `syscall` exits.
- `01-hello-world` exports `hello_message`, computes `hello_length equ $ - hello_bytes` at assembly time, and writes `Hello, world!` to standard output.
- `02-prime-sieve` runs a byte-array Sieve of Eratosthenes over `0..1000` in `prime_sieve` using dot-scoped local labels (`.fill_loop`, `.mark_loop`) and verifies `168`.
- `03-dot-product` computes the 64-bit integer inner product of two eight-element `dq` arrays in `dot_product` and verifies `2040`.

## Trade-offs

- Predictable bracket rules, dot-scoped local labels, and a rich preprocessor make NASM straightforward to read and port across operating systems, while limiting target support to x86 and x86-64.

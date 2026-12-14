# YASM

YASM is a modular BSD-licensed rewrite of NASM designed around decoupled syntax parsers (`-p nasm` and `-p gas`), architecture backends, and object-format emitters (`elf64`, `macho64`, `win64`). Under its default NASM parser flavor, it uses `BITS 64`, `DEFAULT REL`, bracketed memory operands, and `GLOBAL`/`EXTERN` linkage directives.

## Implementation notes

- Each benchmark assembles `code.asm` and `test.asm` with `yasm -f elf64 -p nasm` and links them with `ld`, following System V AMD64 calling conventions and Linux `syscall` exits.
- `01-hello-world` exports `hello_message` with assembly-time `EQU` byte length `14` and writes `Hello, world!` to standard output.
- `02-prime-sieve` runs a byte-array Sieve of Eratosthenes over `0..1000` in `prime_sieve`, prints `168`, and verifies the count.
- `03-dot-product` computes the 64-bit integer inner product of two eight-element `DQ` arrays in `dot_product`, prints `2040`, and verifies the result.

## Trade-offs

- Multi-syntax front ends and BSD licensing made YASM widely adopted in multimedia codecs, while upstream ISA extension updates (such as newer AVX-512 and APX encodings) have trailed NASM and GAS.

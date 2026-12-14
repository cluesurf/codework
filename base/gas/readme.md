# GNU Assembler (GAS)

GNU Assembler (`as`, part of GNU Binutils) is the multi-architecture system assembler backing GCC, glibc, and Linux kernel builds. It provides uniform ELF section, symbol-type, symbol-size, alignment, and `.macro`/`.endm` directives across architectures, defaulting to AT&T syntax on x86-64.

## Implementation notes

- Each benchmark keeps ELF-annotated System V AMD64 subroutines in `code.s` (`.globl`, `.type`, `.size`, and `.note.GNU-stack`) linked with a Linux `syscall` harness in `test.s` using `.macro` wrappers.
- `01-hello-world` computes `hello_length = . - hello_bytes` at assembly time and writes `Hello, world!` via `sys_write`.
- `02-prime-sieve` runs a byte-array Sieve of Eratosthenes for `0..1000` in `prime_sieve`, prints `168`, and checks the expected count.
- `03-dot-product` computes the 64-bit integer inner product of two eight-element arrays in `dot_product`, prints `2040`, and verifies the result.

## Trade-offs

- Broad target coverage and tight integration with `gcc`, `ld`, and DWARF debug info make GAS the standard Unix system assembler, while its directive and macro facility is more spartan than dedicated x86 macro assemblers such as NASM or FASM.

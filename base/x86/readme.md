# x86

The 32-bit IA-32 instruction set architecture extends Intel's original 8086 family with flat 32-bit virtual addressing, eight 32-bit general-purpose registers, variable-length CISC instruction encoding, and memory-operand addressing modes.

## Implementation notes

- Each benchmark places a reusable `cdecl` subroutine in `code.s` and a standalone Linux ELF32 `_start` test harness in `test.s` using `int $0x80` system calls.
- `01-hello-world` returns the read-only message pointer and 14-byte length from `hello_message`, then writes `Hello, world!` to standard output.
- `02-prime-sieve` runs a byte-array Sieve of Eratosthenes over `0..1000` in `prime_sieve`, formats the prime count `168`, and exits non-zero if the count mismatches.
- `03-dot-product` computes the 32-bit integer inner product of two eight-element vectors in `dot_product`, verifies the expected result `2040`, and prints it.

## Trade-offs

- Scaled-index memory operands and compact variable-length encodings keep loop bodies dense, while the eight-register general file requires careful callee-saved register preservation (`%ebx`, `%esi`, `%edi`) and stack-based argument passing under `cdecl`.

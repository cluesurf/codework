# ARM

The 32-bit ARM (A32) instruction set is a load-store RISC architecture with sixteen 32-bit registers (`r0` through `r15`), predicated instruction execution, post-indexed memory addressing, and hardware multiply-accumulate (`mla`).

## Implementation notes

- Each benchmark places an AAPCS-compliant subroutine in `code.s` (arguments in `r0` through `r2`, return value in `r0`, unified assembly syntax) and a Linux EABI `_start` test harness in `test.s` using `svc #0` system calls.
- `01-hello-world` returns the message pointer in `r0` and length `14` in `r1`, then writes `Hello, world!` to standard output.
- `02-prime-sieve` implements the byte-array Sieve of Eratosthenes for `0..1000` with predicated early exit (`movlo` and `bxlo`) and verifies the prime count `168`.
- `03-dot-product` uses post-indexed loads (`ldr r4, [r0], #4`) and `mla` accumulation across eight 32-bit integer pairs and verifies the result `2040`.

## Trade-offs

- Predicated execution, barrel-shifted operands, and post-indexed addressing keep inner loops compact without branches, while base ARMv7-A lacks guaranteed hardware integer division and reserves 4 opcode bits per instruction for condition predicates.

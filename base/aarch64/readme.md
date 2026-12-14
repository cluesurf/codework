# AArch64

AArch64 (A64) is the 64-bit execution state of the ARMv8 and ARMv9 architectures. It provides 31 general-purpose 64-bit registers (`x0` through `x30`), a dedicated zero register (`xzr`/`wzr`), fixed 32-bit instruction encoding, and three-operand arithmetic without general instruction predication.

## Implementation notes

- Each benchmark keeps pure leaf AAPCS64 subroutines in `code.s` (`x0` through `x2` inputs, `x0` return) and puts the Linux `svc #0` test harness (`sys_write = 64`, `sys_exit = 93`) in `test.s`.
- `01-hello-world` resolves `hello_bytes` with `adrp` and `:lo12:` page-relative addressing and prints `Hello, world!`.
- `02-prime-sieve` runs a byte-array Sieve of Eratosthenes over `0..1000` using `wzr` stores and `cbz` checks, then prints and verifies `168`.
- `03-dot-product` pairs post-indexed 64-bit loads (`ldr x4, [x0], #8`) with `madd` multiply-accumulate over eight elements and verifies `2040`.

## Trade-offs

- Thirty-one orthogonal registers and uniform 32-bit instruction width simplify superscalar decoding and eliminate stack spills in leaf loops, while replacing 32-bit ARM predication with conditional select instructions (`cset`) and breaking binary compatibility with A32.

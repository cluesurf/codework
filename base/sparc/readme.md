# SPARC

SPARC (64-bit SPARCv9, Linux target `sparc64`) is a big-endian RISC instruction set defined by overlapping circular register windows (`%g`, `%o`, `%l`, `%i`), `save`/`restore` frame transitions, explicit branch delay slots, and 64-bit extended condition codes (`%xcc`).

## Implementation notes

- Each benchmark places a register-windowed subroutine in `code.s` (`save %sp, -176, %sp` entry and `ret` with `restore` in the delay slot) and a Linux SPARC64 `t 0x6d` trap harness (`sys_write = 4`, `sys_exit = 1`) in `test.s`.
- `01-hello-world` resolves `hello_bytes` with `set` under `-mcmodel=medlow`, returns the pointer and length `14` through `%i0` and `%i1`, and writes `Hello, world!`.
- `02-prime-sieve` runs a byte-array Sieve of Eratosthenes over `0..1000` with `%xcc` 64-bit unsigned comparisons and verifies `168`.
- `03-dot-product` accumulates eight 64-bit products using `ldx` and `mulx` and returns the sum `2040` via `restore %l0, %g0, %o0`.

## Trade-offs

- Register windows avoid manual callee-saved register spills for shallow call trees and pack return-value transfer into the `restore` delay slot, while deep recursion triggers window-overflow traps and branch delay slots complicate scheduling.

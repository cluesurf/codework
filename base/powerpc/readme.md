# PowerPC

PowerPC (Power ISA, Linux target `ppc64le`) is a 64-bit load-store RISC architecture with 32 general-purpose registers (`0` through `31`), dedicated Link (`LR`) and Count (`CTR`) special-purpose registers, load-with-update addressing (`ldu`), and multi-field condition registers (`CR0` through `CR7`).

## Implementation notes

- Each benchmark keeps pure ELFv2 leaf subroutines in `code.s` (`r3` through `r5` inputs, `r3` return, `blr` return) and puts the Linux `sc` test harness (`sys_write = 4`, `sys_exit = 1`) in `test.s`.
- `01-hello-world` materializes the 64-bit address of `hello_bytes` without relying on a TOC pointer and writes `Hello, world!` to standard output.
- `02-prime-sieve` runs a byte-array Sieve of Eratosthenes over `0..1000` with indexed byte transfers (`lbzx` and `stbx`) and verifies `168`.
- `03-dot-product` uses `mtctr`, load-doubleword-with-update (`ldu`), and `bdnz` to accumulate eight 64-bit products and verifies `2040`.

## Trade-offs

- Hardware count-register loops (`mtctr`/`bdnz`) and auto-updating loads remove explicit loop-counter and pointer-increment instructions, while register `0` cannot act as an effective-address base and full 64-bit absolute symbol loads require multi-instruction sequences.

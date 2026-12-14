# MIPS

MIPS (MIPS32 Release 2) is a classic pipelined load-store RISC instruction set with 32 general-purpose registers (`$zero` through `$ra`), fixed 32-bit instructions, no condition-code flags, and architectural branch delay slots in pre-R6 revisions.

## Implementation notes

- Each benchmark assembles under `.set noreorder` with explicit branch delay slots in `code.s` using O32 ABI conventions (`$a0` through `$a2` inputs, `$v0` return) and a Linux O32 `syscall` harness (`sys_write = 4004`, `sys_exit = 4001`) in `test.s`.
- `01-hello-world` returns the message address in `$v0` and length `14` in `$v1`, then prints `Hello, world!`.
- `02-prime-sieve` implements the byte-array Sieve of Eratosthenes for `0..1000` with `sltu` unsigned bounds comparisons and verifies `168`.
- `03-dot-product` computes the 32-bit inner product of two eight-element vectors using MIPS32 `mul` and verifies `2040`.

## Trade-offs

- Fixed-width three-operand encoding and a hardwired `$zero` register yield simple scalar pipelines, while exposed branch delay slots and the lack of indexed base-plus-register addressing add scheduling and address-arithmetic overhead.

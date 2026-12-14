# IBM Z

IBM Z (z/Architecture, Linux target `s390x`) is a big-endian 64-bit CISC mainframe instruction set descended from System/360. It provides sixteen 64-bit general-purpose registers (`%r0` through `%r15`), relative addressing via `larl`, memory-operand arithmetic instructions, and counted loop branches (`brctg`).

## Implementation notes

- Each benchmark keeps z/Architecture ELF ABI subroutines in `code.s` (arguments in `%r2` through `%r4`, return value in `%r2`, link register `%r14`) and puts the Linux `svc 0` test harness (`sys_write = 4`, `sys_exit = 1`) in `test.s`.
- `01-hello-world` resolves the 2-byte-aligned message symbol with `larl` and writes `Hello, world!` to standard output.
- `02-prime-sieve` uses `mvi`, `stc`, `llgc`, and `msgr` with caller-provided save-area spills (`stmg`/`lmg`) across `0..1000` and verifies the count `168`.
- `03-dot-product` multiplies directly from memory via `msg` inside a `brctg` counted loop and verifies `2040`.

## Trade-offs

- Memory-to-register CISC instructions and counted branches compress inner loops and preserve decades of System/360 compatibility, while `%r0` cannot act as an address base or index register and `larl` targets must stay halfword-aligned.

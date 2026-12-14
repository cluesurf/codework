# RISC-V

RISC-V is an open-standard load-store instruction set architecture organized around a minimal base integer set (`RV32I` or `RV64I`) with composable standard extensions (`M` for integer multiply and divide, `A` for atomics, `F` and `D` for floating point, `C` for compressed instructions, and `V` for vectors). It provides 31 general-purpose registers plus a hardwired `zero` register (`x0`) and no condition-code flags or branch delay slots.

## Implementation notes

- Each benchmark targets `RV64IM` with the `LP64` ABI (`a0` through `a2` inputs, `a0` return) in `code.s` and a standalone Linux `ecall` test harness (`sys_write = 64`, `sys_exit = 93`) in `test.s`.
- `01-hello-world` returns the message address and length `14` from `hello_message` and writes `Hello, world!` to standard output.
- `02-prime-sieve` implements the byte-array Sieve of Eratosthenes over `0..1000` using compare-and-branch instructions (`bltu`, `bgtu`, `bleu`) and verifies the count `168`.
- `03-dot-product` accumulates the 64-bit inner product of two eight-element arrays using `RV64M` `mul` and verifies `2040`.

## Trade-offs

- Dropping condition flags, delay slots, and scaled base-plus-index addressing keeps decoder hardware minimal and predictable, while requiring an explicit `add` instruction before indexed byte loads and stores in tight loops.

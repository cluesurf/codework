# 6502

The MOS 6502 is an 8-bit little-endian accumulator microprocessor with a single 8-bit accumulator (`A`), two 8-bit index registers (`X` and `Y`), a 256-byte hardware stack in page `$01`, and fast zero-page memory (`$0000` through `$00FF`) serving as indirect pointer and scratch storage.

## Implementation notes

- Each benchmark uses `ca65` assembler syntax linked with `cl65 -t sim6502` and executed on the `sim65` simulator, keeping pure subroutines in `code.s` and a self-checking `_main` harness in `test.s`.
- `01-hello-world` returns the 16-bit address of `"Hello, world!\n"` in `A`/`X` and byte length `14` in `Y`, then copies and verifies the message in RAM.
- `02-prime-sieve` runs a single-page Sieve of Eratosthenes for `0..200` using zero-page indirect indexed `(sieve_ptr),y` addressing and carry-checked loops, verifying the prime count `46`.
- `03-dot-product` implements an 8x8-to-16-bit shift-and-add multiplier in zero page and accumulates `[1..8] . [10..80]` to verify `2040` (`$07F8`).

## Trade-offs

- Zero-page indirect addressing and short deterministic instruction timings enable compact 8-bit loops, while the absence of hardware multiplication, 16-bit arithmetic registers, and a deep stack forces multi-byte arithmetic into explicit carry chains.

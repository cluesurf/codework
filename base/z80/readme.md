# Z80

The Zilog Z80 is an 8-bit little-endian microprocessor extending the Intel 8080 instruction set with register pairs (`BC`, `DE`, `HL`), shadow register banks, 16-bit index registers (`IX`, `IY`), counted relative loops (`DJNZ`), and hardware block-transfer instructions (`LDIR`).

## Implementation notes

- Each benchmark splits exported subroutines in `code.asm` from a flat-binary verification harness in `test.asm`, linked with `z80asm` from `z88dk` and executed on `z88dk-ticks`.
- `01-hello-world` returns the message address in `HL` and byte count `14` in `BC`, copies `Hello, world!\n` with `LDIR`, and verifies length and boundary bytes before halting.
- `02-prime-sieve` initializes `flags[2..200]` with an overlapping `LDIR` fill, marks composites in a 201-byte buffer, and verifies the prime count `46`.
- `03-dot-product` walks `IX` and `IY` across eight 8-bit pairs with an 8x8-to-16-bit shift-and-add multiplier inside a `DJNZ` loop and verifies `2040` (`$07F8`).

## Trade-offs

- Hardware block transfers (`LDIR`) and 16-bit pair arithmetic (`ADD HL, DE`) speed up memory fills and multi-byte accumulation, while the lack of a hardware multiplier and multi-cycle prefix overhead on `IX`/`IY` operations constrain tight inner loops.

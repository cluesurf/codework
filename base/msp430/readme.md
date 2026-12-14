# MSP430

The Texas Instruments MSP430 is a 16-bit little-endian von Neumann RISC microcontroller architecture built around 27 base instructions, sixteen 16-bit registers (`r0` through `r15`, with `PC`, `SP`, `SR`, and a constant generator in `r0` through `r3`), unified memory addressing, and orthogonal source-before-destination addressing modes.

## Implementation notes

- Each benchmark places EABI subroutines (`r12` through `r14` inputs, `r12` return) in `code.s` and a simulator `main` verification harness in `test.s`, built with `msp430-elf-gcc -msim` and executed under `msp430-elf-run`.
- `01-hello-world` returns the unified-space address of `"Hello, world!\n"` in `r12` and byte length `14` in `r13`, then copies and verifies the buffer.
- `02-prime-sieve` runs a 201-byte Sieve of Eratosthenes for `0..200` with repeated-addition squaring (requiring no hardware multiplier peripheral) and verifies `46`.
- `03-dot-product` streams 16-bit elements via auto-increment `@r12+` and `@r13+` operands through a shift-and-add multiplier (`clrc` and `rrc.w`) and verifies `2040`.

## Trade-offs

- Orthogonal source-and-destination addressing, constant-generator encodings, and unified von Neumann memory yield compact 16-bit firmware, while base devices omit an in-CPU multiply instruction and limit direct addressing to 64 KB without MSP430X extensions.

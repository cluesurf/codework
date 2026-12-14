# AVR

AVR (8-bit ATmega328P) is a modified Harvard RISC microcontroller architecture with 32 general-purpose 8-bit registers (`r0` through `r31`), three 16-bit pointer pairs (`X`, `Y`, `Z`), separate Flash program and SRAM data address spaces, and a two-cycle hardware 8x8 unsigned multiplier (`mul`).

## Implementation notes

- Each benchmark keeps ABI-compliant subroutines (`r25:r24` first argument and return value, `r1` maintained as `__zero_reg__`) in `code.s` and a bare-metal ATmega328P verification entry in `test.s` built with `avr-gcc` and run on `simavr` (`run_avr`).
- `01-hello-world` stores `"Hello, world!\n"` in `.progmem.data` Flash memory and copies it into SRAM using `lpm r18, Z+`.
- `02-prime-sieve` runs a 201-byte SRAM Sieve of Eratosthenes for `0..200` using hardware `mul` for `p * p` and restores `r1` before verifying `46`.
- `03-dot-product` streams two 8-byte SRAM arrays through `X+` and `Z+` into `mul` and 16-bit `add`/`adc` accumulation, verifying `2040` (`0x07F8`).

## Trade-offs

- Thirty-two directly wired ALU registers and single-cycle register operations make AVR predictable and compact for firmware, while modified Harvard separation requires explicit `lpm` loads for Flash constants and `ldi` is restricted to `r16` through `r31`.

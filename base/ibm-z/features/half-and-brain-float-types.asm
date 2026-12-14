.section .rodata
half_a:     .short 0x3E00  # IEEE-754 binary16: 1.5 (2 bytes)
half_b:     .short 0x4080  # IEEE-754 binary16: 2.25 (2 bytes)
half_sum:   .short 0x4380  # IEEE-754 binary16: 3.75 (2 bytes)
half_quant: .short 0x63D1  # IEEE-754 binary16: 1000.5 quantized to 1000.5/1001
.equ half_size, half_b - half_a
.section .text
.globl inspectHalfFloat
inspectHalfFloat:
    lghi %r2, half_size  # 2 bytes per binary16 value
    larl %r1, half_sum
    llgh %r3, 0(%r1)     # 0x4380 (3.75)
    larl %r1, half_quant
    llgh %r4, 0(%r1)     # Quantized 1000.5 bit pattern
    br %r14

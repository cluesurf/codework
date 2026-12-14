# Unsigned 8-bit modulo-256 wrapping: (250 + 10) & 0xFF = 4, (2 - 5) & 0xFF = 253
.globl wrapping_u8
wrapping_u8:
    li 3, 250
    addi 3, 3, 10
    clrlwi 3, 3, 24
    li 4, 2
    addi 4, 4, -5
    clrlwi 4, 4, 24
    blr

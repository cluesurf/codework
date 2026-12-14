.section .rodata
values:
    .quad 10, 20, 30, 40
.section .text
.globl pointerStep
pointerStep:
    larl %r1, values     # ptr = &values[0]
    la %r4, 16(%r1)      # ptr + 2 elements (2 * 8 bytes)
    lg %r2, 0(%r4)       # *(ptr + 2) -> 30
    la %r5, 24(%r1)      # ptr + 3 elements
    sgr %r5, %r1         # Byte difference = 24
    srag %r3, %r5, 3     # Element difference = 3
    br %r14

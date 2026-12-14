.globl shiftDemo
shiftDemo:
    lhi %r2, 3
    sll %r2, 2           # 3 << 2 = 12
    lhi %r3, -16
    sra %r3, 2           # Arithmetic -16 >> 2 = -4
    lhi %r4, -16
    srl %r4, 2           # Logical unsigned 32-bit >> 2 = 1073741820
    br %r14

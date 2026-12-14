.section .rodata
one_f:   .double 1.0
three_f: .double 3.0
.section .text
.globl compareRounding
compareRounding:
    larl %r1, one_f
    ld %f0, 0(%r1)
    ldr %f4, %f0
    larl %r1, three_f
    ld %f2, 0(%r1)
    srnm 2(%r0)          # Round toward +Infinity
    ddbr %f0, %f2        # upwardResult = 1.0 / 3.0
    srnm 3(%r0)          # Round toward -Infinity
    ddbr %f4, %f2        # downwardResult = 1.0 / 3.0
    srnm 0(%r0)          # Restore round-to-nearest-even
    lghi %r2, 0
    cdbr %f0, %f4
    locghih %r2, 1       # 1 when upwardResult > downwardResult
    br %r14

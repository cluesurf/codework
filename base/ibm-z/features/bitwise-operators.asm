.globl bitwiseDemo
bitwiseDemo:
    lghi %r0, 0b1100     # maskA
    lghi %r1, 0b1010     # maskB
    lgr %r2, %r0
    ngr %r2, %r1         # AND -> 0b1000 (8)
    lgr %r3, %r0
    ogr %r3, %r1         # OR  -> 0b1110 (14)
    lgr %r4, %r0
    xgr %r4, %r1         # XOR -> 0b0110 (6)
    lgr %r5, %r0
    xilf %r5, 0b1111     # 4-bit masked NOT -> 0b0011 (3)
    br %r14

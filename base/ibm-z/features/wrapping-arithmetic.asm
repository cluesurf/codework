.globl wrappingU8
wrappingU8:
    lghi %r2, 250
    lghi %r0, 10
    alr %r2, %r0
    nill %r2, 0xFF       # (250 + 10) mod 256 = 4
    lghi %r3, 2
    lghi %r0, 5
    slr %r3, %r0
    nill %r3, 0xFF       # (2 - 5) mod 256 = 253
    br %r14

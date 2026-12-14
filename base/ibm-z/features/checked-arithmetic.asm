.globl checkedAddU8
checkedAddU8:
    # Adds u8 %r2 + %r3; returns sum in %r2 and overflow flag (0/1) in %r3
    agr %r2, %r3
    cghi %r2, 255
    jh .Loverflow
    lghi %r3, 0          # No overflow (200 + 50 -> 250, ok)
    br %r14
.Loverflow:
    lghi %r2, 0
    lghi %r3, 1          # Overflow detected (250 + 10 > 255)
    br %r14

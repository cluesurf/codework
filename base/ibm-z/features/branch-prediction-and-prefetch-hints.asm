.globl sumNonZero
sumNonZero:
    lghi %r0, 0
    ltgr %r3, %r3
    jle .Ldone
.Lloop:
    pfd 1, 64(%r2)       # Read prefetch hint for items[i + 8]
    lg %r4, 0(%r2)
    ltgr %r4, %r4
    jz .Lskip            # Cold branch; non-zero path falls through
    agr %r0, %r4
.Lskip:
    aghi %r2, 8
    brctg %r3, .Lloop
.Ldone:
    lgr %r2, %r0
    br %r14

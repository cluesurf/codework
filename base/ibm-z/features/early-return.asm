.globl first_even
first_even:
    ltgr %r3, %r3
    jle .Lnone
.Lloop:
    lg %r4, 0(%r2)
    tmll %r4, 1
    jz .Lfound
    aghi %r2, 8
    brctg %r3, .Lloop
.Lnone:
    lghi %r2, -1
    br %r14
.Lfound:
    lgr %r2, %r4
    br %r14

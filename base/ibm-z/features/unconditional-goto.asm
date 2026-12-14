.globl process
process:
    lghi %r0, -1
    ltgr %r2, %r2
    jz .Lcleanup
    ltgr %r3, %r3
    jz .Lcleanup
    lghi %r0, 0
    j .Lcleanup
.Lcleanup:
    lgr %r2, %r0
    br %r14

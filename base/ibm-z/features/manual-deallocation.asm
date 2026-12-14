.extern malloc
.extern free
.globl sumAndFree
sumAndFree:
    stmg %r6, %r14, 48(%r15)
    aghi %r15, -160
    lghi %r2, 32
    brasl %r14, malloc@PLT
    lgr %r6, %r2
    mvghi 0(%r6), 5
    mvghi 8(%r6), 10
    mvghi 16(%r6), 15
    mvghi 24(%r6), 20
    lg %r7, 0(%r6)
    ag %r7, 8(%r6)
    ag %r7, 16(%r6)
    ag %r7, 24(%r6)
    lgr %r2, %r6
    brasl %r14, free@PLT
    lghi %r6, 0
    lgr %r2, %r7
    aghi %r15, 160
    lmg %r6, %r14, 48(%r15)
    br %r14

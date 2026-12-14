.extern abs
.section .text
.globl testLibcAbs
testLibcAbs:
    stmg %r6, %r14, 48(%r15)
    aghi %r15, -160
    lghi %r2, -42
    brasl %r14, abs@PLT  # Returns 42
    lgr %r6, %r2
    lghi %r2, 17
    brasl %r14, abs@PLT  # Returns 17
    lgr %r3, %r2
    lgr %r2, %r6
    aghi %r15, 160
    lmg %r6, %r14, 48(%r15)
    br %r14

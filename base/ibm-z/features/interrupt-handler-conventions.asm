.section .data
tickCount:
    .quad 0
saveArea:
    .space 128
oldTimerPsw:
    .quad 0, 0
.section .text
.globl timerInterruptHandler
timerInterruptHandler:
    stmg %r0, %r15, saveArea
    larl %r1, tickCount
    lg %r2, 0(%r1)
    aghi %r2, 1
    stg %r2, 0(%r1)
    lmg %r0, %r15, saveArea
    lpswe oldTimerPsw    # Restore interrupted PSW and return

.section .text
.globl process
process:
    li t0, 0              # status = 0 (failed)
    beqz a0, .Lcleanup    # jump directly if ok1 == 0
    beqz a1, .Lcleanup    # jump directly if ok2 == 0
    li t0, 1              # both steps succeeded
    j .Lcleanup
.Lcleanup:
    mv a0, t0             # shared cleanup executes once
    ret

.section .text
.globl first_even
first_even:
    beqz a1, .Lnot_found
.Lloop:
    lw t0, 0(a0)
    andi t1, t0, 1
    beqz t1, .Lfound
    addi a0, a0, 4
    addi a1, a1, -1
    bnez a1, .Lloop
.Lnot_found:
    li a0, -1
    ret
.Lfound:
    mv a0, t0
    ret

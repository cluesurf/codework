.section .text
.globl sum_non_zero
sum_non_zero:
    li t0, 0                    # sum = 0
    beqz a1, .Ldone
.Lloop:
    prefetch.r 32(a0)           # Zicbop read prefetch for items[i + 8]
    lw t1, 0(a0)
    beqz t1, .Lskip             # cold branch; hot path falls through
    add t0, t0, t1
.Lskip:
    addi a0, a0, 4
    addi a1, a1, -1
    bnez a1, .Lloop
.Ldone:
    mv a0, t0
    ret

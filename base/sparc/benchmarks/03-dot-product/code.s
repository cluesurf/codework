.section .text
.globl dot_product
.type dot_product, #function
dot_product:
    save %sp, -176, %sp
    mov 0, %l0
    brz %i2, .Ldone
    nop

.Ldot_loop:
    ldx [%i0], %l1
    ldx [%i1], %l2
    mulx %l1, %l2, %l3
    add %l0, %l3, %l0
    add %i0, 8, %i0
    add %i1, 8, %i1
    subcc %i2, 1, %i2
    bne %xcc, .Ldot_loop
    nop

.Ldone:
    ret
    restore %l0, %g0, %o0
.size dot_product, .-dot_product

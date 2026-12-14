.section .text
.globl dot_product
.type dot_product, @function
dot_product:
    li t0, 0
    beqz a2, .Ldone

.Ldot_loop:
    ld t1, 0(a0)
    ld t2, 0(a1)
    mul t3, t1, t2
    add t0, t0, t3
    addi a0, a0, 8
    addi a1, a1, 8
    addi a2, a2, -1
    bnez a2, .Ldot_loop

.Ldone:
    mv a0, t0
    ret
.size dot_product, .-dot_product

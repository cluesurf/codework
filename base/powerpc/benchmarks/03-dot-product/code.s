.abiversion 2

.section .text
.globl dot_product
.type dot_product, @function
dot_product:
    li 6, 0
    cmpldi 5, 0
    beq .Ldone

    mtctr 5
    addi 3, 3, -8
    addi 4, 4, -8
.Ldot_loop:
    ldu 7, 8(3)
    ldu 8, 8(4)
    mulld 9, 7, 8
    add 6, 6, 9
    bdnz .Ldot_loop

.Ldone:
    mr 3, 6
    blr
.size dot_product, .-dot_product

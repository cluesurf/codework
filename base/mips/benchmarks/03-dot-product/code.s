.set noreorder

.section .text
.globl dot_product
.type dot_product, @function
dot_product:
    li $v0, 0
    beqz $a2, .Ldone
    nop

.Ldot_loop:
    lw $t0, 0($a0)
    lw $t1, 0($a1)
    mul $t2, $t0, $t1
    addu $v0, $v0, $t2
    addiu $a0, $a0, 4
    addiu $a1, $a1, 4
    addiu $a2, $a2, -1
    bnez $a2, .Ldot_loop
    nop

.Ldone:
    jr $ra
    nop
.size dot_product, .-dot_product

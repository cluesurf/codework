.set noreorder
.section .text
.globl first_even
first_even:
    beq $a1, $zero, not_found
    nop
loop:
    lw $t0, 0($a0)
    andi $t1, $t0, 1
    beq $t1, $zero, found
    nop
    addiu $a0, $a0, 4
    addiu $a1, $a1, -1
    bne $a1, $zero, loop
    nop
not_found:
    jr $ra
    li $v0, -1
found:
    jr $ra
    move $v0, $t0

.set noreorder
.section .text
.globl process
process:
    li $t0, 0
    beq $a0, $zero, cleanup
    nop
    beq $a1, $zero, cleanup
    nop
    li $t0, 1
    j cleanup
    nop
cleanup:
    jr $ra
    move $v0, $t0

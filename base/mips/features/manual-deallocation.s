.set noreorder
.section .text
.extern malloc
.extern free
.globl sum_and_free
sum_and_free:
    addiu $sp, $sp, -32
    sw $ra, 28($sp)
    sw $s0, 24($sp)
    sw $s1, 20($sp)
    jal malloc
    li $a0, 16
    move $s0, $v0          # heap block for [5, 10, 15, 20]
    li $t0, 5
    sw $t0, 0($s0)
    li $t1, 10
    sw $t1, 4($s0)
    li $t2, 15
    sw $t2, 8($s0)
    li $t3, 20
    sw $t3, 12($s0)
    addu $s1, $t0, $t1
    addu $s1, $s1, $t2
    addu $s1, $s1, $t3     # sum == 50
    jal free               # release heap block
    move $a0, $s0
    move $s0, $zero        # set pointer to null
    move $v0, $s1
    lw $s1, 20($sp)
    lw $s0, 24($sp)
    lw $ra, 28($sp)
    jr $ra
    addiu $sp, $sp, 32

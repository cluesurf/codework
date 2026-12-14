.set noreorder
.section .text
.globl fill_scratch_sum
fill_scratch_sum:
    addiu $sp, $sp, -8     # uninitialized 4-byte scratch buffer
    li $t0, 1
    sb $t0, 0($sp)
    li $t0, 2
    sb $t0, 1($sp)
    li $t0, 3
    sb $t0, 2($sp)
    li $t0, 4
    sb $t0, 3($sp)
    lbu $v0, 0($sp)
    lbu $t0, 1($sp)
    addu $v0, $v0, $t0
    lbu $t0, 2($sp)
    addu $v0, $v0, $t0
    lbu $t0, 3($sp)
    addu $v0, $v0, $t0     # sum == 10
    jr $ra
    addiu $sp, $sp, 8

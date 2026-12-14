.set noreorder
.section .text
.extern abs
.globl call_libc_abs
call_libc_abs:
    addiu $sp, $sp, -24
    sw $ra, 20($sp)
    sw $s0, 16($sp)
    jal abs                # call libc abs(-42) -> 42
    li $a0, -42
    move $s0, $v0
    jal abs                # call libc abs(17) -> 17
    li $a0, 17
    move $v1, $v0
    move $v0, $s0
    lw $s0, 16($sp)
    lw $ra, 20($sp)
    jr $ra
    addiu $sp, $sp, 24

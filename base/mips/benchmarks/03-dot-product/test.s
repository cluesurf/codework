.set noreorder

.section .rodata
.align 2
vector_a:
    .word 1, 2, 3, 4, 5, 6, 7, 8
vector_b:
    .word 10, 20, 30, 40, 50, 60, 70, 80

.section .bss
output_buffer:
    .skip 32

.section .text
.globl __start
.type __start, @function
__start:
    la $a0, vector_a
    la $a1, vector_b
    li $a2, 8
    jal dot_product
    nop
    move $s0, $v0

    la $t0, output_buffer
    addiu $t0, $t0, 31
    li $t1, 10
    sb $t1, 0($t0)
    li $t2, 1
    li $t3, 10
.Lformat_loop:
    divu $v0, $t3
    mflo $v0
    mfhi $t4
    addiu $t4, $t4, 48
    addiu $t0, $t0, -1
    sb $t4, 0($t0)
    addiu $t2, $t2, 1
    bnez $v0, .Lformat_loop
    nop

    li $a0, 1
    move $a1, $t0
    move $a2, $t2
    li $v0, 4004
    syscall

    li $t0, 2040
    subu $a0, $s0, $t0
    sltu $a0, $zero, $a0
    li $v0, 4001
    syscall
.size __start, .-__start

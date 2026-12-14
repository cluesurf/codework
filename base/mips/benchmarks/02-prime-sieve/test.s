.set noreorder

.section .bss
.align 2
sieve_flags:
    .skip 1001
output_buffer:
    .skip 32

.section .text
.globl __start
.type __start, @function
__start:
    la $a0, sieve_flags
    li $a1, 1000
    jal prime_sieve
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

    li $t0, 168
    subu $a0, $s0, $t0
    sltu $a0, $zero, $a0
    li $v0, 4001
    syscall
.size __start, .-__start

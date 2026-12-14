.section .bss
.align 8
sieve_flags:
    .skip 1001
output_buffer:
    .skip 32

.section .text
.globl _start
.type _start, @function
_start:
    la a0, sieve_flags
    li a1, 1000
    call prime_sieve
    mv s0, a0

    la t0, output_buffer
    addi t0, t0, 31
    li t1, 10
    sb t1, 0(t0)
    li t1, 1
    li t2, 10
.Lformat_loop:
    divu t3, a0, t2
    remu t4, a0, t2
    addi t4, t4, 48
    addi t0, t0, -1
    sb t4, 0(t0)
    addi t1, t1, 1
    mv a0, t3
    bnez a0, .Lformat_loop

    li a0, 1
    mv a1, t0
    mv a2, t1
    li a7, 64
    ecall

    li t0, 168
    sub a0, s0, t0
    snez a0, a0
    li a7, 93
    ecall
.size _start, .-_start

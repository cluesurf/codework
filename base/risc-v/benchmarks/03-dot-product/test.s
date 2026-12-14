.section .rodata
.align 8
vector_a:
    .quad 1, 2, 3, 4, 5, 6, 7, 8
vector_b:
    .quad 10, 20, 30, 40, 50, 60, 70, 80

.section .bss
output_buffer:
    .skip 32

.section .text
.globl _start
.type _start, @function
_start:
    la a0, vector_a
    la a1, vector_b
    li a2, 8
    call dot_product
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

    li t0, 2040
    sub a0, s0, t0
    snez a0, a0
    li a7, 93
    ecall
.size _start, .-_start

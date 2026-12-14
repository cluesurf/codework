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
.type _start, %function
_start:
    adrp x0, vector_a
    add x0, x0, :lo12:vector_a
    adrp x1, vector_b
    add x1, x1, :lo12:vector_b
    mov x2, #8
    bl dot_product
    mov x19, x0

    adrp x5, output_buffer
    add x5, x5, :lo12:output_buffer
    add x5, x5, #31
    mov w4, #10
    strb w4, [x5]
    mov x6, #1
    mov x2, #10
.Lformat_loop:
    udiv x3, x0, x2
    msub x4, x3, x2, x0
    add w4, w4, #48
    sub x5, x5, #1
    strb w4, [x5]
    add x6, x6, #1
    mov x0, x3
    cbnz x0, .Lformat_loop

    mov x0, #1
    mov x1, x5
    mov x2, x6
    mov x8, #64
    svc #0

    cmp x19, #2040
    cset x0, ne
    mov x8, #93
    svc #0
.size _start, .-_start

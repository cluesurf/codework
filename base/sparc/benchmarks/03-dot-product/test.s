.section .rodata
.align 8
vector_a:
    .xword 1, 2, 3, 4, 5, 6, 7, 8
vector_b:
    .xword 10, 20, 30, 40, 50, 60, 70, 80

.section .bss
output_buffer:
    .skip 32

.section .text
.globl _start
.type _start, #function
_start:
    save %sp, -176, %sp
    set vector_a, %o0
    set vector_b, %o1
    mov 8, %o2
    call dot_product
    nop
    mov %o0, %l7
    mov %o0, %l0

    set output_buffer, %l5
    add %l5, 31, %l5
    mov 10, %l1
    stb %l1, [%l5]
    mov 1, %l6
.Lformat_loop:
    udivx %l0, %l1, %l2
    mulx %l2, %l1, %l3
    sub %l0, %l3, %l4
    add %l4, 48, %l4
    dec %l5
    stb %l4, [%l5]
    inc %l6
    mov %l2, %l0
    brnz %l0, .Lformat_loop
    nop

    mov 1, %o0
    mov %l5, %o1
    mov %l6, %o2
    mov 4, %g1
    t 0x6d

    cmp %l7, 2040
    be %xcc, .Lexit
    mov 0, %o0
    mov 1, %o0
.Lexit:
    mov 1, %g1
    t 0x6d
.size _start, .-_start

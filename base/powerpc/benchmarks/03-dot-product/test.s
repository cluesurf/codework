.abiversion 2

.section .rodata
.align 3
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
    lis 3, vector_a@highest
    ori 3, 3, vector_a@higher
    sldi 3, 3, 32
    oris 3, 3, vector_a@h
    ori 3, 3, vector_a@l
    lis 4, vector_b@highest
    ori 4, 4, vector_b@higher
    sldi 4, 4, 32
    oris 4, 4, vector_b@h
    ori 4, 4, vector_b@l
    li 5, 8
    bl dot_product
    mr 14, 3

    lis 5, output_buffer@highest
    ori 5, 5, output_buffer@higher
    sldi 5, 5, 32
    oris 5, 5, output_buffer@h
    ori 5, 5, output_buffer@l
    addi 5, 5, 31
    li 6, 10
    stb 6, 0(5)
    li 7, 1
    li 8, 10
.Lformat_loop:
    divdu 9, 3, 8
    mulld 10, 9, 8
    subf 10, 10, 3
    addi 10, 10, 48
    addi 5, 5, -1
    stb 10, 0(5)
    addi 7, 7, 1
    mr 3, 9
    cmpldi 3, 0
    bne .Lformat_loop

    li 0, 4
    li 3, 1
    mr 4, 5
    mr 5, 7
    sc

    cmpldi 14, 2040
    beq .Lpass
    li 3, 1
    b .Lexit
.Lpass:
    li 3, 0
.Lexit:
    li 0, 1
    sc
.size _start, .-_start

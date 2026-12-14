.abiversion 2

.section .bss
.align 3
sieve_flags:
    .skip 1001
output_buffer:
    .skip 32

.section .text
.globl _start
.type _start, @function
_start:
    lis 3, sieve_flags@highest
    ori 3, 3, sieve_flags@higher
    sldi 3, 3, 32
    oris 3, 3, sieve_flags@h
    ori 3, 3, sieve_flags@l
    li 4, 1000
    bl prime_sieve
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

    cmpldi 14, 168
    beq .Lpass
    li 3, 1
    b .Lexit
.Lpass:
    li 3, 0
.Lexit:
    li 0, 1
    sc
.size _start, .-_start

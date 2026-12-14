.section .text
.globl _start
.type _start, @function
_start:
    call hello_message
    mv a2, a1
    mv a1, a0
    li a0, 1
    li a7, 64
    ecall

    li a0, 0
    li a7, 93
    ecall
.size _start, .-_start

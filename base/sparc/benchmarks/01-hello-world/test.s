.section .text
.globl _start
.type _start, #function
_start:
    save %sp, -176, %sp
    call hello_message
    nop
    mov %o1, %o2
    mov %o0, %o1
    mov 1, %o0
    mov 4, %g1
    t 0x6d

    mov 0, %o0
    mov 1, %g1
    t 0x6d
.size _start, .-_start

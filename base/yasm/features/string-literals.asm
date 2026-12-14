BITS 64
section .rodata
greeting: db `Hello, "world"\n`, 0
greeting_len equ $ - greeting - 1

section .text
global get_greeting
get_greeting:
    lea rax, [rel greeting]
    mov edx, greeting_len
    ret

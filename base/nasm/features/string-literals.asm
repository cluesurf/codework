section .rodata
greeting: db `Hello, "world"\n`
greeting_len equ $ - greeting

section .text
global last_char
last_char:
    lea rdi, [rel greeting]
    movzx eax, byte [rdi + greeting_len - 1]
    ret

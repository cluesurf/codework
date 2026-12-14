default rel

section .rodata
hello_bytes: db "Hello, world!", 10
hello_length equ $ - hello_bytes

section .text
global hello_message
hello_message:
    lea rax, [hello_bytes]
    mov edx, hello_length
    ret

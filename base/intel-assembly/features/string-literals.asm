; Quoted string literal with embedded double quotes and line feed (0x0A)
section .rodata
    greeting db 'Hello, "world"', 10, 0
    greeting_len equ $ - greeting - 1

section .text
get_greeting:
    lea rax, [rel greeting] ; pointer to null-terminated string
    mov rdx, greeting_len   ; character count including trailing '\n'
    ret

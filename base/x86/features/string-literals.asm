section .rodata
    greeting db `Hello, "world"\n`, 0
    greeting_len equ $ - greeting - 1

section .text
check_greeting:
    mov ecx, greeting_len
    movzx eax, byte [greeting + ecx - 1] ; 0x0A line feed
    ret

format ELF64
public inspect_greeting

section '.rodata'
greeting     db 'Hello, "world"', 10
greeting_len = $ - greeting

section '.text' executable
inspect_greeting:
    lea rax, [greeting]
    mov edx, greeting_len           ; 15 bytes ending in LF (0x0A)
    movzx ecx, byte [rax + rdx - 1] ; 10 (line feed)
    ret

section .rodata
    greeting db `Hello, "world"\n`, 0
    greeting_len equ $ - greeting - 1

section .text
    global get_greeting

; Returns pointer to greeting in rax and byte length in rdx
get_greeting:
    lea rax, [rel greeting]
    mov rdx, greeting_len
    ret

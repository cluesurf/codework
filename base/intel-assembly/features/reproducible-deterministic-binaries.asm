; Deterministic assembly emits identical machine bytes with no build metadata
section .rodata
    msg db "Hello, Ada!", 10
    msg_len equ $ - msg

section .text
    global _start

_start:
    mov eax, 1                      ; sys_write
    mov edi, 1
    lea rsi, [rel msg]
    mov edx, msg_len
    syscall
    mov eax, 60                     ; sys_exit
    xor edi, edi
    syscall

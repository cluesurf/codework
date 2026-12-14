; Deterministic output: no timestamps, fixed alignment, link with --build-id=none
bits 32
section .rodata align=16
    banner db "Hello, Ada!", 10
    banner_len equ $ - banner

section .text align=16
    global _start
_start:
    mov eax, 4
    mov ebx, 1
    mov ecx, banner
    mov edx, banner_len
    int 0x80
    mov eax, 1
    xor ebx, ebx
    int 0x80

BITS 64
section .text
global check_radix
check_radix:
    mov rax, 0b101010
    mov rcx, 52o
    mov rdx, 0x2A
    cmp rax, rcx
    jne .mismatch
    cmp rax, rdx
    jne .mismatch
    mov eax, 1
    ret
.mismatch:
    xor eax, eax
    ret

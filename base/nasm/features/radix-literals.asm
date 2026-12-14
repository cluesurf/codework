section .text
global check_radix
check_radix:
    mov rax, 0b101010
    mov rcx, 0o52
    mov rdx, 0x2A
    cmp rax, rcx
    jne .mismatch
    cmp rax, rdx
    jne .mismatch
    mov rax, 1
    ret
.mismatch:
    xor rax, rax
    ret

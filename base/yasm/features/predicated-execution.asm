BITS 64
section .text
global clamp_positive
clamp_positive:
    xor rax, rax
    cmp rdi, 0
    cmovg rax, rdi
    ret

section .text
global clamp_positive
clamp_positive:
    xor eax, eax
    test rdi, rdi
    cmovg rax, rdi
    ret

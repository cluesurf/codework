format ELF64
public clamp_positive

section '.text' executable
; rdi = signed 64-bit x -> x when x > 0 else 0 using branchless cmovg
clamp_positive:
    xor eax, eax
    test rdi, rdi
    cmovg rax, rdi
    ret

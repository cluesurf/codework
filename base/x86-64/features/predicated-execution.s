section .text
    global clampPositive

; rdi = int64_t x; returns x if x > 0 else 0 with zero branches
clampPositive:
    xor eax, eax
    test rdi, rdi
    cmovg rax, rdi              ; conditional move without branching
    ret

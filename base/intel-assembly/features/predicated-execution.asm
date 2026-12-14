; Branchless clampPositive(x) using x86-64 conditional move
clampPositive:
    xor eax, eax                    ; default result = 0
    test rdi, rdi
    cmovg rax, rdi                  ; predicated select: if x > 0, rax = x
    ret

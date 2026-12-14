; Branchless clamp_positive(edx = x) -> eax = (x > 0 ? x : 0)
clamp_positive:
    xor eax, eax
    test edx, edx
    cmovg eax, edx
    ret

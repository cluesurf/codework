! Branchless clampPositive(%o0) using SPARC V9 conditional move movg
.global clamp_positive
clamp_positive:
    clr %o1
    cmp %o0, 0
    movg %icc, %o0, %o1
    retl
    mov %o1, %o0

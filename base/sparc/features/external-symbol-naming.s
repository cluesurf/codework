! Expose compute_total in the symbol table as math_sum_v1
.global math_sum_v1
.set math_sum_v1, compute_total

compute_total:
    retl
    add %o0, %o1, %o0

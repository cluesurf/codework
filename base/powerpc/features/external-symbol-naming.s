# Export compute_total under the explicit ABI symbol name math_sum_v1
.globl math_sum_v1
.set math_sum_v1, compute_total

compute_total:
    add 3, 3, 4
    blr

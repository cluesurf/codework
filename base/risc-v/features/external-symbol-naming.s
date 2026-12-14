.section .text
.globl math_sum_v1
.set math_sum_v1, compute_total
compute_total:
    addw a0, a0, a1       # exported as symbol math_sum_v1
    ret

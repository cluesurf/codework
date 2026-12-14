.section .text
.globl math_sum_v1
.set math_sum_v1, computeTotal
computeTotal:
    ar %r2, %r3          # Returns 20 when invoked as math_sum_v1(11, 9)
    lgfr %r2, %r2
    br %r14

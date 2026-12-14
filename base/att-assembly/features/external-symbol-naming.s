.section .text
.globl math_sum_v1
.set math_sum_v1, compute_total

compute_total:
    movl %edi, %eax
    addl %esi, %eax             # math_sum_v1(11, 9) == 20
    ret

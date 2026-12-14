BITS 64
section .text
global math_sum_v1
math_sum_v1:
.compute_total:
    lea eax, [edi + esi]
    ret

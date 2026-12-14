.text
.globl math_sum_v1
.type math_sum_v1, @function
.set math_sum_v1, .Lcompute_total

.Lcompute_total:
    lea (%edi,%esi,1), %eax
    ret
.size math_sum_v1, . - .Lcompute_total

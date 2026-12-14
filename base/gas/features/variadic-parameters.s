.macro sum_all first, rest:vararg
    add $\first, %rax
.ifnb \rest
    sum_all \rest
.endif
.endm

.text
.globl compute_sum
compute_sum:
    xor %eax, %eax
    sum_all 1, 2, 3, 4
    ret

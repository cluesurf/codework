.section .text
.globl compare_rounding_bounds
# %xmm0 = 1.0, %xmm1 = 3.0; returns 1 if round(+inf) > round(-inf)
compare_rounding_bounds:
    subq $8, %rsp
    stmxcsr (%rsp)              # save MXCSR
    movl (%rsp), %eax
    andl $~0x6000, %eax
    orl $0x4000, %eax           # round toward +infinity
    movl %eax, 4(%rsp)
    ldmxcsr 4(%rsp)
    movapd %xmm0, %xmm2
    divsd %xmm1, %xmm2          # upward = 1.0 / 3.0
    xorl $0x6000, %eax          # switch to round toward -infinity
    movl %eax, 4(%rsp)
    ldmxcsr 4(%rsp)
    divsd %xmm1, %xmm0          # downward = 1.0 / 3.0
    ldmxcsr (%rsp)              # restore MXCSR
    ucomisd %xmm0, %xmm2        # upward > downward
    seta %al
    addq $8, %rsp
    ret

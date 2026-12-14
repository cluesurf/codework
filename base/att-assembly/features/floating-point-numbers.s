.section .rodata
pi_val: .double 3.141592653589793
one_val: .double 1.0
zero_val: .double 0.0

.section .text
.globl circle_area
circle_area:
    mulsd %xmm0, %xmm0          # radius * radius
    mulsd pi_val(%rip), %xmm0   # ~19.634954084936208 for 2.5
    ret

.globl check_ieee_specials
check_ieee_specials:
    movsd one_val(%rip), %xmm1
    divsd zero_val(%rip), %xmm1 # +Infinity
    movsd zero_val(%rip), %xmm2
    divsd zero_val(%rip), %xmm2 # NaN
    ucomisd %xmm2, %xmm2        # parity flag PF=1 iff NaN != NaN
    setp %al
    movzbl %al, %eax
    ret

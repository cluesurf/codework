.section .rodata
pi:     .double 3.141592653589793
radius: .double 2.5
one:    .double 1.0
zero:   .double 0.0

.text
.globl fp_demo
fp_demo:
    movsd radius(%rip), %xmm0
    mulsd %xmm0, %xmm0
    mulsd pi(%rip), %xmm0
    movsd one(%rip), %xmm1
    divsd zero(%rip), %xmm1
    movsd zero(%rip), %xmm2
    divsd zero(%rip), %xmm2
    ucomisd %xmm2, %xmm2
    setp %al
    movzbl %al, %eax
    ret

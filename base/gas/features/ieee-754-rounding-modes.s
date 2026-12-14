.section .rodata
one:   .double 1.0
three: .double 3.0

.text
.globl rounding_gap
rounding_gap:
    sub $16, %rsp
    stmxcsr 0(%rsp)
    movl 0(%rsp), %eax
    andl $~0x6000, %eax
    orl  $0x4000, %eax
    movl %eax, 4(%rsp)
    ldmxcsr 4(%rsp)
    movsd one(%rip), %xmm0
    divsd three(%rip), %xmm0
    andl $~0x6000, %eax
    orl  $0x2000, %eax
    movl %eax, 4(%rsp)
    ldmxcsr 4(%rsp)
    movsd one(%rip), %xmm1
    divsd three(%rip), %xmm1
    ldmxcsr 0(%rsp)
    ucomisd %xmm1, %xmm0
    seta %al
    movzbl %al, %eax
    add $16, %rsp
    ret

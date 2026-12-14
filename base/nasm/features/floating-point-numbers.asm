section .rodata
pi:     dq 3.141592653589793
radius: dq 2.5
one:    dq 1.0
zero:   dq 0.0

section .text
global float_checks
float_checks:
    movsd xmm0, [rel radius]
    mulsd xmm0, xmm0
    mulsd xmm0, [rel pi]
    movsd xmm1, [rel one]
    divsd xmm1, [rel zero]
    movsd xmm2, [rel zero]
    divsd xmm2, [rel zero]
    ucomisd xmm2, xmm2
    setp al
    ret

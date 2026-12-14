BITS 64
section .rodata
pi_val:  dq 3.141592653589793
one_val: dq 1.0
zero_val: dq 0.0

section .text
global circle_area
circle_area:
    mulsd xmm0, xmm0
    mulsd xmm0, [rel pi_val]
    ret

global special_ieee
special_ieee:
    movsd xmm0, [rel one_val]
    divsd xmm0, [rel zero_val]
    movsd xmm1, [rel zero_val]
    divsd xmm1, [rel zero_val]
    ret

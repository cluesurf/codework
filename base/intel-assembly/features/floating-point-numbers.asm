section .rodata
    pi_val   dq 3.141592653589793
    one_val  dq 1.0
    zero_val dq 0.0

section .text
; xmm0 = radius (2.5) -> xmm0 = circleArea (~19.634954084936208)
circleArea:
    mulsd xmm0, xmm0
    mulsd xmm0, qword ptr [rel pi_val]
    movsd xmm1, qword ptr [rel one_val]
    divsd xmm1, qword ptr [rel zero_val] ; +Infinity
    movsd xmm2, qword ptr [rel zero_val]
    divsd xmm2, qword ptr [rel zero_val] ; NaN
    ret

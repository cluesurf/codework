section .rodata
    pi   dq 3.141592653589793
    one  dq 1.0
    zero dq 0.0

section .text
    global circleArea, ieee_specials

; xmm0 = radius -> xmm0 = pi * radius * radius
circleArea:
    mulsd xmm0, xmm0
    mulsd xmm0, [rel pi]
    ret

; Writes 1.0/0.0 (+Inf) to [rdi] and 0.0/0.0 (NaN) to [rsi]
ieee_specials:
    movsd xmm0, [rel one]
    divsd xmm0, [rel zero]
    movsd [rdi], xmm0
    movsd xmm1, [rel zero]
    divsd xmm1, [rel zero]
    movsd [rsi], xmm1
    ret

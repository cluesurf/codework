section .rodata
    pi     dq 3.141592653589793
    radius dq 2.5
    one    dq 1.0
    zero   dq 0.0

section .text
fp_demo:
    movsd xmm0, [radius]
    mulsd xmm0, xmm0
    mulsd xmm0, [pi]        ; 19.634954084936208
    movsd xmm1, [one]
    divsd xmm1, [zero]      ; +Infinity
    movsd xmm2, [zero]
    divsd xmm2, [zero]      ; NaN
    ucomisd xmm2, xmm2      ; sets PF=1 because NaN != NaN
    ret

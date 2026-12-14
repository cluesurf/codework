format ELF64
public circle_area_and_specials

section '.rodata' align 8
pi_val dq 3.141592653589793
radius dq 2.5
one    dq 1.0
zero   dq 0.0

section '.text' executable
circle_area_and_specials:
    movsd xmm0, qword [radius]
    mulsd xmm0, xmm0
    mulsd xmm0, qword [pi_val]      ; 19.634954084936208
    movsd xmm1, qword [one]
    divsd xmm1, qword [zero]        ; +Infinity
    movsd xmm2, qword [zero]
    divsd xmm2, qword [zero]        ; NaN
    ucomisd xmm2, xmm2
    setp al                         ; PF=1 confirms NaN != NaN
    movzx eax, al
    ret

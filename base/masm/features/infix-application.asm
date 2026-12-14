OPTION CASEMAP:NONE

; MASM evaluates word operators (MOD, EQ) and TEXTEQU aliases in infix position.
rem_by TEXTEQU <MOD>
DIVIDES_3_12 EQU (12 rem_by 3) EQ 0
DIVIDES_5_12 EQU (12 rem_by 5) EQ 0

.code
; divides(ecx = a, edx = b) -> eax = 1 if (b mod a == 0) else 0
divides PROC
    mov eax, edx
    cdq
    idiv ecx
    xor eax, eax
    test edx, edx
    sete al
    ret
divides ENDP
END

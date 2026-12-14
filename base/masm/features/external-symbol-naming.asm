OPTION CASEMAP:NONE

PUBLIC computeTotal
ALIAS <math_sum_v1> = <computeTotal>

.code
; Exposed in the COFF symbol table as math_sum_v1.
computeTotal PROC
    lea eax, [rcx + rdx]
    ret                         ; math_sum_v1(11, 9) -> 20
computeTotal ENDP
END

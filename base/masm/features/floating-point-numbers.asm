OPTION CASEMAP:NONE

.const
pi_val   REAL8 3.141592653589793
one_val  REAL8 1.0
zero_val REAL8 0.0

.code
; circleArea(xmm0 = radius) -> pi * radius * radius
circleArea PROC
    mulsd xmm0, xmm0
    mulsd xmm0, pi_val
    ret
circleArea ENDP

; Produces +Infinity in xmm0 and sets al = 1 confirming 0.0 / 0.0 is NaN.
inspectSpecialFloats PROC
    movsd xmm0, one_val
    divsd xmm0, zero_val        ; +Infinity
    movsd xmm1, zero_val
    divsd xmm1, zero_val        ; NaN
    ucomisd xmm1, xmm1          ; PF = 1 when NaN
    setp al
    ret
inspectSpecialFloats ENDP
END

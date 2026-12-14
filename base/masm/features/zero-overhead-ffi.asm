OPTION CASEMAP:NONE

EXTERN hypot:PROC

.const
side_a REAL8 3.0
side_b REAL8 4.0

.code
; Direct native CALL to C hypot(3.0, 4.0) with zero marshaling wrappers.
computeHypot PROC
    sub rsp, 40
    movsd xmm0, side_a
    movsd xmm1, side_b
    call hypot                  ; returns 5.0 directly in xmm0
    add rsp, 40
    ret
computeHypot ENDP
END

OPTION CASEMAP:NONE

ASSERT_POSITIVE MACRO value
    IF value LE 0
        .ERR <denominator must be positive>
    ENDIF
ENDM

ASSERT_POSITIVE 2

.code
; positiveRatio(ecx = numerator, edx = denominator) traps if denominator <= 0.
positiveRatio PROC
    cmp edx, 0
    jle assertion_failed
    mov eax, ecx
    mov r8d, edx
    cdq
    idiv r8d
    ret
assertion_failed:
    int 3
positiveRatio ENDP
END

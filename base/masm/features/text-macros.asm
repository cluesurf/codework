OPTION CASEMAP:NONE

MAX_VALUE MACRO a, b
    IF (a) GT (b)
        EXITM <(a)>
    ELSE
        EXITM <(b)>
    ENDIF
ENDM

FIRST_MAX  EQU MAX_VALUE(10, 25)
SECOND_MAX EQU MAX_VALUE(3 + 4, 6)

.code
; Returns 25 in eax and 7 in edx from pre-parse macro expansion.
demoTextMacros PROC
    mov eax, FIRST_MAX
    mov edx, SECOND_MAX
    ret
demoTextMacros ENDP
END

OPTION CASEMAP:NONE

FACTORIAL MACRO n
    IF (n) LE 1
        EXITM <1>
    ELSE
        EXITM %(n) * FACTORIAL((n) - 1)
    ENDIF
ENDM

FACT_6 EQU FACTORIAL(6)

.const
fact_table DWORD FACT_6         ; 720 embedded directly in the binary

.code
getFact6 PROC
    mov eax, fact_table         ; zero runtime loop work
    ret
getFact6 ENDP
END

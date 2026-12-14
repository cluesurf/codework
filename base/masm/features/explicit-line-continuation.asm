OPTION CASEMAP:NONE

TOTAL EQU 10 + \
          20 + \
          30

.code
computeContinuedTotal PROC
    mov eax, 10 + \
             20 + \
             30
    ret
computeContinuedTotal ENDP
END

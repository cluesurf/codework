OPTION CASEMAP:NONE

MAX_RETRIES EQU 3

.code
; totalAttempts(ecx = extra) -> MAX_RETRIES + extra
totalAttempts PROC
    lea eax, [rcx + MAX_RETRIES]
    ret
totalAttempts ENDP
END

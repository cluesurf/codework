OPTION CASEMAP:NONE

.code
; inspectBits(ecx = 000000F5h) -> popcount=6 (eax), lzcnt=24 (edx), rol4=00000F50h (r8d)
inspectBits PROC
    popcnt eax, ecx
    lzcnt  edx, ecx
    mov    r8d, ecx
    rol    r8d, 4
    ret
inspectBits ENDP
END

OPTION CASEMAP:NONE

.code
; clampPositive(ecx = x) returns x if x > 0 else 0 with zero branches.
clampPositive PROC
    xor eax, eax
    test ecx, ecx
    cmovg eax, ecx
    ret                         ; clampPositive(7) -> 7, clampPositive(-4) -> 0
clampPositive ENDP
END

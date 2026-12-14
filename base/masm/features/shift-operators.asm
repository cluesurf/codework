OPTION CASEMAP:NONE

.code
; Returns 3 << 2 (12) in eax, -16 >> 2 (-4) in edx, -16 >>> 2 (1073741820) in r8d.
demoShifts PROC
    mov eax, 3
    shl eax, 2                  ; 12
    mov edx, -16
    sar edx, 2                  ; -4 (arithmetic sign-preserving shift)
    mov r8d, -16
    shr r8d, 2                  ; 1073741820 (logical zero-fill shift)
    ret
demoShifts ENDP
END

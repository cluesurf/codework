OPTION CASEMAP:NONE

.data
values DWORD 10, 20, 30, 40

.code
; Returns *(ptr + 2) = 30 in eax and ((ptr + 3) - ptr) = 3 elements in edx.
demoPointerArithmetic PROC
    lea rcx, values
    mov eax, dword ptr [rcx + 2 * SIZEOF DWORD]
    lea rdx, [rcx + 3 * SIZEOF DWORD]
    sub rdx, rcx
    shr rdx, 2                  ; divide byte delta by SIZEOF DWORD (4)
    ret
demoPointerArithmetic ENDP
END

OPTION CASEMAP:NONE
OPTION DOTNAME

.drectve SEGMENT INFO
    BYTE "/EXPORT:multiplyValues", 0
.drectve ENDS

PUBLIC multiplyValues

.code
; Exported DLL C-ABI symbol: multiplyValues(ecx = a, edx = b) -> a * b
multiplyValues PROC
    mov eax, ecx
    imul eax, edx
    ret                         ; multiplyValues(6, 7) -> 42
multiplyValues ENDP
END

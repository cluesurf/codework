OPTION CASEMAP:NONE

.code
; Doubles the signed 32-bit integer passed in ecx.
doubleValue PROC
    mov eax, ecx
    imul eax, 2          ; multiply n by 2 before returning
    ret
doubleValue ENDP
END

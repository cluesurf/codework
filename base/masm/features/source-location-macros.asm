OPTION CASEMAP:NONE

.const
loc_text TEXTEQU @CatStr(<">, @FileCur, <:>, %@Line, <">)
here_str BYTE loc_text, 0

.code
; Returns pointer to the compile-time expanded "filename:line" string.
logHere PROC
    lea rax, here_str
    ret
logHere ENDP
END

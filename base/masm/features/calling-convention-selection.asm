.386
.model flat, c

PUBLIC C addIntegers

.code
; Explicit C calling convention (caller cleans stack, result in eax).
addIntegers PROC C left:SDWORD, right:SDWORD
    mov eax, left
    add eax, right
    ret                         ; addIntegers(19, 23) -> 42
addIntegers ENDP
END

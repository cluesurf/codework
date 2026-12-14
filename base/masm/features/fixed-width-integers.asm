OPTION CASEMAP:NONE

.data
small   SBYTE  127              ; 1 byte signed integer
port    WORD   65535            ; 2 byte unsigned integer
counter SQWORD 1000000000000    ; 8 byte signed integer

.code
; Returns byte sizes (1, 2, 8) in eax, edx, and r8d.
reportFixedWidths PROC
    mov eax, SIZEOF small
    mov edx, SIZEOF port
    mov r8d, SIZEOF counter
    ret
reportFixedWidths ENDP
END

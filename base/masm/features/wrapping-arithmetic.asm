OPTION CASEMAP:NONE

.code
; 8-bit modulo-256 wrapping addition (250 + 10 -> 4) and subtraction (2 - 5 -> 253).
demoWrapping PROC
    mov al, 250
    add al, 10
    movzx eax, al               ; 4
    mov dl, 2
    sub dl, 5
    movzx edx, dl               ; 253
    ret
demoWrapping ENDP
END

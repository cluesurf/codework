.386
.model flat, c

.code
; halvings(n) checks n > 1 before entering the body so halvings(1) -> 0.
halvings PROC n:DWORD
    mov eax, n
    xor ecx, ecx
    .WHILE eax > 1
        shr eax, 1
        inc ecx
    .ENDW
    mov eax, ecx
    ret
halvings ENDP
END

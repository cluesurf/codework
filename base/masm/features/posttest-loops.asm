.386
.model flat, c

.code
; count_digits(n) executes the body at least once so count_digits(0) -> 1.
count_digits PROC USES ebx n:DWORD
    mov eax, n
    xor ecx, ecx
    mov ebx, 10
    .REPEAT
        xor edx, edx
        div ebx
        inc ecx
    .UNTIL eax == 0
    mov eax, ecx
    ret
count_digits ENDP
END

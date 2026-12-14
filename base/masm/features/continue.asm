.386
.model flat, c

.data
items SDWORD 3, -1, 4, -2, 5

.code
sum_positive PROC
    xor eax, eax
    xor ecx, ecx
    .WHILE ecx < LENGTHOF items
        mov edx, items[ecx * 4]
        inc ecx
        .IF SDWORD PTR edx < 0
            .CONTINUE
        .ENDIF
        add eax, edx
    .ENDW
    ret                         ; returns 12
sum_positive ENDP
END

OPTION CASEMAP:NONE

.code
; sum_squares(ecx = start, edx = stop) -> sum of i*i for i in start..stop
sum_squares PROC
    xor eax, eax
    cmp ecx, edx
    jg done
    mov r8d, ecx                ; i = start
    mov ecx, edx
    sub ecx, r8d
    inc ecx                     ; hardware loop counter = stop - start + 1
square_loop:
    mov r9d, r8d
    imul r9d, r8d
    add eax, r9d
    inc r8d
    loop square_loop
done:
    ret                         ; sum_squares(1, 5) -> 55
sum_squares ENDP
END

; Sum squares 1^2 + 2^2 + 3^2 + 4^2 + 5^2 = 55
sum_squares:
    xor eax, eax
    mov ecx, 1
.loop:
    mov edx, ecx
    imul edx, edx
    add eax, edx
    inc ecx
    cmp ecx, 5
    jle .loop
    ret

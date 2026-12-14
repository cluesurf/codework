format ELF64
public sum_of_squares

section '.text' executable
sum_of_squares:
    xor eax, eax
    mov ecx, 1
.loop:
    mov edx, ecx
    imul edx, edx
    add eax, edx
    inc ecx
    cmp ecx, 5
    jle .loop                       ; 1 + 4 + 9 + 16 + 25 = 55
    ret

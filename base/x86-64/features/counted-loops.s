section .text
    global sum_of_squares

; Sums i*i for i = 1..5 -> 55
sum_of_squares:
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

section .data
    values dd 10, 20, 30, 40

section .text
ptr_offsets:
    lea esi, [values]       ; ptr = &values[0]
    mov eax, [esi + 2 * 4]  ; *(ptr + 2) == 30
    lea edi, [esi + 3 * 4]  ; ptr + 3
    sub edi, esi
    shr edi, 2              ; element difference == 3
    ret

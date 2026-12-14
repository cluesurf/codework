section .text
    global bitwise_demo

; Stores AND (8), OR (14), XOR (6), 4-bit NOT (3) into [rdi]
bitwise_demo:
    mov eax, 0b1100             ; maskA
    mov ecx, 0b1010             ; maskB
    mov edx, eax
    and edx, ecx                ; 0b1000 (8)
    mov [rdi + 0], edx
    mov edx, eax
    or  edx, ecx                ; 0b1110 (14)
    mov [rdi + 4], edx
    mov edx, eax
    xor edx, ecx                ; 0b0110 (6)
    mov [rdi + 8], edx
    not eax
    and eax, 0b1111             ; 0b0011 (3)
    mov [rdi + 12], eax
    ret

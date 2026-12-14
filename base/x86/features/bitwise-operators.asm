bitwise_ops:
    mov eax, 0b1100
    and eax, 0b1010         ; 0b1000 (8)
    mov ebx, 0b1100
    or  ebx, 0b1010         ; 0b1110 (14)
    mov ecx, 0b1100
    xor ecx, 0b1010         ; 0b0110 (6)
    mov edx, 0b1100
    not edx
    and edx, 0b1111         ; 0b0011 (3)
    ret

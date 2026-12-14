; Bitwise AND, OR, XOR, and 4-bit masked NOT on 0b1100 and 0b1010
bitwise_ops:
    mov eax, 0b1100
    and eax, 0b1010                 ; AND => 0b1000 (8)
    mov ecx, 0b1100
    or  ecx, 0b1010                 ; OR  => 0b1110 (14)
    mov edx, 0b1100
    xor edx, 0b1010                 ; XOR => 0b0110 (6)
    mov esi, 0b1100
    not esi
    and esi, 0b1111                 ; 4-bit NOT => 0b0011 (3)
    ret

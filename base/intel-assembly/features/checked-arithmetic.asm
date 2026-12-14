; dil = a (u8), sil = b (u8) -> eax = sum or -1 on overflow, edx = overflow flag
checked_add_u8:
    mov al, dil
    add al, sil                     ; sets CF on unsigned 8-bit overflow (> 255)
    jc .overflow
    movzx eax, al                   ; (200, 50) => 250
    xor edx, edx                    ; overflow = 0
    ret
.overflow:
    mov eax, -1                     ; (250, 10) => overflow detected
    mov edx, 1
    ret

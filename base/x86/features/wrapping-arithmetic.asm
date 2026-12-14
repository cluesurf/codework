wrapping_u8:
    mov al, 250
    add al, 10              ; wraps mod 256 -> al = 4
    mov bl, 2
    sub bl, 5               ; wraps mod 256 -> bl = 253
    movzx eax, al
    movzx ebx, bl
    ret

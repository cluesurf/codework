; Stable native C ABI: edi packs Color { uint8 red, green, blue }
section .text
    global luminance

luminance:
    movzx eax, dil                  ; red   (bits 0..7)
    movzx ecx, di
    shr   ecx, 8
    and   ecx, 0xFF                 ; green (bits 8..15)
    mov   edx, edi
    shr   edx, 16
    and   edx, 0xFF                 ; blue  (bits 16..23)
    add   eax, ecx
    add   eax, edx
    mov   ecx, 3
    xor   edx, edx
    div   ecx                       ; (r + g + b) / 3 => 128 for (128,128,128)
    ret

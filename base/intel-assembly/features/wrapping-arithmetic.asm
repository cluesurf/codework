; 8-bit register arithmetic wraps modulo 256 without trapping
wrapping_u8:
    mov al, 250
    add al, 10                      ; al = (250 + 10) mod 256 = 4
    mov cl, 2
    sub cl, 5                       ; cl = (2 - 5) mod 256 = 253
    movzx eax, al
    movzx edx, cl
    ret

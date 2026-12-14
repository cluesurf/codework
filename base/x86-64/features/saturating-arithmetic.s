section .text
    global saturating_u8

; Returns u8(250) +| u8(20) = 255 in eax and u8(5) -| u8(12) = 0 in edx
saturating_u8:
    mov eax, 250
    movd xmm0, eax
    mov eax, 20
    movd xmm1, eax
    paddusb xmm0, xmm1          ; unsigned 8-bit saturating add -> 255
    movd eax, xmm0
    and eax, 0xFF
    mov edx, 5
    movd xmm2, edx
    mov edx, 12
    movd xmm3, edx
    psubusb xmm2, xmm3          ; unsigned 8-bit saturating sub -> 0
    movd edx, xmm2
    and edx, 0xFF
    ret

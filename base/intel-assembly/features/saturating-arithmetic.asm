; Hardware unsigned 8-bit saturating addition and subtraction via SSE2
saturating_u8:
    mov eax, 250
    movd xmm0, eax
    mov ecx, 20
    movd xmm1, ecx
    paddusb xmm0, xmm1              ; saturating u8(250) +| u8(20) => 255
    movd eax, xmm0
    mov ecx, 5
    movd xmm2, ecx
    mov edx, 12
    movd xmm3, edx
    psubusb xmm2, xmm3              ; saturating u8(5) -| u8(12) => 0
    movd edx, xmm2
    ret

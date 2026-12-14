BITS 64
section .text
global saturating_u8
saturating_u8:
    mov eax, 250
    movd xmm0, eax
    mov eax, 20
    movd xmm1, eax
    paddusb xmm0, xmm1
    movd eax, xmm0
    mov edx, 5
    movd xmm2, edx
    mov edx, 12
    movd xmm3, edx
    psubusb xmm2, xmm3
    movd edx, xmm2
    ret

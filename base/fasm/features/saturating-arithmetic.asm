format ELF64
public saturating_u8_demo

section '.text' executable
saturating_u8_demo:
    mov eax, 250
    movd xmm0, eax
    mov eax, 20
    movd xmm1, eax
    paddusb xmm0, xmm1              ; unsigned 8-bit saturating add -> 255
    movd eax, xmm0

    mov ecx, 5
    movd xmm2, ecx
    mov ecx, 12
    movd xmm3, ecx
    psubusb xmm2, xmm3              ; unsigned 8-bit saturating sub -> 0
    movd edx, xmm2
    ret

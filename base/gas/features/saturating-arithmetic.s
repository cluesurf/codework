.text
.globl saturating_u8
saturating_u8:
    mov $250, %eax
    movd %eax, %xmm0
    mov $20, %ecx
    movd %ecx, %xmm1
    paddusb %xmm1, %xmm0
    movd %xmm0, %eax
    mov $5, %edx
    movd %edx, %xmm2
    mov $12, %esi
    movd %esi, %xmm3
    psubusb %xmm3, %xmm2
    movd %xmm2, %edx
    ret

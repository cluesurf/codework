.section .text
.globl saturating_u8
saturating_u8:
    movl $250, %eax
    movd %eax, %xmm0
    movl $20, %ecx
    movd %ecx, %xmm1
    paddusb %xmm1, %xmm0        # unsigned 8-bit saturating add -> 255
    movd %xmm0, %eax
    movl $5, %ecx
    movd %ecx, %xmm2
    movl $12, %edx
    movd %edx, %xmm3
    psubusb %xmm3, %xmm2        # unsigned 8-bit saturating sub -> 0
    movd %xmm2, %edx
    ret

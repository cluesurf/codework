section .rodata
    a_add db 250, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
    b_add db 20,  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
    a_sub db 5,   0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
    b_sub db 12,  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0

section .text
saturate_u8:
    movdqu xmm0, [a_add]
    paddusb xmm0, [b_add]   ; saturating add -> 255
    movdqu xmm1, [a_sub]
    psubusb xmm1, [b_sub]   ; saturating sub -> 0
    movd eax, xmm0
    movd edx, xmm1
    ret

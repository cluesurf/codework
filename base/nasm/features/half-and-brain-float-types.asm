section .rodata
half_a: dw 0x3E00
half_b: dw 0x4080
raw_q:  dd 1000.5

section .text
global half_float_add
half_float_add:
    movzx eax, word [rel half_a]
    vmovd xmm0, eax
    vcvtph2ps xmm0, xmm0
    movzx eax, word [rel half_b]
    vmovd xmm1, eax
    vcvtph2ps xmm1, xmm1
    vaddss xmm0, xmm0, xmm1
    vmovss xmm2, [rel raw_q]
    vcvtps2ph xmm2, xmm2, 0
    ret

BITS 64
section .data
half_a:   dw 0x3E00 ; 1.5 in IEEE-754 float16
half_b:   dw 0x4080 ; 2.25 in IEEE-754 float16
val_1000: dd 1000.5

section .text
global add_half_values
add_half_values:
    movzx eax, word [rel half_a]
    vmovd xmm0, eax
    vcvtph2ps xmm0, xmm0
    movzx edx, word [rel half_b]
    vmovd xmm1, edx
    vcvtph2ps xmm1, xmm1
    vaddss xmm0, xmm0, xmm1
    vcvtps2ph xmm0, xmm0, 0
    vmovd eax, xmm0
    ret

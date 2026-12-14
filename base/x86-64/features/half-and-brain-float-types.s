section .rodata
    h_a      dw 0x3E00          ; float16 1.5  (2 bytes)
    h_b      dw 0x4080          ; float16 2.25 (2 bytes)
    f_sample dd 1000.5

section .text
    global add_and_quantize_f16

; F16C: returns f16(1.5 + 2.25) = 0x4380 (3.75) in ax, f16(1000.5) in dx
add_and_quantize_f16:
    movzx eax, word [rel h_a]
    vmovd xmm0, eax
    vcvtph2ps xmm0, xmm0
    movzx ecx, word [rel h_b]
    vmovd xmm1, ecx
    vcvtph2ps xmm1, xmm1
    vaddss xmm0, xmm0, xmm1
    vcvtps2ph xmm0, xmm0, 0
    vmovd eax, xmm0
    vmovss xmm2, [rel f_sample]
    vcvtps2ph xmm2, xmm2, 0
    vmovd edx, xmm2
    ret

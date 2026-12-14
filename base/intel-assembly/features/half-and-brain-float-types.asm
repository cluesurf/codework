section .rodata
    half_a dw 0x3E00                ; IEEE-754 float16 1.5  (2 bytes)
    half_b dw 0x4080                ; IEEE-754 float16 2.25 (2 bytes)

section .text
; Convert 2-byte float16 values to float32, add, and quantize back to float16
add_half_floats:
    movzx eax, word ptr [rel half_a]
    movd xmm0, eax
    vcvtph2ps xmm0, xmm0            ; 1.5f
    movzx ecx, word ptr [rel half_b]
    movd xmm1, ecx
    vcvtph2ps xmm1, xmm1            ; 2.25f
    vaddss xmm0, xmm0, xmm1         ; 3.75f
    vcvtps2ph xmm0, xmm0, 0         ; round-to-nearest-even float16 (0x4380)
    movd eax, xmm0                  ; returns 16-bit half result 0x4380 (3.75)
    ret

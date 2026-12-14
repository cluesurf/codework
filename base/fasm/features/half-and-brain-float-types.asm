format ELF64
public add_float16_values

section '.rodata' align 2
half_a     dw 0x3E00                ; IEEE-754 binary16 1.5
sizeof_f16 = $ - half_a
half_b     dw 0x4080                ; IEEE-754 binary16 2.25
half_quant dw 0x63D1                ; IEEE-754 binary16 1000.5

section '.text' executable
add_float16_values:
    movzx eax, word [half_a]
    vmovd xmm0, eax
    vcvtph2ps xmm0, xmm0
    movzx eax, word [half_b]
    vmovd xmm1, eax
    vcvtph2ps xmm1, xmm1
    vaddss xmm0, xmm0, xmm1         ; 3.75 in float32
    vcvtps2ph xmm0, xmm0, 0
    vmovd eax, xmm0                 ; 0x4380 (binary16 3.75)
    mov edx, sizeof_f16             ; 2 bytes
    ret

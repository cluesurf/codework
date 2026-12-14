.section .rodata
half_a: .hword 0x3E00
half_b: .hword 0x4080
f_quant: .float 1000.5

.text
.globl add_float16
add_float16:
    movzwl half_a(%rip), %eax
    vmovd %eax, %xmm0
    vcvtph2ps %xmm0, %xmm0
    movzwl half_b(%rip), %ecx
    vmovd %ecx, %xmm1
    vcvtph2ps %xmm1, %xmm1
    vaddss %xmm1, %xmm0, %xmm0
    vcvtps2ph $0, %xmm0, %xmm0
    vmovd %xmm0, %eax
    vmovss f_quant(%rip), %xmm2
    vcvtps2ph $0, %xmm2, %xmm2
    vmovd %xmm2, %edx
    ret

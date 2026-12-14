.section .rodata
half_a:   .short 0x3E00         # IEEE-754 float16 1.5 (2 bytes)
half_b:   .short 0x4080         # IEEE-754 float16 2.25 (2 bytes)
f32_big:  .float 1000.5

.section .text
.globl add_float16
add_float16:
    movzwl half_a(%rip), %eax
    vmovd %eax, %xmm0
    vcvtph2ps %xmm0, %xmm0      # widen 1.5 to float32
    movzwl half_b(%rip), %ecx
    vmovd %ecx, %xmm1
    vcvtph2ps %xmm1, %xmm1      # widen 2.25 to float32
    vaddss %xmm1, %xmm0, %xmm0  # 3.75
    vcvtps2ph $0, %xmm0, %xmm0  # pack back to 2-byte float16 (0x4380)
    vmovd %xmm0, %eax
    vmovss f32_big(%rip), %xmm2
    vcvtps2ph $0, %xmm2, %xmm2  # quantize 1000.5 into float16
    vmovd %xmm2, %edx
    ret

.section .rodata
.balign 2
half_a:     .half 0x3E00        # 1.5 in IEEE-754 binary16 (2 bytes)
half_b:     .half 0x4080        # 2.25 in IEEE-754 binary16
half_quant: .half 0x63D1        # 1000.5 quantized to 1000.5 in float16

.section .text
.globl add_half_floats
add_half_floats:
    la t0, half_a
    flh ft0, 0(t0)
    flh ft1, 2(t0)
    fadd.h fa0, ft0, ft1        # Zfh 1.5 + 2.25 == 3.75
    li a0, 2                    # 2-byte storage width
    ret

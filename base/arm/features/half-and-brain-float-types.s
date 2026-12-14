@ Native 16-bit IEEE half-precision (2 bytes): 1.5 (0x3E00) + 2.25 (0x4080) = 3.75; 1000.5 = 0x63D1
.syntax unified
.fpu fpv4-sp-d16
.section .rodata
half_a:     .hword 0x3E00   @ 1.5
half_b:     .hword 0x4080   @ 2.25
half_quant: .hword 0x63D1   @ 1000.5 (2-byte storage)
.text
.global add_fp16
add_fp16:
    ldr r0, =half_a
    ldrh r1, [r0]
    ldrh r2, [r0, #2]
    vmov s0, r1
    vmov s1, r2
    vcvtb.f32.f16 s0, s0
    vcvtb.f32.f16 s1, s1
    vadd.f32 s0, s0, s1     @ 3.75
    vcvtb.f16.f32 s0, s0
    vmov r0, s0
    bx lr

.arch armv8.2-a+fp16
.rodata
.balign 4
f16_a:   .hword 0x3E00
f16_b:   .hword 0x4080
f32_big: .word 0x447A2000
.text
.global fp16_demo
// Returns 1.5+2.25=3.75 in h0, float16(1000.5)=1000.0 in h1, sizeof=2 in w0
fp16_demo:
    adr x1, f16_a
    ldr h0, [x1]
    ldr h2, [x1, #2]
    fadd h0, h0, h2
    ldr s3, [x1, #4]
    fcvt h1, s3
    mov w0, #2
    ret

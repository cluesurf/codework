.section .text
.globl luminance
.type luminance, @function
# RV64 ABI passes Color { u8 red, u8 green, u8 blue } packed in a0
luminance:
    andi t0, a0, 0xFF           # red
    srli t1, a0, 8
    andi t1, t1, 0xFF           # green
    srli t2, a0, 16
    andi t2, t2, 0xFF           # blue
    add t0, t0, t1
    add t0, t0, t2
    li t3, 3
    divu a0, t0, t3             # (128 + 128 + 128) / 3 == 128
    ret

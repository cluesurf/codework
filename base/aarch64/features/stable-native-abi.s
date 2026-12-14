.text
.global luminance
// AAPCS64-stable Color{u8 r, g, b} at [x0] -> luminance u8 in w0 (128 for 128,128,128)
luminance:
    ldrb w1, [x0, #0]
    ldrb w2, [x0, #1]
    ldrb w3, [x0, #2]
    mov w4, #77
    mov w5, #150
    mov w6, #29
    mul w1, w1, w4
    madd w1, w2, w5, w1
    madd w1, w3, w6, w1
    lsr w0, w1, #8
    ret

.text
.global saturating_u8_demo
// Returns u8(250 +| 20) = 255 in w0 and u8(5 -| 12) = 0 in w1
saturating_u8_demo:
    mov w2, #250
    mov w3, #20
    fmov s0, w2
    fmov s1, w3
    uqadd b0, b0, b1
    umov w0, v0.b[0]
    mov w2, #5
    mov w3, #12
    fmov s2, w2
    fmov s3, w3
    uqsub b2, b2, b3
    umov w1, v2.b[0]
    ret

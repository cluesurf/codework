.text
.global wrapping_u8
// Returns u8(250 +% 10) = 4 in w0 and u8(2 -% 5) = 253 in w1
wrapping_u8:
    mov w0, #250
    add w0, w0, #10
    uxtb w0, w0
    mov w1, #2
    sub w1, w1, #5
    uxtb w1, w1
    ret

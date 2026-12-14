.text
.global checked_add_u8
// checked_add_u8(w0 = a, w1 = b) -> w0 = sum, w1 = overflow (0 ok, 1 overflow)
checked_add_u8:
    uxtb w0, w0
    uxtb w1, w1
    add w2, w0, w1
    cmp w2, #255
    b.hi .Loverflow
    mov w0, w2
    mov w1, #0
    ret
.Loverflow:
    mov w0, #0
    mov w1, #1
    ret
.global demo_checked_u8
demo_checked_u8:
    stp x29, x30, [sp, #-16]!
    mov w0, #200
    mov w1, #50
    bl checked_add_u8
    mov w0, #250
    mov w1, #10
    bl checked_add_u8
    ldp x29, x30, [sp], #16
    ret

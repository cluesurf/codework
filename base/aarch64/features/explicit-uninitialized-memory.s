.text
.global scratch_sum
scratch_sum:
    sub sp, sp, #16
    mov w1, #1
    strb w1, [sp, #0]
    mov w1, #2
    strb w1, [sp, #1]
    mov w1, #3
    strb w1, [sp, #2]
    mov w1, #4
    strb w1, [sp, #3]
    ldrb w0, [sp, #0]
    ldrb w1, [sp, #1]
    add w0, w0, w1
    ldrb w1, [sp, #2]
    add w0, w0, w1
    ldrb w1, [sp, #3]
    add w0, w0, w1
    add sp, sp, #16
    ret

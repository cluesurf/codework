.extern malloc
.extern free
.text
.global heap_sum_and_free
heap_sum_and_free:
    stp x29, x30, [sp, #-32]!
    stp x19, x20, [sp, #16]
    mov x0, #16
    bl malloc
    mov x19, x0
    mov w1, #5
    mov w2, #10
    mov w3, #15
    mov w4, #20
    stp w1, w2, [x19]
    stp w3, w4, [x19, #8]
    add w20, w1, w2
    add w20, w20, w3
    add w20, w20, w4
    mov x0, x19
    bl free
    mov x19, xzr
    mov w0, w20
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #32
    ret

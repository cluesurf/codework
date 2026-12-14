.data
.balign 8
tick_count:
    .xword 0
.text
.global timer_interrupt_handler
timer_interrupt_handler:
    stp x0, x1, [sp, #-16]!
    adrp x0, tick_count
    add x0, x0, :lo12:tick_count
    ldr x1, [x0]
    add x1, x1, #1
    str x1, [x0]
    dsb sy
    ldp x0, x1, [sp], #16
    eret

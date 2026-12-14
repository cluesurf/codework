.text
.global touch_status_register
// touch_status_register(x0 = volatile uint32_t *status_reg)
touch_status_register:
    mov w1, #0x1
    str w1, [x0]
    dmb sy
    mov w2, #0x2
    str w2, [x0]
    dmb sy
    ldr w3, [x0]
    dmb sy
    ldr w0, [x0]
    ret

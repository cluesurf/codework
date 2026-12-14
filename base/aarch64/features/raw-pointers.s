.text
.global write_through_pointer
write_through_pointer:
    sub sp, sp, #16
    mov w0, #10
    str w0, [sp]
    mov x1, sp
    mov w2, #25
    str w2, [x1]
    ldr w0, [sp]
    add sp, sp, #16
    ret

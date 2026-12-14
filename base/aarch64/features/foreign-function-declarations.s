.extern abs
.text
.global call_libc_abs
call_libc_abs:
    stp x29, x30, [sp, #-32]!
    str x19, [sp, #16]
    mov w0, #-42
    bl abs
    mov w19, w0
    mov w0, #17
    bl abs
    mov w1, w0
    mov w0, w19
    ldr x19, [sp, #16]
    ldp x29, x30, [sp], #32
    ret

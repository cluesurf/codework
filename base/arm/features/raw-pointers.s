.syntax unified
.global write_via_ptr
write_via_ptr:
    sub sp, sp, #4
    mov r0, #10
    str r0, [sp]        @ count = 10 on stack
    mov r1, sp          @ raw pointer ptr = &count
    mov r2, #25
    str r2, [r1]        @ *ptr = 25
    ldr r0, [sp]        @ read back count (25)
    add sp, sp, #4
    bx lr

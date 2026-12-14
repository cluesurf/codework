@ r0 = statusRegister pointer; emit every load/store verbatim with barriers
.syntax unified
.global pulse_status_register
pulse_status_register:
    mov r1, #1
    str r1, [r0]
    dsb sy
    mov r1, #2
    str r1, [r0]
    dsb sy
    ldr r2, [r0]
    ldr r0, [r0]
    bx lr

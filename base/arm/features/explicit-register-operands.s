@ Add first argument register r0 and second argument register r1 into r0
.syntax unified
.global add_registers
add_registers:
    add r0, r0, r1
    bx lr

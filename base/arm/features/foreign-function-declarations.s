@ Declare external libc abs(int) and invoke on -42 and 17
.syntax unified
.extern abs
.global call_libc_abs
call_libc_abs:
    push {r4, lr}
    mvn r0, #41         @ -42
    bl abs              @ returns 42 in r0
    mov r4, r0
    mov r0, #17
    bl abs              @ returns 17 in r0
    add r0, r4, r0      @ 59
    pop {r4, pc}

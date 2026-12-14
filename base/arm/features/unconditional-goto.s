@ r0 = ok1, r1 = ok2; jumps straight to shared cleanup label
.syntax unified
.global process
process:
    mov r2, #0
    cmp r0, #0
    beq .cleanup
    cmp r1, #0
    beq .cleanup
    mov r2, #1
    b .cleanup
.cleanup:
    mov r0, r2
    bx lr

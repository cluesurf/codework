.syntax unified
.data
score:
    .word 10
.text
.global update_score
update_score:
    ldr r1, =score
    ldr r0, [r1]
    add r0, r0, #15
    str r0, [r1]
    mov r0, #40
    str r0, [r1]
    ldr r0, [r1]
    bx lr

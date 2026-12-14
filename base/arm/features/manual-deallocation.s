@ Allocate 4 ints via malloc, sum [5, 10, 15, 20] = 50, free, null pointer
.syntax unified
.extern malloc
.extern free
.global sum_and_free
sum_and_free:
    push {r4, r5, lr}
    mov r0, #16
    bl malloc
    mov r4, r0
    mov r1, #5
    str r1, [r4, #0]
    mov r1, #10
    str r1, [r4, #4]
    mov r1, #15
    str r1, [r4, #8]
    mov r1, #20
    str r1, [r4, #12]
    ldr r5, [r4, #0]
    ldr r1, [r4, #4]
    add r5, r5, r1
    ldr r1, [r4, #8]
    add r5, r5, r1
    ldr r1, [r4, #12]
    add r5, r5, r1
    mov r0, r4
    bl free
    mov r4, #0          @ set pointer to null
    mov r0, r5
    pop {r4, r5, pc}

@ Reserve uninitialized 4-byte stack scratch buffer, fill [1,2,3,4], return 10
.syntax unified
.global scratch_sum
scratch_sum:
    sub sp, sp, #4      @ uninitialized 4-byte buffer (no zero-fill)
    mov r1, #1
    strb r1, [sp, #0]
    mov r1, #2
    strb r1, [sp, #1]
    mov r1, #3
    strb r1, [sp, #2]
    mov r1, #4
    strb r1, [sp, #3]
    ldrb r0, [sp, #0]
    ldrb r1, [sp, #1]
    add r0, r0, r1
    ldrb r1, [sp, #2]
    add r0, r0, r1
    ldrb r1, [sp, #3]
    add r0, r0, r1
    add sp, sp, #4
    bx lr

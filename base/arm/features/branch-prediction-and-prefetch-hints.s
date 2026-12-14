@ Sum non-zero int32 elements with ARM PLD cache prefetch 8 elements (32 bytes) ahead
.syntax unified
.global sum_nonzero
sum_nonzero:
    mov r2, #0
    cmp r1, #0
    beq .done
.loop:
    pld [r0, #32]       @ prefetch items[i + 8]
    ldr r3, [r0], #4
    cmp r3, #0
    addne r2, r2, r3    @ hot path predicated without mispredicting branch
    subs r1, r1, #1
    bne .loop
.done:
    mov r0, r2
    bx lr

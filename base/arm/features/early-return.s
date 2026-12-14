@ r0 = pointer to int32 array, r1 = length
.syntax unified
.global first_even
first_even:
    cmp r1, #0
    beq .not_found
.loop:
    ldr r2, [r0], #4
    tst r2, #1
    moveq r0, r2
    bxeq lr             @ early return on first even element
    subs r1, r1, #1
    bne .loop
.not_found:
    mvn r0, #0          @ return -1
    bx lr

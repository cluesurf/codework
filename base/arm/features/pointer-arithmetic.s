@ values = [10, 20, 30, 40]; return r0 = *(ptr + 2), r1 = (ptr + 3) - ptr
.syntax unified
.data
values:
    .word 10, 20, 30, 40
.text
.global ptr_arith
ptr_arith:
    ldr r2, =values     @ ptr = &values[0]
    ldr r0, [r2, #8]    @ *(ptr + 2) -> 30 (scaled by 4 bytes)
    add r3, r2, #12     @ ptr + 3
    sub r1, r3, r2
    lsr r1, r1, #2      @ byte diff / 4 -> 3 elements
    bx lr

@ Export symbol directly under binary name math_sum_v1 without name mangling
.syntax unified
.global math_sum_v1
.type math_sum_v1, %function
math_sum_v1:
    add r0, r0, r1
    bx lr

@ Compute twice the integer passed in r0
.syntax unified
.global double_value
double_value:
    lsl r0, r0, #1      @ multiply r0 by 2 and return in r0
    bx lr

@ Branchless clamp_positive(x): returns x if x > 0 else 0 using ARM conditional execution
.syntax unified
.global clamp_positive
clamp_positive:
    cmp r0, #0
    movle r0, #0
    bx lr

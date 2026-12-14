# Branchless clampPositive(r3) using PowerPC isel (CR0 bit 1 = GT)
.globl clamp_positive
clamp_positive:
    li 4, 0
    cmpwi 0, 3, 0
    isel 3, 3, 4, 1
    blr

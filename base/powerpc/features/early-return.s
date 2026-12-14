# first_even(r3 = nums ptr, r4 = count) -> first even or -1
.globl first_even
first_even:
    cmpwi 4, 0
    ble 2f
    mtctr 4
1:
    lwz 5, 0(3)
    andi. 0, 5, 1
    beq 3f
    addi 3, 3, 4
    bdnz 1b
2:
    li 3, -1
    blr
3:
    mr 3, 5
    blr

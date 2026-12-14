# Sum non-zero elements with dcbt prefetch (items[i+8]) and likely branch hint
.globl sum_non_zero
sum_non_zero:
    li 5, 0
    cmpwi 4, 0
    ble 2f
    mtctr 4
    li 6, 32
1:
    dcbt 3, 6
    lwz 7, 0(3)
    cmpwi 7, 0
    beq- 3f
    add 5, 5, 7
3:
    addi 3, 3, 4
    bdnz 1b
2:
    mr 3, 5
    blr

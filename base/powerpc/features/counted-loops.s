# Sum of squares for i = 1..5 using hardware CTR loop (result = 55)
.globl sum_squares_1_to_5
sum_squares_1_to_5:
    li 3, 0
    li 4, 1
    li 5, 5
    mtctr 5
1:
    mullw 6, 4, 4
    add 3, 3, 6
    addi 4, 4, 1
    bdnz 1b
    blr

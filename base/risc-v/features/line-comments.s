.section .text
.globl double_value
# Doubles the integer argument in a0 and returns 2 * n
double_value:
    slli a0, a0, 1        # multiply by 2 via left shift
    ret                   # return 2 * n in a0

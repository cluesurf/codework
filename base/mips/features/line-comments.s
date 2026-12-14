.set noreorder
.section .text
.globl double_value
# Doubles the integer argument in $a0 and returns 2 * n
double_value:
    jr $ra
    sll $v0, $a0, 1        # multiply by 2 in the branch delay slot

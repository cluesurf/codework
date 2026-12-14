# Switch FPSCR RN (field 7): 2 = +Inf, 3 = -Inf, 0 = nearest
.globl divide_with_rounding
divide_with_rounding:
    mtfsfi 7, 2
    fdiv 3, 1, 2
    mtfsfi 7, 3
    fdiv 4, 1, 2
    mtfsfi 7, 0
    fcmpu 0, 3, 4
    blr

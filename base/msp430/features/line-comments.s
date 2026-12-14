; Doubles the 16-bit integer argument in R12
.section .text
.global double_value
double_value:
    rla.w r12                  ; arithmetic shift left multiplies R12 by 2
    ret                        ; return 2 * n in R12

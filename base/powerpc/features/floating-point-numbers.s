.section .rodata
pi:   .double 3.141592653589793
one:  .double 1.0
zero: .double 0.0

.section .text
# f1 = radius -> f1 = pi * r * r, f2 = +Inf, f3 = NaN
.globl circle_area_and_specials
circle_area_and_specials:
    lis 3, pi@ha;   lfd 4, pi@l(3)
    fmul 1, 1, 1
    fmul 1, 1, 4
    lis 3, one@ha;  lfd 5, one@l(3)
    lis 3, zero@ha; lfd 6, zero@l(3)
    fdiv 2, 5, 6
    fdiv 3, 6, 6
    blr

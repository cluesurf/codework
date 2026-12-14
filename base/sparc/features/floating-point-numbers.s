.section ".rodata"
.align 8
pi:   .double 3.141592653589793
one:  .double 1.0
zero: .double 0.0

.section ".text"
! %f0:%f1 = radius -> %f0:%f1 = pi*r*r, %f2:%f3 = +Inf, %f4:%f5 = NaN
.global circle_area_and_specials
circle_area_and_specials:
    sethi %hi(pi), %o0;   ldd [%o0 + %lo(pi)], %f6
    fmuld %f0, %f0, %f0
    fmuld %f0, %f6, %f0
    sethi %hi(one), %o1;  ldd [%o1 + %lo(one)], %f8
    sethi %hi(zero), %o2; ldd [%o2 + %lo(zero)], %f10
    fdivd %f8, %f10, %f2
    retl
    fdivd %f10, %f10, %f4

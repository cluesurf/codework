@ VFPv3 double-precision circle_area(2.5) plus IEEE-754 +Inf (1.0/0.0) and NaN (0.0/0.0)
.syntax unified
.fpu vfpv3
.global circle_area
circle_area:
    vmul.f64 d1, d0, d0
    vldr.f64 d2, .Lpi
    vmul.f64 d0, d1, d2
    bx lr

.global ieee_specials
ieee_specials:
    vldr.f64 d1, .Lone
    vldr.f64 d2, .Lzero
    vdiv.f64 d0, d1, d2 @ +Infinity
    vdiv.f64 d1, d2, d2 @ NaN
    bx lr
.balign 8
.Lpi:   .double 3.141592653589793
.Lone:  .double 1.0
.Lzero: .double 0.0

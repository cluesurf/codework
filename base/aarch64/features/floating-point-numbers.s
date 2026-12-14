.rodata
.balign 8
const_pi:   .double 3.141592653589793
const_one:  .double 1.0
const_zero: .double 0.0
.text
.global circle_area_and_specials
// d0 = radius -> d0 = area, d1 = +Inf, d2 = NaN, w0 = (NaN != NaN)
circle_area_and_specials:
    adr x1, const_pi
    ldr d3, [x1]
    fmul d0, d0, d0
    fmul d0, d0, d3
    ldr d4, [x1, #8]
    ldr d5, [x1, #16]
    fdiv d1, d4, d5
    fdiv d2, d5, d5
    fcmp d2, d2
    cset w0, vs
    ret

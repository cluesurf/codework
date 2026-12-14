@ Compare 1.0/3.0 under FPSCR RMode +Inf (0b01 << 22) vs -Inf (0b10 << 22)
.syntax unified
.fpu vfpv3
.global compare_rounding
compare_rounding:
    vldr.f64 d2, .Lr_one
    vldr.f64 d3, .Lr_three
    vmrs r2, fpscr
    bic r1, r2, #0x00C00000
    orr r3, r1, #0x00400000      @ round toward +infinity
    vmsr fpscr, r3
    vdiv.f64 d0, d2, d3
    orr r3, r1, #0x00800000      @ round toward -infinity
    vmsr fpscr, r3
    vdiv.f64 d1, d2, d3
    vmsr fpscr, r2               @ restore original FPSCR
    vcmp.f64 d0, d1
    vmrs apsr_nzcv, fpscr
    movgt r0, #1
    movle r0, #0
    bx lr
.balign 8
.Lr_one:   .double 1.0
.Lr_three: .double 3.0

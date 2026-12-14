.section .rodata
pi_val:   .double 3.141592653589793
rad_val:  .double 2.5
one_val:  .double 1.0
zero_val: .double 0.0

.section .text
.globl float_demo
float_demo:
    la t0, pi_val
    fld ft0, 0(t0)
    fld ft1, 8(t0)        # radius = 2.5
    fmul.d fa0, ft1, ft1
    fmul.d fa0, fa0, ft0  # 19.634954084936208
    fld ft2, 16(t0)       # 1.0
    fld ft3, 24(t0)       # 0.0
    fdiv.d fa1, ft2, ft3  # +Infinity
    fdiv.d ft4, ft3, ft3  # NaN
    feq.d a0, ft4, ft4    # 0 because NaN != NaN
    ret

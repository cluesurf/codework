.section .rodata
one_val:   .double 1.0
three_val: .double 3.0

.section .text
.globl compare_rounding
compare_rounding:
    la t0, one_val
    fld ft0, 0(t0)
    fld ft1, 8(t0)
    fdiv.d fa0, ft0, ft1, rup   # round toward +infinity
    fdiv.d fa1, ft0, ft1, rdn   # round toward -infinity
    flt.d a0, fa1, fa0          # 1: upwardResult > downwardResult
    ret

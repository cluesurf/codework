.set noreorder
.section .rodata
pi_val:   .double 3.141592653589793
rad_val:  .double 2.5
one_val:  .double 1.0
zero_val: .double 0.0

.section .text
.globl float_demo
float_demo:
    la $t0, pi_val
    ldc1 $f4, 0($t0)
    ldc1 $f6, 8($t0)       # radius = 2.5
    mul.d $f0, $f6, $f6
    mul.d $f0, $f0, $f4    # 19.634954084936208
    ldc1 $f8, 16($t0)      # 1.0
    ldc1 $f10, 24($t0)     # 0.0
    div.d $f2, $f8, $f10   # +Infinity
    div.d $f12, $f10, $f10 # NaN
    c.eq.d $f12, $f12      # false because NaN != NaN
    jr $ra
    nop

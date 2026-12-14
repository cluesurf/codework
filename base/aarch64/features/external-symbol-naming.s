.text
.global math_sum_v1
// Exported linker symbol math_sum_v1 independent of internal label
math_sum_v1:
.Lcompute_total:
    add w0, w0, w1
    ret

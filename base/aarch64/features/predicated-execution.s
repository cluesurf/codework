.text
.global clamp_positive
// clamp_positive(x0 = x) -> x if x > 0 else 0 (zero branches)
clamp_positive:
    cmp x0, #0
    csel x0, x0, xzr, gt
    ret

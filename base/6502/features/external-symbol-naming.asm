; Export internal routine compute_total under external symbol math_sum_v1
        .export math_sum_v1 := compute_total
TMP = $00
compute_total:
        stx TMP
        clc
        adc TMP         ; math_sum_v1(11, 9) -> 20
        rts

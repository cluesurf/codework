; Export computeTotal under explicit linker symbol name math_sum_v1
.text
.global math_sum_v1
.set math_sum_v1, computeTotal
computeTotal:
    add r22, r18
    adc r23, r19
    adc r24, r20
    adc r25, r21        ; math_sum_v1(11, 9) -> 20
    ret

section .text
    global math_sum_v1

; Exports computeTotal under binary symbol name "math_sum_v1"
math_sum_v1:
computeTotal:
    lea eax, [rdi + rsi]        ; math_sum_v1(11, 9) -> 20
    ret

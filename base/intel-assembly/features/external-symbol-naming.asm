; Export internal routine under explicit external symbol math_sum_v1
section .text
    global math_sum_v1

math_sum_v1:
computeTotal:
    lea eax, [rdi + rsi]            ; math_sum_v1(11, 9) => 20
    ret

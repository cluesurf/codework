section .text
    global math_sum_v1

; Exported binary symbol "math_sum_v1" for computeTotal(a, b)
math_sum_v1:
    mov eax, [esp + 4]
    add eax, [esp + 8]
    ret

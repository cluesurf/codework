; Compute doubleValue(n) returning 2 * n in eax
double_value:
    mov eax, [esp + 4]
    shl eax, 1          ; multiply n by 2
    ret                 ; return doubled result

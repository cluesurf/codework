format ELF64
public compute_total as 'math_sum_v1'

section '.text' executable
; Source label compute_total exported under binary symbol name math_sum_v1
compute_total:
    lea eax, [rdi + rsi]            ; returns 20 for (11, 9)
    ret

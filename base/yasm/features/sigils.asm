BITS 64
%assign count_val 2
section .data
scores: dq 10, 20
scores_count equ ($ - scores) / 8
meta_active: dq 1

section .text
global combined_total
combined_total:
    mov rax, count_val + scores_count
    ret

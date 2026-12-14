section .data
align 64
cache_line_counter:
    dq 0

section .text
global counter_alignment_rem
counter_alignment_rem:
    lea rax, [rel cache_line_counter]
    and rax, 63
    ret

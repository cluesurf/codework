BITS 64
section .bss
align 64
cache_line_counter: resq 1

section .text
global counter_alignment_mod
counter_alignment_mod:
    lea rax, [rel cache_line_counter]
    and rax, 63
    ret

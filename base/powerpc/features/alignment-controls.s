# Enforce 64-byte cache-line alignment (2^6 = 64)
.section .data
.p2align 6
.globl cache_line_counter
cache_line_counter:
    .quad 0

.section .text
.globl counter_alignment_mod64
counter_alignment_mod64:
    lis 4, cache_line_counter@ha
    addi 4, 4, cache_line_counter@l
    andi. 3, 4, 63
    blr

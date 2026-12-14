.bss
.balign 64
.globl cache_line_counter
cache_line_counter:
    .skip 8

.text
.globl alignment_remainder
alignment_remainder:
    lea cache_line_counter(%rip), %rax
    and $63, %rax
    ret

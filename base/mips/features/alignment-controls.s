.set noreorder
.section .bss
.balign 64
.globl cache_line_counter
cache_line_counter:
    .space 8

.section .text
.globl check_counter_alignment
check_counter_alignment:
    la $t0, cache_line_counter
    li $v0, 64             # guaranteed 64-byte alignment
    jr $ra
    andi $v1, $t0, 63      # address % 64 == 0

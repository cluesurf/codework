.set noreorder
.section .data
count:  .word 2
scores: .word 10, 20
.equ scores_len, 2
meta_active: .word 1

.section .text
.globl sum_with_register_sigils
# MIPS prefixes every hardware register operand with the $ sigil
sum_with_register_sigils:
    la $t0, count
    lw $t1, 0($t0)         # $t1 = 2
    li $t2, scores_len     # $t2 = 2
    jr $ra
    addu $v0, $t1, $t2     # returns 4

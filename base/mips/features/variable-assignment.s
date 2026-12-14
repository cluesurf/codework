.set noreorder
.section .data
score:
    .word 10

.section .text
.globl update_score
update_score:
    la $t0, score
    lw $t1, 0($t0)
    addiu $t1, $t1, 15     # score = score + 15 (25)
    sw $t1, 0($t0)
    li $t1, 40             # score = 40
    sw $t1, 0($t0)
    lw $v0, 0($t0)
    jr $ra
    nop

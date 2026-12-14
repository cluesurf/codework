.set noreorder
.section .text
.globl clamp_positive
clamp_positive:
    slt $t0, $zero, $a0    # $t0 = ($a0 > 0) ? 1 : 0
    move $v0, $zero
    jr $ra
    movn $v0, $a0, $t0     # branchless conditional move

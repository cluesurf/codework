.set noreorder
.section .text
.globl sum_non_zero
sum_non_zero:
    li $v0, 0
    beq $a1, $zero, done
    nop
loop:
    pref 0, 32($a0)        # read prefetch hint for items[i + 8]
    lw $t0, 0($a0)
    beq $t0, $zero, skip   # hot path falls through when item != 0
    nop
    addu $v0, $v0, $t0
skip:
    addiu $a0, $a0, 4
    addiu $a1, $a1, -1
    bne $a1, $zero, loop
    nop
done:
    jr $ra
    nop

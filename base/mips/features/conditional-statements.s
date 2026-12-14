.set noreorder
.section .rodata
str_pos:  .asciiz "pos"
str_zero: .asciiz "zero"
str_neg:  .asciiz "neg"

.section .text
.globl record_sign
record_sign:
    bgtz $a0, is_pos
    nop
    beq $a0, $zero, is_zero
    nop
    la $t0, str_neg
    j store
    nop
is_pos:
    la $t0, str_pos
    j store
    nop
is_zero:
    la $t0, str_zero
store:
    jr $ra
    sw $t0, 0($a1)

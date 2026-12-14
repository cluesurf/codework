.set noreorder
.section .text
.globl add_registers
add_registers:
    jr $ra
    addu $v0, $a0, $a1     # $v0 = $a0 + $a1 with explicit register operands

.set noreorder
.section .text
.globl check_radix_literals
check_radix_literals:
    li $t0, 0b101010       # binary 42
    li $t1, 052            # octal 42
    li $t2, 0x2A           # hexadecimal 42
    bne $t0, $t1, diff
    nop
    bne $t1, $t2, diff
    nop
    jr $ra
    li $v0, 1
diff:
    jr $ra
    li $v0, 0

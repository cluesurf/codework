.set noreorder
.section .text
.globl wrapping_u8
wrapping_u8:
    li $t0, 250
    addiu $t0, $t0, 10
    andi $v0, $t0, 0xFF    # (250 + 10) mod 256 == 4
    li $t1, 2
    addiu $t1, $t1, -5
    jr $ra
    andi $v1, $t1, 0xFF    # (2 - 5) mod 256 == 253

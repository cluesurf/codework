.set noreorder
.section .rodata
omega_code:
    .word 0x03A9           # U+03A9 ('Ω')

.section .text
.globl read_code_points
read_code_points:
    li $v0, 'A'            # character literal -> 65
    la $t0, omega_code
    lw $v1, 0($t0)         # Unicode scalar value -> 937
    jr $ra
    nop

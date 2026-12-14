.set noreorder
.section .rodata
str_add: .asciiz "add"
str_sub: .asciiz "sub"
str_mul: .asciiz "mul"
.balign 4
jump_table:
    .word L1, L2, L3

.section .text
.globl dispatch_opcode
dispatch_opcode:
    addiu $t0, $a0, -1     # 1-based opcode -> 0-based index
    sll $t0, $t0, 2
    la $t1, jump_table
    addu $t1, $t1, $t0
    lw $t2, 0($t1)
    jr $t2
    nop
L1:
    la $v0, str_add
    jr $ra
    nop
L2:
    la $v0, str_sub
    jr $ra
    nop
L3:
    la $v0, str_mul
    jr $ra
    nop

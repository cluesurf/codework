.set noreorder
.section .text
.globl pulse_status_register
pulse_status_register:
    li $t0, 0x1
    sw $t0, 0($a0)         # volatile write 0x1
    sync
    li $t1, 0x2
    sw $t1, 0($a0)         # volatile write 0x2
    sync
    lw $v0, 0($a0)         # first volatile read
    sync
    lw $v1, 0($a0)         # second volatile read
    jr $ra
    nop

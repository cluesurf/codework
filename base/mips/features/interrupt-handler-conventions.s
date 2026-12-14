.set noreorder
.section .data
tick_count:
    .word 0

.section .text
.globl timer_interrupt_handler
timer_interrupt_handler:
    addiu $sp, $sp, -16
    sw $t0, 0($sp)
    sw $t1, 4($sp)
    la $t0, tick_count
    lw $t1, 0($t0)
    addiu $t1, $t1, 1
    sw $t1, 0($t0)
    lw $t1, 4($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 16
    eret                   # MIPS exception/interrupt return

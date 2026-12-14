.section .data
tick_count:
    .word 0

.section .text
.balign 4
.globl timer_interrupt_handler
timer_interrupt_handler:
    addi sp, sp, -16
    sd t0, 0(sp)
    sd t1, 8(sp)
    la t0, tick_count
    lw t1, 0(t0)
    addi t1, t1, 1
    sw t1, 0(t0)
    ld t1, 8(sp)
    ld t0, 0(sp)
    addi sp, sp, 16
    mret                  # machine-mode interrupt return

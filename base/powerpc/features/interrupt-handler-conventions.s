.section .data
tick_count:
    .long 0

.section .text
.globl timer_interrupt_handler
timer_interrupt_handler:
    mtsprg0 3
    mtsprg1 4
    lis 3, tick_count@ha
    addi 3, 3, tick_count@l
    lwz 4, 0(3)
    addi 4, 4, 1
    stw 4, 0(3)
    mfsprg0 3
    mfsprg1 4
    rfid

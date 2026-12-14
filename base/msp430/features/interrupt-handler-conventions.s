; Timer0_A0 ISR preserving state and returning via RETI
.section .bss
.global tick_count
tick_count:
    .word 0

.section .text
.global timer_interrupt_handler
timer_interrupt_handler:
    inc.w &tick_count          ; atomic increment in ISR
    reti                       ; restore SR and PC from stack

.section __interrupt_vector_timer0_a0, "ax", @progbits
    .word timer_interrupt_handler

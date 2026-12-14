.section ".data"
tick_count:
    .word 0

.section ".text"
! SPARC V9 trap handler using alternate globals and retry return
.global timer_interrupt_handler
timer_interrupt_handler:
    sethi %hi(tick_count), %g1
    or %g1, %lo(tick_count), %g1
    ld [%g1], %g2
    add %g2, 1, %g2
    st %g2, [%g1]
    retry

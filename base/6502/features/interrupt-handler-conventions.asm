; Hardware IRQ handler preserving A, X, Y and returning with RTI
tick_count = $10
timer_interrupt_handler:
        pha
        txa
        pha
        tya
        pha
        inc tick_count  ; increment volatile tick counter
        pla
        tay
        pla
        tax
        pla
        rti             ; restore status flags and return from interrupt

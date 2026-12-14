! Write UartControl at 0x40001000: enable=1 (bit 0), baudDivider=12 (bits 1..7) -> 0x19
.global configure_uart
configure_uart:
    sethi %hi(0x40001000), %o1
    or %o1, %lo(0x40001000), %o1
    mov 12, %o2
    sll %o2, 1, %o2
    or %o2, 1, %o2
    st %o2, [%o1]
    membar #Sync
    retl
    ld [%o1], %o0

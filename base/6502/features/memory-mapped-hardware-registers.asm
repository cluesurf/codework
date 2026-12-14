; Bit-exact write to memory-mapped UART control register
UART_CTRL = $4000
ENABLE_BIT = $01
BAUD_DIV   = 12
configure_uart:
        lda #BAUD_DIV
        asl a           ; baudDivider in bits 1..7 (12 << 1 = 24)
        ora #ENABLE_BIT ; enable in bit 0 -> $19 (25)
        sta UART_CTRL   ; write raw control byte
        lda UART_CTRL   ; read back $19
        rts

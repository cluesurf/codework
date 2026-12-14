; Write enable (bit 0) = 1 and baudDivider (bits 1..7) = 12 to MMIO reg
.equ UART_CTRL, 0x00C1
.equ ENABLE_BIT, 1
.equ BAUD_DIV,   12
.text
.global configure_uart
configure_uart:
    ldi r16, ((BAUD_DIV << 1) | ENABLE_BIT)
    sts UART_CTRL, r16  ; writes 0x19 directly to MMIO address
    lds r24, UART_CTRL  ; reads back 0x19
    ret

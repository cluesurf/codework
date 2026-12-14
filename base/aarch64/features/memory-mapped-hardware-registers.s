.equ UART_CTRL_ADDR, 0x40001000
.text
.global configure_uart
// Sets enable=1 (bit 0) and baudDivider=12 (bits 1..7) -> 0x19
configure_uart:
    movz x0, #0x1000
    movk x0, #0x4000, lsl #16
    mov w1, #1
    orr w1, w1, #(12 << 1)
    str w1, [x0]
    dsb sy
    ldr w0, [x0]
    ret

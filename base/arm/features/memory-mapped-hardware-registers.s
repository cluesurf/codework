@ Write UartControl at 0x40001000: enable (bit 0) = 1, baudDivider (bits 1..7) = 12 -> 0x19
.syntax unified
.equ UART_CONTROL_ADDR, 0x40001000
.global configure_uart
configure_uart:
    ldr r1, =UART_CONTROL_ADDR
    mov r2, #12
    lsl r2, r2, #1
    orr r2, r2, #1      @ (12 << 1) | 1 == 0x19
    str r2, [r1]
    dsb sy
    ldr r0, [r1]
    bx lr

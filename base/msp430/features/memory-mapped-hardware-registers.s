; Bit-exact MMIO UartControl register: enable (bit 0), baudDivider (bits 1..7)
.equ UART_CONTROL, 0x0140
.equ UART_ENABLE,  0x0001
.equ BAUD_DIV_12,  (12 << 1)

.section .text
.global configure_uart
configure_uart:
    mov.w #(BAUD_DIV_12 | UART_ENABLE), &UART_CONTROL ; write 0x0019
    mov.w &UART_CONTROL, r12   ; read back raw word (0x0019)
    ret

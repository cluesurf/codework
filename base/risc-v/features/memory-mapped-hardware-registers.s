.equ UART_CONTROL_ADDR, 0x40001000

.section .text
.globl configure_uart
configure_uart:
    li t0, UART_CONTROL_ADDR
    li t1, 12
    slli t1, t1, 1        # baudDivider = 12 in bits 1..7
    ori t1, t1, 1         # enable = 1 in bit 0 -> 0x19
    sw t1, 0(t0)
    fence ow, ir
    lwu a0, 0(t0)         # read back raw 32-bit word (0x19)
    ret

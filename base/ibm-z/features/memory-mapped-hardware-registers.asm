.equ UART_CTRL_ADDR, 0x40001000
.globl configureUart
configureUart:
    llilf %r1, UART_CTRL_ADDR
    lhi %r0, 12          # baudDivider = 12 (bits 1..7)
    sll %r0, 1
    oilf %r0, 1          # enable = 1 (bit 0) -> 0x19
    st %r0, 0(%r1)       # Write raw 32-bit MMIO word
    bcr 14, 0
    l %r2, 0(%r1)        # Read back raw 32-bit register (0x19)
    br %r14

.equ UART_CTRL_ADDR, 0x40001000

.section .text
.globl configure_uart
configure_uart:
    movq $UART_CTRL_ADDR, %rdi
    movl $12, %eax              # baudDivider = 12 (bits 1..7)
    shll $1, %eax
    orl $1, %eax                # enable = 1 (bit 0) -> 0x19
    movl %eax, (%rdi)
    movl (%rdi), %eax           # read back 32-bit MMIO word
    ret

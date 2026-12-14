.set noreorder
.section .text
.globl configure_uart
configure_uart:
    lui $t0, 0x4000
    ori $t0, $t0, 0x1000   # UART_CONTROL at 0x40001000
    li $t1, 12
    sll $t1, $t1, 1        # baudDivider = 12 in bits 1..7
    ori $t1, $t1, 1        # enable = 1 in bit 0 -> 0x19
    sw $t1, 0($t0)
    sync
    lw $v0, 0($t0)         # read back raw 32-bit word (0x19)
    jr $ra
    nop

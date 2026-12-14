# Write UartControl at 0x40001000: enable=1 (bit 0), baudDivider=12 (bits 1..7) -> 0x19
.globl configure_uart
configure_uart:
    lis 4, 0x4000
    ori 4, 4, 0x1000
    li 5, 12
    slwi 5, 5, 1
    ori 5, 5, 1
    stw 5, 0(4)
    eieio
    lwz 3, 0(4)
    blr

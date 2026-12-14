# Preserve consecutive MMIO stores and loads using eieio barriers
.globl poll_status_register
poll_status_register:
    li 4, 0x1
    stw 4, 0(3)
    eieio
    li 4, 0x2
    stw 4, 0(3)
    eieio
    lwz 5, 0(3)
    eieio
    lwz 6, 0(3)
    add 3, 5, 6
    blr

# Explicit big-endian 16-bit port 0x1F90 -> raw bytes [0x1F, 0x90]
.section .data
network_header:
    .byte 0x1F, 0x90

.section .text
.globl store_and_read_be16
store_and_read_be16:
    lis 4, network_header@ha
    addi 4, 4, network_header@l
    li 5, 0x1F90
    sthbrx 5, 0, 4
    lbz 3, 0(4)
    lbz 6, 1(4)
    blr

.section .data
small:
    .byte 127            # Int8 (1 byte)
    .equ small_size, . - small
port:
    .short 65535         # UInt16 (2 bytes)
    .equ port_size, . - port
counter:
    .quad 1000000000000  # Int64 (8 bytes)
    .equ counter_size, . - counter
.section .text
.globl reportSizes
reportSizes:
    lghi %r2, small_size
    lghi %r3, port_size
    lghi %r4, counter_size
    br %r14

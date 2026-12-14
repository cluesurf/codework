.section .data
small:   .byte 127                # Int8 (1 byte)
.balign 2
port:    .half 65535              # UInt16 (2 bytes)
.balign 8
counter: .dword 1000000000000     # Int64 (8 bytes)

.section .text
.globl load_fixed_widths
load_fixed_widths:
    la t0, small
    lb a0, 0(t0)          # 1-byte signed load -> 127
    la t0, port
    lhu a1, 0(t0)         # 2-byte unsigned load -> 65535
    la t0, counter
    ld a2, 0(t0)          # 8-byte load -> 1000000000000
    ret

.section .data
small:   .byte 127
.p2align 1
port:    .short 65535
.p2align 3
counter: .quad 1000000000000

.equ SIZE_INT8,  1
.equ SIZE_UINT16, 2
.equ SIZE_INT64, 8

.section .text
.globl load_fixed_widths
load_fixed_widths:
    li 3, SIZE_INT8
    li 4, SIZE_UINT16
    li 5, SIZE_INT64
    blr

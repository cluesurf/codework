.section ".data"
small:   .byte 127
.align 2
port:    .half 65535
.align 8
counter: .xword 1000000000000

.equ SIZE_INT8,   1
.equ SIZE_UINT16, 2
.equ SIZE_INT64,  8

.section ".text"
.global load_fixed_widths
load_fixed_widths:
    mov SIZE_INT8, %o0
    mov SIZE_UINT16, %o1
    retl
    mov SIZE_INT64, %o2

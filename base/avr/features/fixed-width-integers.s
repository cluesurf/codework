; Fixed-width storage: 1-byte Int8, 2-byte UInt16, 8-byte Int64
.equ SIZE_I8,  1
.equ SIZE_U16, 2
.equ SIZE_I64, 8
.data
small:
    .byte 127
port:
    .word 65535
counter:
    .quad 1000000000000

.text
.global report_sizes
report_sizes:
    ldi r24, SIZE_I8
    ldi r22, SIZE_U16
    ldi r20, SIZE_I64
    ret

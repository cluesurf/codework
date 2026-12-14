.syntax unified
.data
small:   .byte 127                @ Int8   (1 byte)
.balign 2
port:    .hword 65535             @ UInt16 (2 bytes)
.balign 8
counter: .quad 1000000000000      @ Int64  (8 bytes)
.text
.global load_widths
load_widths:
    mov r0, #1          @ sizeof(small)
    mov r1, #2          @ sizeof(port)
    mov r2, #8          @ sizeof(counter)
    bx lr

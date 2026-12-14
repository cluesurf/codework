.data
small:
    .byte 127
    .equ SMALL_SIZE, . - small
port:
    .word 65535
    .equ PORT_SIZE, . - port
counter:
    .quad 1000000000000
    .equ COUNTER_SIZE, . - counter

.text
.globl total_byte_widths
total_byte_widths:
    mov $(SMALL_SIZE + PORT_SIZE + COUNTER_SIZE), %rax
    ret

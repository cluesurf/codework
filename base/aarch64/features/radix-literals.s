.text
.global check_radices
check_radices:
    mov x1, #0b101010
    mov x2, #052
    mov x3, #0x2A
    cmp x1, x2
    ccmp x2, x3, #0, eq
    cset x0, eq
    ret

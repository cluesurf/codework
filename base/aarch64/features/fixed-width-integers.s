.data
small:   .byte 127
.balign 2
port:    .hword 65535
.balign 8
counter: .xword 1000000000000
.text
.global load_fixed_widths
// Returns byte widths (1, 2, 8) in x0, x1, x2
load_fixed_widths:
    adrp x3, small
    ldrsb w4, [x3, :lo12:small]
    adrp x3, port
    ldrh w5, [x3, :lo12:port]
    adrp x3, counter
    ldr x6, [x3, :lo12:counter]
    mov x0, #1
    mov x1, #2
    mov x2, #8
    ret

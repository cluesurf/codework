; Exact-width storage: 1-byte, 2-byte, and 8-byte integers
.section .data
small:   .byte 127             ; Int8  (1 byte)
.balign 2
port:    .word 65535           ; UInt16 (2 bytes)
counter: .quad 1000000000000   ; Int64 (8 bytes)

.section .text
.global width_sizes
width_sizes:
    mov.w #1, r12              ; sizeof(small)
    mov.w #2, r13              ; sizeof(port)
    mov.w #8, r14              ; sizeof(counter)
    ret

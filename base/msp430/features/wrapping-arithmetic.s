; Unsigned 8-bit wrapping addition and subtraction (modulo 256)
.section .text
.global wrap_u8
wrap_u8:
    mov.b #250, r12
    add.b #10, r12             ; (250 + 10) mod 256 = 4
    mov.b #2, r13
    sub.b #5, r13              ; (2 - 5) mod 256 = 253
    ret

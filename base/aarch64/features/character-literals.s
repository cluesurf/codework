.equ OMEGA_SCALAR, 0x03A9
.text
.global char_scalars
// Returns 'A' (65) in w0 and 'Ω' (937) in w1
char_scalars:
    mov w0, #'A'
    mov w1, #OMEGA_SCALAR
    ret

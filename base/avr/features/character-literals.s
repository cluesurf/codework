; Load ASCII 'A' (0x41) and Unicode scalar 'Ω' (U+03A9)
.equ OMEGA_SCALAR, 0x03A9
.text
.global load_char_codes
load_char_codes:
    ldi r24, 'A'
    ldi r22, lo8(OMEGA_SCALAR)
    ldi r23, hi8(OMEGA_SCALAR)
    ret

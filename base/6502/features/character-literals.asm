; Single ASCII character literal and Unicode scalar code points
letter:
        .byte 'A'       ; code point 65 ($41)
omega:
        .word $03A9     ; Greek capital omega U+03A9 (937)
load_codes:
        lda letter      ; A = $41 (65)
        ldx omega       ; X = $A9 (low byte of 937)
        ldy omega+1     ; Y = $03 (high byte of 937)
        rts

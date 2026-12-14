; Unsigned 8-bit wrapping addition (250 + 10 = 4) and subtraction (2 - 5 = 253)
wrapping_demo:
        clc
        lda #250
        adc #10         ; A = 4 (wraps modulo 256)
        sta $10
        sec
        lda #2
        sbc #5          ; A = 253 ($FD, wraps modulo 256)
        sta $11
        rts

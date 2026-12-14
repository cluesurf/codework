; Hardware BCD decimal mode (SED/CLD) avoids binary float drift
RESULT_ADD = $10
RESULT_LO  = $11
RESULT_HI  = $12
decimal_demo:
        sed             ; enable exact base-10 BCD arithmetic
        clc
        lda #$10        ; 0.10 + 0.20 == $30 (0.30 exact)
        adc #$20
        sta RESULT_ADD
        clc
        lda #$99        ; 19.99 * 3 -> 59.97 exact
        adc #$99
        sta RESULT_LO
        lda #$19
        adc #$19
        sta RESULT_HI
        clc
        lda RESULT_LO
        adc #$99
        sta RESULT_LO   ; $97 cents, carry 1
        lda RESULT_HI
        adc #$19
        sta RESULT_HI   ; $59 dollars
        cld
        rts

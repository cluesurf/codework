; Reassign zero-page variable score across updates
score = $10
update_score:
        lda #10
        sta score       ; score = 10
        clc
        lda score
        adc #15
        sta score       ; score = 25
        lda #40
        sta score       ; score = 40
        lda score       ; return 40 in A
        rts

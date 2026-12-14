; Reserve 4 uninitialized BSS bytes, fill [1, 2, 3, 4], and sum to 10
        .segment "BSS"
scratch:
        .res 4
        .segment "CODE"
fill_and_sum:
        ldx #$00
        lda #$01
fill_loop:
        sta scratch,x
        clc
        adc #$01
        inx
        cpx #$04
        bne fill_loop
        lda #$00
        ldx #$03
sum_loop:
        clc
        adc scratch,x
        dex
        bpl sum_loop    ; A = 10
        rts

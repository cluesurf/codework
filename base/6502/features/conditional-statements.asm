; Branch on signed 8-bit value in A to log pos, zero, or neg
LOG_TAG = $20
record_sign:
        cmp #$00
        beq branch_zero
        bmi branch_neg
branch_pos:
        lda #<tag_pos
        jmp store_tag
branch_zero:
        lda #<tag_zero
        jmp store_tag
branch_neg:
        lda #<tag_neg
store_tag:
        sta LOG_TAG
        rts
tag_pos:  .byte "pos", $00
tag_zero: .byte "zero", $00
tag_neg:  .byte "neg", $00

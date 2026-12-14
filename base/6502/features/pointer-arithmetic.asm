; Advance zero-page pointer by 2 bytes and compute pointer difference
ptr   = $20
ptr3  = $22
values:
        .byte 10, 20, 30, 40
ptr_math:
        lda #<values
        sta ptr
        lda #>values
        sta ptr+1
        ldy #$02
        lda (ptr),y     ; *(ptr + 2) == 30
        tax
        clc
        lda ptr
        adc #$03
        sta ptr3
        sec
        sbc ptr         ; (ptr + 3) - ptr == 3
        rts

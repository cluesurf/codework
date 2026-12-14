; Modify count directly through a zero-page indirect pointer
ptr   = $20
count = $0300
write_via_ptr:
        lda #10
        sta count
        lda #<count
        sta ptr
        lda #>count
        sta ptr+1
        ldy #$00
        lda #25
        sta (ptr),y     ; *ptr = 25
        lda count       ; read back 25
        rts

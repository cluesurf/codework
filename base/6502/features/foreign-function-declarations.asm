; Import external C library symbol _abs and call it on -42 and 17
        .import _abs
call_abs:
        lda #<(-42)
        ldx #>(-42)
        jsr _abs        ; returns 42 in A/X
        sta $10
        lda #17
        ldx #$00
        jsr _abs        ; returns 17 in A/X
        sta $11
        rts

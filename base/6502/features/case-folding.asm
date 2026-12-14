; Enable case-insensitive symbol resolution (.case - in ca65)
        .case -
TotalCount = $10
count_twice:
        lda #$00
        sta TotalCount
        inc totalcount
        inc totalcount
        lda TOTALCOUNT  ; resolves to $10 and returns 2
        rts

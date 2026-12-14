; Postfix increment (read then inc) and prefix increment (inc then read)
counter = $10
before  = $11
after   = $12
inc_demo:
        lda #5
        sta counter
        lda counter
        sta before      ; before = 5
        inc counter     ; counter = 6
        inc counter     ; counter = 7
        lda counter
        sta after       ; after = 7
        rts

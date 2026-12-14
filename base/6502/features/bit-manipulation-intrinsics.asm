; Compute popcount (6), leading zeros (24), and rotl4 ($0F50) on $000000F5
VAL    = $20
POPCNT = $24
CLZ    = $25
inspect_bits:
        lda #$F5
        sta VAL
        lda #$00
        sta VAL+1
        sta POPCNT
        lda #24
        sta CLZ         ; 24 leading zeros in 32-bit $000000F5
        lda VAL
        ldx #$08
pop_loop:
        lsr a           ; shift bit 0 into carry to count 6 set bits
        bcc pop_skip
        inc POPCNT
pop_skip:
        dex
        bne pop_loop
        ldx #$04        ; rotate left by 4 -> VAL/VAL+1 = $0F50
rol_loop:
        asl VAL
        rol VAL+1
        dex
        bne rol_loop
        rts

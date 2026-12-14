; Bitwise AND, OR, XOR, and 4-bit masked NOT on 0b1100 and 0b1010
MASK_A = %00001100
MASK_B = %00001010
bitwise_demo:
        lda #MASK_A
        and #MASK_B     ; 0b1000 (8)
        sta $10
        lda #MASK_A
        ora #MASK_B     ; 0b1110 (14)
        sta $11
        lda #MASK_A
        eor #MASK_B     ; 0b0110 (6)
        sta $12
        lda #MASK_A
        eor #$0F        ; 4-bit NOT -> 0b0011 (3)
        sta $13
        rts

; Left shift, arithmetic right shift, and 32-bit logical right shift
val32 = $20
shift_demo:
        lda #3
        asl a
        asl a           ; 3 << 2 == 12
        sta $10
        lda #$F0        ; -16 (signed 8-bit)
        cmp #$80
        ror a
        cmp #$80
        ror a           ; -16 >> 2 == -4 ($FC)
        sta $11
        ldx #$02        ; 32-bit logical right shift of $FFFFFFF0 by 2
lshr_loop:
        lsr val32+3
        ror val32+2
        ror val32+1
        ror val32+0     ; yields $3FFFFFFC (1073741820)
        dex
        bne lshr_loop
        rts

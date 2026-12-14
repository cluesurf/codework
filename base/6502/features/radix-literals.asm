; Binary, octal, and hexadecimal representations of 42
BIN_42  = %00101010     ; binary 42
OCT_42  = @52           ; octal 42 (vasm/6502 octal prefix)
HEX_42  = $2A           ; hexadecimal 42
check_radix:
        lda #BIN_42
        cmp #OCT_42
        bne mismatch
        cmp #HEX_42
        bne mismatch
        lda #$01        ; all three equal 42
        rts
mismatch:
        lda #$00
        rts

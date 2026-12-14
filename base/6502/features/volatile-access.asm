; Direct hardware register loads and stores are never coalesced
STATUS_REG = $D000
write_and_poll:
        lda #$01
        sta STATUS_REG  ; first volatile write: 0x01
        lda #$02
        sta STATUS_REG  ; second volatile write: 0x02
        lda STATUS_REG  ; first volatile read into X
        tax
        lda STATUS_REG  ; second volatile read into A
        rts

; Raw 4-octet byte sequence: ASCII PNG followed by 0x0A
MAGIC_LEN = 4
magic:
        .byte "PNG", $0A
read_magic:
        lda #MAGIC_LEN  ; A = 4 octets
        ldx magic+0     ; X = $50 ('P')
        ldy magic+3     ; Y = $0A
        rts

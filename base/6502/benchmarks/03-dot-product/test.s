.export _main
.import dot_product
.importzp vector_a_pointer, vector_b_pointer

.segment "RODATA"
vector_a:
    .byte 1, 2, 3, 4, 5, 6, 7, 8
vector_b:
    .byte 10, 20, 30, 40, 50, 60, 70, 80

.segment "CODE"
_main:
    lda #<vector_a
    sta vector_a_pointer
    lda #>vector_a
    sta vector_a_pointer + 1
    lda #<vector_b
    sta vector_b_pointer
    lda #>vector_b
    sta vector_b_pointer + 1

    ldy #8
    jsr dot_product

    cmp #$F8
    bne @fail
    cpx #$07
    bne @fail

    lda #$00
    ldx #$00
    rts

@fail:
    lda #$01
    ldx #$00
    rts

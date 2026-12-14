.export dot_product
.exportzp vector_a_pointer, vector_b_pointer

.segment "ZEROPAGE"
vector_a_pointer: .res 2
vector_b_pointer: .res 2
element_count:    .res 1
accumulator_low:  .res 1
accumulator_high: .res 1
factor_a:         .res 1
factor_b_low:     .res 1
factor_b_high:    .res 1

.segment "CODE"
dot_product:
    sty element_count
    lda #$00
    sta accumulator_low
    sta accumulator_high
    cpy #$00
    beq @done

    ldy #$00
@dot_loop:
    lda (vector_a_pointer),y
    sta factor_a
    lda (vector_b_pointer),y
    sta factor_b_low
    lda #$00
    sta factor_b_high

    ldx #$08
@multiply_loop:
    lsr factor_a
    bcc @skip_add
    clc
    lda accumulator_low
    adc factor_b_low
    sta accumulator_low
    lda accumulator_high
    adc factor_b_high
    sta accumulator_high
@skip_add:
    asl factor_b_low
    rol factor_b_high
    dex
    bne @multiply_loop

    iny
    cpy element_count
    bne @dot_loop

@done:
    lda accumulator_low
    ldx accumulator_high
    rts

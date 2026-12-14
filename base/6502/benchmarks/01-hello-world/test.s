.export _main
.import hello_message

.segment "ZEROPAGE"
message_pointer: .res 2
message_length:  .res 1

.segment "BSS"
output_buffer:   .res 16

.segment "CODE"
_main:
    jsr hello_message
    sta message_pointer
    stx message_pointer + 1
    sty message_length

    cpy #14
    bne @fail

    ldy #$00
@copy_loop:
    lda (message_pointer),y
    sta output_buffer,y
    iny
    cpy message_length
    bne @copy_loop

    lda output_buffer
    cmp #'H'
    bne @fail
    lda output_buffer + 13
    cmp #$0A
    bne @fail

    lda #$00
    ldx #$00
    rts

@fail:
    lda #$01
    ldx #$00
    rts

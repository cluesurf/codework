    .macpack cbm
    .export _main

    .segment "DATA"
msg:
    .byte "Hello, World!", $0D, $00

    .segment "CODE"
_main:
    ldx #$00
loop:
    lda msg,x
    beq done
    jsr $FFD2
    inx
    jmp loop
done:
    rts

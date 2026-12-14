.export hello_message

.segment "RODATA"
hello_bytes:
    .byte "Hello, world!", $0A

.segment "CODE"
hello_message:
    lda #<hello_bytes
    ldx #>hello_bytes
    ldy #14
    rts

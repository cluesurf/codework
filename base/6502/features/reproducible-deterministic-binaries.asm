; Fixed origin with zero embedded timestamps produces identical ROM bytes
        .org $8000
hello_start:
        ldx #$00
loop:
        lda msg,x
        beq halt
        sta $FFD2
        inx
        bne loop
halt:
        jmp halt
msg:
        .byte "Hello, Ada!", $00

; Assemble directly to standalone 6502 machine code
CHROUT = $FFD2
        .org $8000
main:
        ldx #$00
print_loop:
        lda greeting,x
        beq done
        jsr CHROUT
        inx
        bne print_loop
done:
        rts
greeting:
        .byte "Hello, Ada!", $00

.export _main
.import prime_sieve

.segment "BSS"
sieve_flags: .res 201

.segment "CODE"
_main:
    lda #<sieve_flags
    ldx #>sieve_flags
    ldy #200
    jsr prime_sieve

    cmp #46
    bne @fail
    lda #$00
    ldx #$00
    rts

@fail:
    lda #$01
    ldx #$00
    rts

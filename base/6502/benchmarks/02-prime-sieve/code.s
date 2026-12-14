.export prime_sieve

.segment "ZEROPAGE"
sieve_pointer: .res 2
sieve_limit:   .res 1
sieve_prime:   .res 1
sieve_mark:    .res 1
square_low:    .res 1
square_high:   .res 1
sieve_count:   .res 1

.segment "CODE"
prime_sieve:
    sta sieve_pointer
    stx sieve_pointer + 1
    sty sieve_limit

    cpy #2
    bcc @return_zero

    lda #$00
    ldy #$00
    sta (sieve_pointer),y
    iny
    sta (sieve_pointer),y

    lda #$01
    ldy #$02
@fill_loop:
    sta (sieve_pointer),y
    cpy sieve_limit
    beq @fill_done
    iny
    jmp @fill_loop
@fill_done:

    lda #$02
    sta sieve_prime
@outer_loop:
    lda #$00
    sta square_low
    sta square_high
    ldx sieve_prime
@square_loop:
    clc
    lda square_low
    adc sieve_prime
    sta square_low
    bcc @square_no_carry
    inc square_high
@square_no_carry:
    dex
    bne @square_loop

    lda square_high
    bne @count_init
    lda sieve_limit
    cmp square_low
    bcc @count_init

    ldy sieve_prime
    lda (sieve_pointer),y
    beq @next_prime

    lda square_low
    sta sieve_mark
@mark_loop:
    ldy sieve_mark
    lda #$00
    sta (sieve_pointer),y
    clc
    lda sieve_mark
    adc sieve_prime
    bcs @next_prime
    sta sieve_mark
    cmp sieve_limit
    beq @mark_loop
    bcc @mark_loop

@next_prime:
    inc sieve_prime
    jmp @outer_loop

@count_init:
    lda #$00
    sta sieve_count
    ldy #$02
@count_loop:
    lda (sieve_pointer),y
    beq @count_skip
    inc sieve_count
@count_skip:
    cpy sieve_limit
    beq @count_done
    iny
    jmp @count_loop

@count_done:
    lda sieve_count
    rts

@return_zero:
    lda #$00
    rts

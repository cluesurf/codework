.section .text
.globl prime_sieve
.type prime_sieve, @function
prime_sieve:
    cpi r22, 2
    brsh .Lstart
    ldi r24, 0
    ldi r25, 0
    ret

.Lstart:
    movw r26, r24
    st X+, r1
    st X+, r1
    ldi r18, 1
    ldi r19, 2
.Lfill_loop:
    st X+, r18
    cp r19, r22
    breq .Lfill_done
    inc r19
    rjmp .Lfill_loop
.Lfill_done:

    ldi r18, 2
.Louter_loop:
    mul r18, r18
    mov r19, r0
    mov r20, r1
    clr r1
    tst r20
    brne .Lcount_init
    cp r22, r19
    brlo .Lcount_init

    movw r30, r24
    add r30, r18
    adc r31, r1
    ld r21, Z
    tst r21
    breq .Lnext_prime

.Lmark_loop:
    movw r30, r24
    add r30, r19
    adc r31, r1
    st Z, r1
    add r19, r18
    brcs .Lnext_prime
    cp r22, r19
    brsh .Lmark_loop

.Lnext_prime:
    inc r18
    rjmp .Louter_loop

.Lcount_init:
    movw r26, r24
    adiw r26, 2
    ldi r20, 0
    ldi r19, 2
.Lcount_loop:
    ld r21, X+
    add r20, r21
    cp r19, r22
    breq .Lcount_done
    inc r19
    rjmp .Lcount_loop

.Lcount_done:
    mov r24, r20
    ldi r25, 0
    ret
.size prime_sieve, .-prime_sieve

; Return first even byte in array (r25:r24 = ptr, r22 = len) or -1
.text
.global first_even
first_even:
    movw r30, r24
.Lloop:
    tst r22
    breq .Lnone
    ld  r24, Z+
    sbrs r24, 0         ; bit 0 clear means even
    ret                 ; early return with even value in r24
    dec r22
    rjmp .Lloop
.Lnone:
    ldi r24, 0xFF       ; -1
    ret

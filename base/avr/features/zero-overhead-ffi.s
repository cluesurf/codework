; Direct machine call to C libm hypot(3.0f, 4.0f) -> 5.0f with zero wrapper
.extern hypot
.text
.global call_hypot
call_hypot:
    ldi r22, 0x00       ; 3.0f = 0x40400000 in r25:r22
    ldi r23, 0x00
    ldi r24, 0x40
    ldi r25, 0x40
    ldi r18, 0x00       ; 4.0f = 0x40800000 in r21:r18
    ldi r19, 0x00
    ldi r20, 0x80
    ldi r21, 0x40
    call hypot          ; returns 5.0f in r25:r22
    ret

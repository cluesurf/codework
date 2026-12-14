; Left shift 3<<2, arithmetic right shift -16>>2, logical u32 right shift
.global shift_demo
shift_demo:
    ldi r18, 3
    lsl r18
    lsl r18             ; 12
    ldi r19, -16
    asr r19
    asr r19             ; -4
    ldi r22, 0xF0       ; 32-bit -16 (0xFFFFFFF0)
    ldi r23, 0xFF
    ldi r24, 0xFF
    ldi r25, 0xFF
    ldi r20, 2
.Lshr: lsr r25
    ror r24
    ror r23
    ror r22
    dec r20
    brne .Lshr          ; 0x3FFFFFFC (1073741820)
    ret

; Checked u8 addition: r24 = sum, r25 = 0 (ok) or 1 (overflow via Carry)
.text
.global checked_add_u8
checked_add_u8:
    clr r25
    add r24, r22        ; (200,50) -> 250, C=0; (250,10) -> 4, C=1
    brcs .Loverflow
    ret
.Loverflow:
    ldi r25, 1          ; signal overflow error
    ret

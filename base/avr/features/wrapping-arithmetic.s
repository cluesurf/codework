; Unsigned 8-bit registers wrap modulo 256 without trapping
.text
.global wrap_u8
wrap_u8:
    ldi r24, 250
    ldi r18, 10
    add r24, r18        ; (250 + 10) mod 256 == 4
    ldi r22, 2
    subi r22, 5         ; (2 - 5) mod 256 == 253
    ret

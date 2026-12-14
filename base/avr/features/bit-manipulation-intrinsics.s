; Hardware bit ops on 0x000000F5: nibble swap/rotate, popcount, clz
.text
.global inspectBits
inspectBits:
    ldi r22, 0xF5       ; value = 0x000000F5
    mov r16, r22
    swap r16            ; rotate low byte by 4 -> 0x5F
    ldi r24, 0          ; popcount accumulator
    ldi r20, 8
.Lpop:
    sbrc r22, 0
    inc  r24
    lsr  r22
    dec  r20
    brne .Lpop          ; r24 = 6, leadingZeros = 24, rol4 = 0x00000F50
    ldi r25, 24
    ret

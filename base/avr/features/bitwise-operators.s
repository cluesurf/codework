; Bitwise AND, OR, XOR, and 4-bit masked NOT on 0b1100 and 0b1010
.text
.global bitwise_demo
bitwise_demo:
    ldi r16, 0b1100
    ldi r17, 0b1010
    mov r24, r16
    and r24, r17        ; 0b1000 (8)
    mov r22, r16
    or  r22, r17        ; 0b1110 (14)
    mov r20, r16
    eor r20, r17        ; 0b0110 (6)
    mov r18, r16
    com r18
    andi r18, 0x0F      ; 0b0011 (3)
    ret

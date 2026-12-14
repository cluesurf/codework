; Compare binary, octal, and hexadecimal forms of 42
.text
.global check_radix_42
check_radix_42:
    ldi r16, 0b101010
    ldi r17, 052
    ldi r18, 0x2A
    cp  r16, r17
    brne .Lfail
    cp  r16, r18
    brne .Lfail
    ldi r24, 1
    ret
.Lfail:
    clr r24
    ret

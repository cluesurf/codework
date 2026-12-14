; AVRASM case-insensitive instructions and symbol resolution
.equ TotalCount, 0x0100
.text
.global bump_total
bump_total:
    LDI r16, 0
    STS TotalCount, r16
    lds r16, totalcount
    INC r16
    inc r16
    STS TOTALCOUNT, r16
    LDS r24, TOTALCOUNT ; returns 2
    ret

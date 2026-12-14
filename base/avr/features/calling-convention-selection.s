; AVR-GCC C ABI: 32-bit args in r25:r22 and r21:r18, return in r25:r22
.text
.global addIntegers
addIntegers:
    add r22, r18
    adc r23, r19
    adc r24, r20
    adc r25, r21        ; addIntegers(19, 23) -> 42
    ret

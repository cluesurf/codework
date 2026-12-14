; Add named 16-bit register arguments r25:r24 and r23:r22 into r25:r24
.text
.global addRegisters
addRegisters:
    add r24, r22
    adc r25, r23
    ret

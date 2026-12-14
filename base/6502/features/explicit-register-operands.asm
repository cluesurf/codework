; Add register operands A and X directly and return sum in A
TMP = $00
add_registers:
        stx TMP
        clc
        adc TMP         ; A = A + X
        rts

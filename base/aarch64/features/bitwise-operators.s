.text
.global bitwise_demo
// Returns AND=8 (w0), OR=14 (w1), XOR=6 (w2), masked NOT=3 (w3)
bitwise_demo:
    mov w4, #0b1100
    mov w5, #0b1010
    and w0, w4, w5
    orr w1, w4, w5
    eor w2, w4, w5
    mvn w3, w4
    and w3, w3, #0xF
    ret

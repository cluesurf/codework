# maskA = 0b1100, maskB = 0b1010 -> AND=8, OR=14, XOR=6, NOT4=3
.globl bitwise_ops
bitwise_ops:
    li 3, 0b1100
    li 4, 0b1010
    and 5, 3, 4
    or  6, 3, 4
    xor 7, 3, 4
    nor 8, 3, 3
    andi. 8, 8, 0xF
    blr

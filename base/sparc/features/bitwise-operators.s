! maskA = 0b1100, maskB = 0b1010 -> AND=8, OR=14, XOR=6, NOT4=3
.global bitwise_ops
bitwise_ops:
    mov 0b1100, %o0
    mov 0b1010, %o1
    and  %o0, %o1, %o2
    or   %o0, %o1, %o3
    xor  %o0, %o1, %o4
    xnor %o0, %g0, %o5
    retl
    and  %o5, 0xF, %o5

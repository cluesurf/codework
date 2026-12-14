GET "libhdr"

LET start() = VALOF {
    LET maskA = #B1100
    LET maskB = #B1010
    LET bitAnd = maskA & maskB
    LET bitOr  = maskA | maskB
    LET bitXor = maskA NEQV maskB
    LET bitNot = (~maskA) & #B1111
    writef("%n %n %n %n*n", bitAnd, bitOr, bitXor, bitNot)
    RESULTIS 0
}

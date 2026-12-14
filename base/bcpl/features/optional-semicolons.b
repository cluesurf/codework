GET "libhdr"

LET sumPair(a, b) = VALOF {
    LET left = a + 1
    LET right = b + 1
    RESULTIS left + right
}

LET start() = VALOF {
    writef("%n*n", sumPair(2, 3))
    RESULTIS 0
}

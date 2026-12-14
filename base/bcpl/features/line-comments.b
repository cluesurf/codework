GET "libhdr"

// Double an integer input
LET doubleValue(n) = VALOF {
    RESULTIS 2 * n // multiply n by 2
}

LET start() = VALOF {
    writef("%n*n", doubleValue(21))
    RESULTIS 0
}

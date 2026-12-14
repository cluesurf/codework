GET "libhdr"

STATIC { base = 10 }

LET addBase(x) = x + base

LET caller() = VALOF {
    LET base = 100
    RESULTIS addBase(5)
}

LET start() = VALOF {
    writef("%n*n", caller())
    RESULTIS 0
}

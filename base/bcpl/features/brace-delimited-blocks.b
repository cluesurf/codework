GET "libhdr"

LET clamp(value, low, high) = VALOF {
    IF value < low DO {
        RESULTIS low
    }
    IF value > high DO {
        RESULTIS high
    }
    RESULTIS value
}

LET start() = VALOF {
    writef("%n*n", clamp(15, 0, 10))
    RESULTIS 0
}

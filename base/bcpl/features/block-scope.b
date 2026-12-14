GET "libhdr"

LET start() = VALOF {
    LET total = 10
    LET innerTotal = 0
    {
        LET total = 25
        innerTotal := total
    }
    writef("%n %n*n", innerTotal, total)
    RESULTIS 0
}

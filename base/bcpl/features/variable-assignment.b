GET "libhdr"

LET start() = VALOF {
    LET score = 10
    score := score + 15
    score := 40
    writef("%n*n", score)
    RESULTIS 0
}

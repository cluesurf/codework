GET "libhdr"

LET start() = VALOF {
    LET count = 10
    LET ptr = @count
    !ptr := 25
    writef("%n*n", count)
    RESULTIS 0
}

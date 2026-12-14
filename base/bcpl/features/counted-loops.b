GET "libhdr"

LET start() = VALOF {
    LET sum = 0
    FOR i = 1 TO 5 BY 1 DO
        sum := sum + i * i
    writef("%n*n", sum)
    RESULTIS 0
}

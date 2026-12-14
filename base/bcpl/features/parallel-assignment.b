GET "libhdr"

LET start() = VALOF {
    LET a, b = 1, 2
    a, b := b, a
    writef("a=%n b=%n*n", a, b)
    RESULTIS 0
}

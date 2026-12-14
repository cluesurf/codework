GET "libhdr"

LET start() = VALOF {
    LET letter = 'A'
    LET omega = #X03A9
    writef("A=%n omega=%n*n", letter, omega)
    RESULTIS 0
}
